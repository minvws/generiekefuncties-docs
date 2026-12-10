Generic Function Care Service Directory (CSD) defines how healthcare parties can publish, discover, and use trusted addressing information for organizations, services, locations, and endpoints. Its purpose is to make healthcare data exchange interoperable and reliable by helping practitioners and systems route requests, referrals, data retrievals and notifications to the correct destination.  
This specification is based on the [IHE mCSD](https://profiles.ihe.net/ITI/mCSD/index.html) profile and reuses the actor and transaction definitions that were defined in that specification. You should be able to read this specification without prior knowledge of IHE mCSD, but a basic understanding of the FHIR specification is preferred.
{: .ig-lead}

> **Note:** This page is based on version 1.0.0 of the Functional and Technical Design Documents of the Generic Function Addressing (Generieke Functie Adressering). The current and previous versions of this document are available at [www.generiekefuncties.nl/adressering](https://www.generiekefuncties.nl/adressering).
>
> **Care providers:** for a non-technical guide (in Dutch) on preparing, registering and maintaining your addressing data, see the [Handboek Adressering voor zorgaanbieders](csd-handbook.html).


### Solution overview

 Here is a brief overview of the processes that are involved: 

1. Every care provider mandates one or more service providers (e.g. an IT vendor) to manage its addressable entities in the ['Directory'](#lrza-directory) of the 'Landelijk Register Zorgaanbieders' (LRZa), with a mandate as specified in [GF Authentication](authentication.html) (see [Authentication and authorization](#authentication-and-authorization)). Care provider administrators register their addressable entities in a Service Provider application (e.g. an EHR).
1. The mandated Service Providers create and manage addressable entities in the LRZa Directory. In the schema below, this is represented as the 'Data source' performing 'Care Service Feed' transactions.
1. An 'Update Client' is used to copy and (periodically) fetch updates from the LRZa Directory to a local replica Directory. 
1. A practitioner and/or system (e.g. an EHR) can now use the local replica of the LRZa Directory to match resources defined within mCSD (for example: a practitioner searching for a healthcare service or a system searching for a specific endpoint)


<img src="https://raw.githubusercontent.com/minvws/generiekefuncties-docs/refs/heads/main/input/images/careservices-overview-transactions.png" width="110%" style="float: none" alt="Overview of transactions in the Care Service Directory solution."/>


This overview implies a decentralized architecture  with local Data Source actors and LRZa Directory replicas. An important central component is the LRZa Administration Directory, but this central component is not a crucial asset at data exchange runtime (only for creating or updating addressable entities). The LRZa Directory periodically imports Organization and Location resources from the KvK and Dezi-register. Elements copied from these authoritative registers are managed by the LRZa and can only be changed in the source register; see [LRZa-managed elements](lrza-managed-elements.html).


### National Constraints Compared to IHE mCSD

This specification is based on the [IHE mCSD](https://profiles.ihe.net/ITI/mCSD/index.html) profile and constrains and profiles the mCSD specification for the Dutch national context. The following national choices apply:

1. Data model profiling:
The national profiles SHALL be based on NL-core where available and SHALL be aligned with relevant IHE mCSD profile constraints.

1. LRZa Directory operational role:
The LRZa Directory SHALL NOT support matching of care service entities (e.g. query for a specific type of HealthcareService or Endpoint). Matching SHALL be performed on a local Directory (LRZa replica). The LRZa Directory SHALL act as the central consolidation and distribution point for the directory (a single consolidated view), and SHALL NOT have a direct operational role in healthcare data exchange transactions. For replication purposes, LRZa SHALL support `search-type` interactions from the mCSD ITI-90 transaction without search parameters for the initial load of the local replica. To bound load and keep operational matching on the replicas, the LRZa Directory SHALL restrict search operations to the minimum required for replication and SHALL apply rate limiting to operational consumers.
 
1. Paging and consistent initial load:
For the initial load (ITI-90-NL `search-type` without search parameters), the LRZa Directory SHALL return results using paging: it SHALL include `Bundle.link` with `relation = next` until all results are returned, and SHALL enforce a maximum page size. The maximum page size is advertised by the server and specified in the LRZa SLA. Update Clients SHALL follow `next` links until exhausted.
To reduce unresolved references during loading, Update Clients SHOULD load resource types in an order where referenced resources generally precede referencing resources (e.g. `Endpoint` → `Organization` → `Location` → `HealthcareService` → `OrganizationAffiliation`). Because the data model contains circular references (e.g. `Organization.endpoint` ↔ `Endpoint.managingOrganization`), no ordering can guarantee that every reference resolves during loading; this is why the order is `SHOULD`, not `SHALL`.
Because the paged initial load is not atomic, the Update Client SHALL take the server time reported in `Bundle.meta.lastUpdated` of the first page as the **sync timestamp** — the LRZa server time up to which the replica is in sync — and, once the paged load completes, SHALL perform an incremental `history-type` synchronization (ITI-91-NL) with `_since` set to that sync timestamp. Using the LRZa-reported time avoids client/server clock skew, and this captures mutations made during the load without requiring a server-side point-in-time snapshot. How the Update Client retains the sync timestamp is implementation-defined (e.g. a small stored value, or derived from the replica content); because synchronization is processed idempotently, an inclusive `_since` (re-fetching the boundary resources) is safe.
A Local Replica SHALL accept resources whose references cannot (yet) be resolved and SHALL NOT enforce referential integrity on write during the initial load; without this, replication breaks whenever a delta arrives before the resource it references. A Local Replica SHOULD NOT serve Query Clients until the initial load and the subsequent `_history` catch-up have completed.

1. Incremental synchronization:
Incremental synchronization (ITI-91-NL) is type-level (`{resourceType}/_history`, per mCSD ITI-91). Resource types SHOULD be synchronized on a single, common interval rather than per-type intervals: differentiating the interval per resource type would let a referencing resource of a fast-syncing type point at a not-yet-replicated resource of a slow-syncing type for a prolonged period. In FHIR R4, the `_sort` search-parameter is not supported in history-type queries. Therefore, Update Clients SHALL fetch all changes (all resource types, all pages), sort them, and apply in chronological order (an older version SHALL NOT overwrite a newer one).
In steady state the Update Client runs a simple loop: pull the incremental updates (advancing the `_since` watermark), wait for the synchronization interval (about 15 minutes, spread as described above), and repeat.
The LRZa SLA specifies the *most frequent* interval the Directory accepts (the rate limit), not how often a replica must synchronize; a replica chooses its own interval within that bound, short enough for the timeliness its use case needs. As a non-binding guideline, a synchronization interval of about 15 minutes is advised, which keeps endpoint and routing changes sufficiently fresh for referral and exchange workflows. Because synchronization can run in many decentralized instances, an Update Client SHOULD spread its synchronization moment across the interval (for example by applying a random offset) rather than synchronizing on fixed clock boundaries; this avoids a self-inflicted concurrency peak at the LRZa Directory. Synchronization is delta-based (`_history`), so a typical round returns a small or empty result and the average load per client is low; the peak driven by simultaneous requests is the relevant concern, which spreading mitigates.

1. Concurrency control on updates:
The LRZa Directory SHALL support optimistic locking: it SHALL return an `ETag` (resource `versionId`) on read and on create/update responses, and SHALL honour the `If-Match` header on `update` interactions, rejecting an update that carries a stale version with HTTP `412 Precondition Failed` (the server advertises this through `versioning = versioned-update`). A Data Source SHALL send `If-Match` on updates and, on a `412`, re-read and re-apply. It prevents silent overwrite where a resource can be mutated through more than one channel (e.g. from CIBG as Data Source with update records from KvK/DEZI and one or more Data Sources). For more info on this topic, see [FHIR transactional integrity](http://hl7.org/fhir/R4/http.html#transactional-integrity) and [FHIR concurrency](https://hl7.org/fhir/R4/http.html#concurrency)

1. Mutation signing (optional):
Digitally signing mutations with a FHIR `Provenance` resource is currently OPTIONAL. The LRZa Directory SHALL NOT require a digital signature to accept a mutation, and the absence of a `Provenance` SHALL NOT be a reason for rejection. A Data Source MAY accompany a mutation with a signed `Provenance` resource that references the stored resource. When a `Provenance` is present, the LRZa Directory SHALL verify its signature against the relevant trust chain (a `Provenance` is signed with a PKIoverheid certificate of the organization responsible for the mutation; a care provider that signs a mutation itself MAY provisionally use its UZI server certificate) and SHALL reject an invalid signature with an `OperationOutcome`. Provenance records are stored in the LRZa Directory and synchronized to local replicas (see ITI-90-NL/ITI-91-NL), so that any party that wishes to — replica operators, auditors or supervisors — MAY independently verify the origin and integrity of an accepted mutation. As a growth path, use of digital signatures may be made mandatory later; see [Roadmap](#roadmap-for-care-service-directory). For a worked, step-by-step example of creating and verifying a signature, see [Resource signing](signing.html).

### Actors
Each actor will now be discussed in more detail.

#### LRZa Directory
The LRZa Directory is the central national directory for publishing and distributing addressable entities. It is the authoritative source for nationally governed directory content and provides interfaces for administration and retrieval of updates. The LRZa Directory is not intended for runtime matching in operational healthcare workflows; searching/matching SHALL be performed on local replicas. This Directory provides an API for the 'Data Source' and 'Update Client' that implements these CapabilityStatements:
- for Data Source clients: [ITI-130-NL](./CapabilityStatement-nl-gf-directory-for-ITI-130-NL.html)
- for Update Clients: [ITI-90-NL](./CapabilityStatement-nl-gf-directory-for-ITI-90-NL.html) and [ITI-91-NL](./CapabilityStatement-nl-gf-directory-for-ITI-91-NL.html)

#### Data Source
A Data Source is a client/actor of a mandated service provider (e.g. an IT vendor, or the care provider itself) that publishes and maintains directory entities on behalf of care providers. The Data Source actor SHALL use interactions conforming to [CapabilityStatement ITI-130-NL](./CapabilityStatement-nl-gf-directory-for-ITI-130-NL.html), including create/update for Organization, Location, HealthcareService, and Endpoint. It needs a mandate with the code `HSYSADMIN-custodian` of each care provider whose entities it maintains, and `HSYSADMIN-user` to register its own Endpoints (see [Authentication and authorization](#authentication-and-authorization)).

#### Update Client
The Update Client refers to two separate actors defined in [IHE mCSD](https://profiles.ihe.net/ITI/mCSD/index.html) a 'lite version' of the Query Client and the Update Client. These clients are grouped for the Dutch national context. This actor uses the `search-type` interaction (without search parameters) for the initial load of the local Directory (replica). It also periodically synchronizes from the LRZa Directory to a local replica using `history-type` interactions and `_since` parameter to request incremental updates. It consumes search interactions conforming to [CapabilityStatement ITI-90-NL](./CapabilityStatement-nl-gf-directory-for-ITI-90-NL.html) and update-oriented interactions defined in [CapabilityStatement ITI-91-NL](./CapabilityStatement-nl-gf-directory-for-ITI-91-NL.html).
The Update Client *synchronizes* (replicates) directory content; it does *not* aggregate. Aggregation of source registers and self-registered data is performed centrally by the LRZa Directory. Incremental synchronization SHALL be processed idempotently (re-applying a delta SHALL be safe), and on transient failure the client SHALL retry from the last successfully processed `_since` watermark. The Update Client needs a mandate with the code `HSYSADMIN-user` of a care provider (see [Authentication and authorization](#authentication-and-authorization)).
For more information, see the [initial load](#use-case-2a-update-client-initial-load) and [incremental sync](#use-case-2b-update-client-incremental-sync) examples.

#### Query Client
The Query Client uses the local replica to find organizations, healthcare services, locations, endpoints, and organizational relationships for routing and discovery. 
Note that the data exchange between Query Client and (local) Directory MAY use a proprietary interface. [Use case 3](#use-case-3-healthcare-service-query) and [use case 4](#use-case-4-endpoint-discovery) illustrate how to search for healthcare services and endpoints. 

When selecting an Endpoint for data exchange, the Query Client SHALL only use Endpoints that have status `active` and whose `period`, when present, includes the current time. Within that selection, the Query Client matches on `connectionType` and `payloadType` (see [use case 4](#use-case-4-endpoint-discovery)). When multiple valid Endpoints remain for the same Organization or HealthcareService and the same `connectionType`/`payloadType` combination, this indicates either intentional redundancy (multiple endpoints due to different software systems) or a registration error.

Note: FHIR R4 does not define a search parameter for `Endpoint.period`, so the period is evaluated by the Query Client after retrieving candidate Endpoints from the local replica.


### Transactions

Transactions between Service Providers and the LRZa are defined here. Other (local or 3rd party) transactions are not specified here. These transactions MAY reuse/adopt IHE mCSD and FHIR transactions, but are not obliged.  

#### Care Services Feed: ITI-130-NL
The Data Source publishes entities to the LRZa Directory using create/update semantics as profiled in the Data Source capability statement. Submitted resources SHALL be validated against the applicable NL-GF profile; invalid resources SHALL be rejected with an `OperationOutcome`. Elements of Organization and Location that the LRZa Directory copies from the KvK and Dezi-register (e.g. the KvK, and URA `identifier`s and SBI `type` codes) are managed by the LRZa: the LRZa Directory SHALL refuse a create, update or delete that adds, modifies or removes such an element (see [LRZa-managed elements](lrza-managed-elements.html)). Resources SHOULD not be deleted; withdrawal SHOULD be expressed through a status change. Updates SHALL use optimistic locking (`If-Match`), which the server supports (see "Concurrency control on updates"). Resources may be published individually or in a `transaction` (all-or-nothing). A Data Source MAY additionally submit a signed `Provenance` referencing the stored resource; this is optional, see [Resource signing](signing.html).
CapabilityStatement: [ITI-130-NL](./CapabilityStatement-nl-gf-directory-for-ITI-130-NL.html)

#### Search Care Services: ITI-90-NL
The Update Client loads/queries directory data for initial population of the local replication using `search-type` interactions without search parameters. The initial load is paged (see National Constraint "Paging and consistent initial load").
CapabilityStatement: [ITI-90-NL](./CapabilityStatement-nl-gf-directory-for-ITI-90-NL.html)

#### Request Care Services Updates: ITI-91-NL
The Update Client retrieves changes from the LRZa Directory using `history-type` interactions per supported resource, optionally constrained by `_since` for incremental synchronization.
CapabilityStatement: [ITI-91-NL](./CapabilityStatement-nl-gf-directory-for-ITI-91-NL.html)

#### Error handling and resilience
All transactions SHALL return a standard FHIR `OperationOutcome` with an appropriate HTTP status code (e.g. `400` malformed request, `401` missing or invalid access token, `403` mutation not covered by the mandate codes of the access token (see [Authentication and authorization](#authentication-and-authorization)), `412` stale version on a concurrent update, `422` profile validation failure or business-rule violation such as a change to an [LRZa-managed element](lrza-managed-elements.html), `429` too many requests when rate limiting applies, `5xx` server error). Clients (Data Source, Update Client) SHALL implement retry with exponential backoff for transient failures (`5xx`, network) and SHALL process synchronization idempotently. When the LRZa Directory applies rate limiting and responds with `429 Too Many Requests`, the client SHALL honor the `Retry-After` header where present and back off before retrying, rather than retrying immediately. A Query Client reads whatever the local replica currently holds; it cannot itself resolve staleness and relies on the Update Client's next synchronization to bring in newer data. Where a workflow cannot tolerate the replica's bounded staleness for a critical decision, the consuming application verifies the relevant information out of band (e.g. directly against the addressed party) rather than treating the directory as authoritative for that decision.




### Entities
Within GF Care Service Directory, several addressable entities are used to capture and publish information. 
An overview of the *most common* elements and relations between entities:

```mermaid
erDiagram
    HealthcareService }o--|| Organization : providedBy
    HealthcareService }o--o{ Location : location
    HealthcareService }o--o{ Location : coverageArea
    HealthcareService }o--o{ Endpoint : endpoint
    Location }o--|| Organization : managingOrganization
    Location }o--o| Location : partOf
    Organization }o--o| Organization : partOf
    Organization }o--o{ Endpoint : endpoint
    Endpoint }o--|| Organization : managingOrganization
    OrganizationAffiliation }o--|| Organization : organization
    OrganizationAffiliation }o--|| Organization : participatingOrganization

    HealthcareService {
        identifier Identifier "1..* (1..1 CustodianAssignedIdentifier)"
        providedBy Reference  "1..1"
        type CodeableConcept "1..*"
        supportedActivityDefinitions canonical "0..* (extension on type)"
        specialty CodeableConcept "0..*"
        name string  "1..1"
        telecom ContactPoint  "0..*"
        location Reference  "0..*"
        coverageArea Reference  "0..*"
        availableTime BackboneElement  "0..*"
        endpoint Reference  "0..*"
    }

    Location {
        identifier Identifier "1..* (1..1 CustodianAssignedIdentifier)"
        status code  "1..1"
        name string  "1..1"
        alias string  "0..*"
        type CodeableConcept  "1..*"
        address Address  "0..1"
        managingOrganization Reference  "1..1"
        partOf Reference  "0..1 (parent Location)"
    }

    Organization {
        identifier Identifier  "1..* (1..1 CustodianAssignedIdentifier)"
        type CodeableConcept  "1..*"
        name string  "1..1"
        alias string  "0..*"
        telecom ContactPoint  "0..*"
        address Address  "0..*"
        partOf Reference  "0..1 (parent Organization)"
        endpoint Reference  "0..*"
    }

    Endpoint {
        status code  "1..1"
        period Period  "0..1"
        connectionType Coding  "1..1"
        payloadType CodeableConcept  "1..*"
        payloadMimeType code  "0..*"
        address url  "1..1"
        managingOrganization Reference  "1..1"
    }

    OrganizationAffiliation {
        identifier Identifier "1..* (1..1 CustodianAssignedIdentifier)"
        active boolean  "1..1"
        organization Reference  "1..1"
        participatingOrganization Reference  "1..1"
        code CodeableConcept  "1..*"
    }
```

A brief description of the entities. The tables list the key elements of each profile; the profiles themselves are normative.

- *Custodian-assigned identifier.* The HealthcareService, Organization, Location and OrganizationAffiliation profiles each require exactly one `identifier` that conforms to [CustodianAssignedIdentifier](./StructureDefinition-nl-gf-custodianassignedidentifier.html). This identifier is assigned by the custodian (the organization that maintains the original record), and has the custodian's URA or KvK number as `assigner`. It is used for provenance and traceability. Other identifiers MAY be added.
- *Value set bindings.* The bindings to NL GF value sets are *extensible*. In addition, an invariant requires that each coded value contains at least one coding from a code system of the bound value set; codings from other code systems MAY be added.

#### HealthcareService
Healthcare services are used to publish which (medical) services are provided by a (child) Organization at some Location(s). Examples include surgical services, antenatal care services, or primary care services. These services in `HealthcareService.type` can be extended by references to specific ActivityDefinitions and PlanDefinitions that are supported. The combination of a HealthcareService offered at a Location may have specific attributes including contact person, hours of operation, etc. Typically, HealthcareServices use Endpoints that support receiving notifications or requests. 
The [NL-GF-HealthcareService profile](./StructureDefinition-nl-gf-healthcareservice.html) is used to represent healthcare service offerings.

Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| identifier (CustodianAssignedIdentifier) | 1..1 | The identifier assigned by the custodian, for provenance and traceability. |
| providedBy → Organization | 1..1 | The organization that provides this service. |
| type | 1..* | The type of service. Extensible binding to [NL GF Service Types](./ValueSet-nl-gf-service-types-vs.html): each `type` SHALL contain at least one coding from HL7 service-type or [NL GF Servicetype](./CodeSystem-nl-gf-servicetype-cs.html), which combines the ZorgDomein care questions (zorgvragen), the Wlz care intensity packages (zorgzwaartepakketten) and the transmural referral orders (transmurale verwijsorders). Codings from other code systems, such as the procedure and care-type code systems of CBV, DHD, Geboortezorg, GGZ, NHG, NZa and WLZ, MAY be added. |
| type.extension:supportedActivityDefinitions | 0..* | Canonical references to ActivityDefinitions or PlanDefinitions that specify the service type further. |
| specialty | 0..* | The specialty of the service. Additional extensible binding to [NL GF HealthcareService Specialty](./ValueSet-nl-gf-healthcare-specialty-vs.html): each `specialty` SHALL contain at least one coding from SNOMED CT or Vektis COD016-VEKT. |
| name | 1..1 | A human-readable name for the service. |
| telecom | 0..* | Contact details for the service. |
| location → Location | 0..* | The location(s) where this service is available. |
| coverageArea → Location | 0..* | The geographic area(s) in which this service is provided, e.g. the Netherlands, provinces or postal-code areas (PC4). Coverage areas are Location resources that form a hierarchy via `partOf`. This guide publishes the coverage areas for the Netherlands, its provinces and all postal-code areas (PC4), derived from CBS open data, each with an identifier with system `https://www.cbs.nl/postcode` and value `NL`, `PV-<province>` (e.g. `PV-Gelderland`) or `PC4-<postal code>` (e.g. `PC4-1013`); see the [example](./HealthcareService-4cec3d3b-5676-52aa-8c99-f4c7aecebc12.html) of a HealthcareService that refers to them. |
| availableTime | 0..* | Times the service is available. |
| endpoint → Endpoint | 0..* | Technical endpoints for notifications or requests. |


#### Organization
Organizations are “umbrella” entities; these may be considered the administrative bodies under whose auspices care services are provided. Typically, (top-level)Organization-instances use Endpoints that publish healthcare data for other (healthcare) organizations to query. Departments of an institution, or other administrative units, may be represented as child Organizations of a parent Organization.
The [NL-GF-Organization profile](./StructureDefinition-nl-gf-organization.html) is used to represent organizations and their hierarchical relations in this guide. Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| identifier (CustodianAssignedIdentifier) | 1..1 | The identifier assigned by the custodian, for provenance and traceability, for example the URA number. |
| identifier (URA or KvK) | 0..* | An Organization SHALL have a URA or KvK identifier, or be `partOf` another Organization. The custodian-assigned identifier can be this identifier. |
| type | 1..* | Type of organization. Extensible binding to [NL GF Organization Types](./ValueSet-nl-gf-org-types-vs.html): each `type` SHALL contain at least one coding from HL7 organization-type or SBI (Standaard Bedrijfsindeling). An SBI code is therefore not required. |
| name | 1..1 | The name of the organization. |
| alias | 0..* | Alternative names. |
| telecom | 0..* | Contact details. |
| address | 0..* | The address(es) of the organization. |
| partOf → Organization | 0..1 | The parent organization (for departments or sub-units). |
| endpoint → Endpoint | 0..* | Technical endpoints used by this organization. Only an Organization with a URA identifier can refer to an Endpoint. |

Organizations registered in the KvK and Dezi-register are imported by the LRZa Directory. When a URA number is linked to a KvK vestiging, that vestiging is also imported as an Organization that is `partOf` the Organization of the company. The elements copied from these registers (e.g. the KvK and URA `identifier`, SBI `type`, `name` and `address`) are managed by the LRZa and SHALL NOT be changed by a Data Source; in an Organization that originates from the KvK, a Data Source SHALL NOT add values to `alias`, `address`, `telecom` or `partOf` either. See [LRZa-managed elements](lrza-managed-elements.html).


#### Endpoint
An addressable entity may be reachable for electronic data exchange through electronic Endpoint(s). An Endpoint may be a FHIR server, a DICOM web service, OAuth token endpoint, or some other mechanism. Typically, Organizations and HealthcareServices refer to Endpoints. This relationship is meant to indicate that, e.g., a care provider (Organization) ***uses*** an Endpoint. An Endpoint also refers to one specific organization that manages the Endpoint (e.g. IT vendor); this is not the organization ***using*** the endpoint.
The [NL-GF-Endpoints profile](./StructureDefinition-nl-gf-endpoint.html) is used to represent electronic access points for data exchange. Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| status | 1..1 | The operational status of the endpoint (e.g. active, off). |
| period | 0..1 | The interval during which the endpoint is expected to be operational. An absent `period.end` means the endpoint is operational until further notice. |
| connectionType | 1..1 | The type of connection. Extensible binding to [NL GF Connection Types](./ValueSet-nl-gf-connection-types-vs.html), which includes the [Core connection types](https://hl7.org/fhir/R4/valueset-endpoint-connection-type.html): the code SHALL come from HL7 endpoint-connection-type or NL GF Authorization Server, or be Koppeltaal `hti-smart-on-fhir`. |
| payloadType | 1..* | The payload type(s) supported. Extensible binding to [NL GF Payload Types](./ValueSet-nl-gf-payload-type-vs.html): each `payloadType` SHALL contain at least one coding from HL7 endpoint-payload-type or NL GF Data Categories. |
| payloadMimeType | 0..* | The mime type(s) of the payload, including the standard version for FHIR endpoints (e.g. `application/fhir+json; fhirversion=4.0`). |
| address | 1..1 | The technical address (URL) of the endpoint. |
| managingOrganization → Organization | 1..1 | The organization that manages this endpoint (e.g. IT vendor). |

##### Scope of Endpoint information

The purpose of an Endpoint in this directory is *discovery*: it tells a system *where* a service can be reached and *which* technical protocol and payload to use (`connectionType`, `payloadType`, `payloadMimeType`, `address`). The terms of use, authentication requirements and security requirements that apply when actually invoking an Endpoint are determined by the trust framework ("afsprakenstelsel") within which the exchange takes place, not by the directory entry. Registering Endpoints centrally is valuable precisely because it makes them discoverable across trust frameworks and use cases, independent of conditions that govern their use.

The directory therefore does not carry per-Endpoint terms of use, authentication or security policy. Transport security and authentication for publishing to the LRZa Directory are covered under [Security](#security); authentication for invoking endpoints is specified in [GF Authentication](authentication.html), and the broader security requirements are addressed in the dedicated security track (see epic [security (#854)](https://github.com/minvws/generiekefuncties-architectuur/issues/854)).
##### Versioning and conformance

Systems may support multiple versions of a standard at the same time, for instance during the transition from FHIR STU3 to FHIR R4 (zib2017 to zib2020). The version of the standard is therefore part of the selection criteria for an Endpoint and is expressed machine-readably in `payloadMimeType`:

- An Endpoint with a FHIR-based `connectionType` (e.g. `hl7-fhir-rest`) SHALL include the FHIR version in its `payloadMimeType` values, using the standard [`fhirversion` MIME-type parameter](https://hl7.org/fhir/R4/http.html#version-parameter): `application/fhir+json; fhirversion=4.0` (R4) or `application/fhir+json; fhirversion=3.0` (STU3).
- A system that serves multiple FHIR versions on the same address lists multiple `payloadMimeType` values on a single Endpoint. A future payload version migration therefore does not require registering a new Endpoint; separate Endpoints are only needed when the versions are served on different addresses.
- When selecting an Endpoint, a Query Client matches on `connectionType`, `payloadType` and — when the payload version matters for the exchange — `payloadMimeType` including its `fhirversion` parameter.
- Free-text fields such as `Endpoint.name` MAY mention a version for readability, but systems SHALL NOT rely on free-text fields for version selection; `payloadMimeType` is the normative source.

The Directory only carries the metadata needed for *selecting* an Endpoint (`connectionType`, `payloadType`, `payloadMimeType`). How detailed conformance information is obtained depends on the connection type:

- FHIR endpoints: the CapabilityStatement of the system itself, available at runtime via `[address]/metadata`.
- IHE SOAP-based profiles (e.g. XDS, XCA): these have no runtime conformance interface; conformance is established out-of-band through IHE Integration Statements and the qualification/admission within the applicable trust framework ("afsprakenstelsel"). What a receiving system can process is declared per document (e.g. `formatCode` in the document metadata), not per Endpoint.
- DICOM(web) endpoints: the vendor's DICOM Conformance Statement.
- Authorization server endpoints: the `.address` SHALL point to the metadata endpoint of the authorization server.

An Endpoint does not state which implementation guides the system supports (for example the Nuts ANW, Huisarts-inzage or IKNL PZP implementation guides). For a FHIR endpoint, Update Clients and Local Replicas MAY retrieve the CapabilityStatement of the Endpoint (`[address]/metadata`) to determine the supported implementation guides from `CapabilityStatement.implementationGuide`.

##### Endpoint lifecycle and transition

An Endpoint's validity can expressed through `status` and `period`:

- `status` describes the operational state of the endpoint itself (`active`, `suspended`, `off`, `entered-in-error`).
- `period` describes the interval during which the endpoint is expected to be operational. An Endpoint without `period.end` is operational until further notice. A `period.start` in the future MAY be used to announce an endpoint ahead of its activation; no separate scheduling mechanism is provided.

When a care provider migrates to another system, the Endpoints of the old and the new system may be *registered* simultaneously, but their periods SHALL be set such that at most one of them is *valid* at any moment: the superseded Endpoint receives a `period.end` at the planned cutover moment and the replacing Endpoint a `period.start` at that same moment. This removes any ambiguity about which Endpoint to use during a transition: data exchange partners select the Endpoint whose period includes the current time (see [Query Client](#query-client)). When a single Data Source is mandated for both changes, it SHOULD apply them atomically in one FHIR transaction Bundle. When two different service providers are involved, both can safely register their change ahead of the cutover moment, because Endpoint selection is driven by `period`, not by registration time.

After the old system has actually been taken out of operation, its Endpoint status SHOULD be set to `off` or deleted.

[Use case 5](#use-case-5-endpoint-transition) illustrates a transition between systems.


#### Location
Locations are physical places where care can be delivered such as buildings (NL: Vestiging), wards, rooms, or vehicles. A Location may have geographic attributes (address, geocode), attributes regarding its hours of operation, etc. Each Location is related to one Organization. A location may have a hierarchical relationship with other locations (e.g. building > floor > room).
The [NL-GF-Location profile](./StructureDefinition-nl-gf-location.html) is used to represent physical care-delivery locations. Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| identifier (CustodianAssignedIdentifier) | 1..1 | The identifier assigned by the custodian, for provenance and traceability. |
| name | 1..1 | The name of the location. |
| type | 1..* | The type of location. Additional extensible binding to [NL GF Location Types](./ValueSet-nl-gf-location-type-vs.html): each `type` SHALL contain at least one coding from SBI or HL7 v3 RoleCode. |
| status | 1..1 | The operational status (e.g. active, inactive). |
| address | 0..1 | The physical address. |
| managingOrganization → Organization | 1..1 | The organization responsible for this location. |
| partOf → Location | 0..1 | The parent location (e.g. building → floor → room). |

Establishments (NL: vestigingen) registered in the KvK are imported by the LRZa Directory as Locations. The elements copied from the KvK (e.g. the vestigingsnummer `identifier`, SBI `type`, `name`, `address` and `position`) are managed by the LRZa and SHALL NOT be changed by a Data Source; a Data Source SHALL NOT add values to `alias`, `address` or `telecom` of these Locations either. See [LRZa-managed elements](lrza-managed-elements.html).


#### OrganizationAffiliation
OrganizationAffiliation resources represent relationships between organizations, for example care providers that collaborate in a region or under an agreement.
The [NL-GF-OrganizationAffiliation profile](./StructureDefinition-nl-gf-organizationaffiliation.html) is used to represent organizational relationships in this guide. Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| identifier (CustodianAssignedIdentifier) | 1..1 | The identifier assigned by the custodian, for provenance and traceability. |
| active | 1..1 | Whether this affiliation is currently active. |
| organization → Organization | 1..1 | The care provider that registers the relationship. |
| participatingOrganization → Organization | 1..1 | The affiliated organization, e.g. a care provider it collaborates with. |
| code | 1..* | The type of affiliation. Extensible binding to [NL GF Affiliation Types](./ValueSet-nl-gf-affiliation-type-vs.html): each `code` SHALL contain at least one coding from HL7 organization-role, e.g. `member` for a collaboration. |

#### Provenance
A `Provenance` resource records the origin and (optionally) a digital signature of a mutation submitted to the LRZa Directory. Signing is optional; when present, a `Provenance` makes the origin and integrity of an accepted mutation independently verifiable by the LRZa Directory, local replicas, auditors and supervisors. A `Provenance` references the stored version of the mutated resource and carries a signature computed over the canonical JSON form of that resource. See the [signed Provenance example](./Provenance-b7d9e2a1-4c3f-5a6b-8e0d-1f2a3b4c5d6e.html) for an `OrganizationAffiliation`, and the [Resource signing](signing.html) page for the step-by-step derivation of its signature. This guide has no Provenance profile: the cardinalities below are those of FHIR R4, and the signing requirements are on the [Resource signing](signing.html) page. Key attributes:

| Attribute | Card. | Description |
|---|---|---|
| target → (mutated resource) | 1..* | A reference(s) to the stored resource this Provenance covers (e.g. `OrganizationAffiliation/{id}`). |
| recorded | 1..1 | The instant the Provenance record was created. |
| agent.type | 0..1 | Role of the agent, e.g. `author` from the [provenance participant type](http://terminology.hl7.org/CodeSystem/provenance-participant-type) code system. |
| agent.who → Organization | 1..1 | The organization responsible for the mutation: the mandated Data Source, or the care provider when it signs a mutation itself. |
| signature | 0..* | The digital signature. Signing is optional. |
| signature.type | 1..* | The signature purpose, from [`urn:iso-astm:E1762-95:2013`](https://hl7.org/fhir/R4/valueset-signature-type.html) (e.g. `1.2.840.10065.1.12.1.1` "Author's Signature"). |
| signature.when | 1..1 | The instant the signature was created. |
| signature.who → Organization | 1..1 | The signer: the mandated Data Source (PKIoverheid), or the care provider when it signs a mutation itself (PKIoverheid, or provisionally UZI). |
| signature.targetFormat | 0..1 | The mime type of the signed content: `application/fhir+json`. The canonicalization (`http://hl7.org/fhir/canonicalization/json#static`) is in the `canon` header of the JWS (see [Resource signing](signing.html)). |
| signature.sigFormat | 0..1 | The mime type of the signature itself: `application/jose` (a detached JWS). |
| signature.data | 0..1 | The base64-encoded detached JWS signature. SHALL be present in a signed Provenance. |

The signature is computed over the **canonical JSON** form of the referenced resource, using canonicalization type `http://hl7.org/fhir/canonicalization/json#static`. This is the FHIR *static* JSON canonicalization: it fixes element ordering to the order defined by the specification and removes insignificant whitespace, so that a replica, auditor or supervisor can reproduce the exact byte sequence that was signed and verify the signature independently. Fixing the canonicalization method is what makes the signature verifiable across parties; both signer and verifier SHALL apply `http://hl7.org/fhir/canonicalization/json#static` before, respectively, computing and checking the detached JWS carried in `signature.data`.

#### Not in scope: Practitioner and PractitionerRole

The data model of the IHE mCSD contains resourcetypes/profiles for Practioner and PractitionerRole. These entities are NOT in scope of the Generic Function Care Service Directory. The main reason is that there is currently no legal basis for the processing of data of healthcare professionals by the 'Landelijk Register Zorgaanbieders' (LRZa).

### Security

A Data Source actor SHALL use mTLS for transport layer security. Qualified certificates from Qualified Trusted Service Providers (like PKIoverheid) should be trusted. ([GF-Adressering, ADR#178](https://github.com/minvws/generiekefuncties-adressering/issues/178)).

#### Authentication and authorization

Data Sources and Update Clients authenticate to the LRZa Directory as specified in [GF Authentication](authentication.html): over mTLS, with an access token that the service provider requests with the JWT bearer grant ([GF-AUTN-4](authentication.html#gf-autn-4-request-access-token)). The assertion contains the mandate of the care provider on whose behalf the service provider acts (`sub`), and `purpose_of_use` `HSYSADMIN`. In `authorization_details`, `locations_organization_id` contains the [service provider identifier](authentication.html#service-provider-identifier) of the organization that operates the LRZa Directory, and `locations` the base URL of the LRZa Directory. A care provider mandates a service provider through its trusted service provider ([Obtaining a mandate](authentication-mandate.html)); it does not register mandates in the LRZa Directory.

The LRZa Directory authorizes each request on the care provider (`sub`) and the `HSYSADMIN` codes in the mandate ([Mandate codes](authentication.html#mandate-codes)):

| Mandate code | The service provider may, on behalf of the care provider in `sub`… | Used by |
|---|---|---|
| `HSYSADMIN-custodian` | read, create, update and delete the care provider's Organizations (the Organization with its URA, and the Organizations that are `partOf` it), Locations (`managingOrganization`), HealthcareServices (`providedBy`) and OrganizationAffiliations (`organization`), including the references from these resources to Endpoints. [LRZa-managed elements](lrza-managed-elements.html) remain excluded. | Data Source |
| `HSYSADMIN-user` | retrieve the LRZa Directory for a local replica ([ITI-90-NL](#search-care-services-iti-90-nl), [ITI-91-NL](#request-care-services-updates-iti-91-nl)), and create, update and delete Endpoints of which the service provider itself is `managingOrganization`. | Update Client; Data Source that registers its own Endpoints |

The LRZa Directory SHALL:
- accept a token request with a mandate that contains `HSYSADMIN-custodian`, `HSYSADMIN-user` or both, and record these codes with the access token;
- reject a request that the mandate codes recorded for the access token do not cover with `403` and an `OperationOutcome`; it rejects a `transaction` Bundle as a whole if one of its entries is not covered;
- for an Endpoint, check that the identifier of `Endpoint.managingOrganization` corresponds to the [service provider identifier](authentication.html#service-provider-identifier) derived from the client certificate: `NTRNL-` followed by its KvK number, or `URA-` followed by its URA.

A service provider that maintains the care provider's entities and also registers its own Endpoints or replicates the LRZa Directory needs both codes; the care provider gives them in one mandate. A care provider that maintains its entities in its own system acts as its own service provider. A care provider can also maintain its entities in the LRZa portal, which then acts as Data Source for that care provider.

An `OrganizationAffiliation` grants no rights (see [OrganizationAffiliation](#organizationaffiliation)). Earlier versions of this guide recorded in an `OrganizationAffiliation` which service provider may manage the entities of a care provider. That was an option in [GF-AUTN-ADR-1](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-1-waar-staat-de-machtiging), which was not chosen: the mandate is presented by the service provider, and the LRZa Directory needs no replica of mandates to verify it.

#### Mutation signing (optional)

Beyond transport security, mutations MAY be signed at record level with a FHIR `Provenance` resource (see National Constraint "Mutation signing (optional)"). Signing is currently *not* mandatory: the LRZa Directory accepts mutations without a `Provenance`. When a `Provenance` is present, the LRZa Directory SHALL verify its signature, and parties that wish to (replica operators, auditors, supervisors) MAY verify it as well. A `Provenance` is signed with a PKIoverheid certificate of the organization responsible for the mutation; because not every care provider holds a PKIoverheid certificate, a care provider that signs a mutation itself MAY provisionally use its UZI server certificate. This makes the provenance chain of each accepted record independently verifiable and detectable across the whole system, without introducing a new certificate chain. The [Resource signing](signing.html) page gives a worked example of how such a signature is created and verified.


### Example use cases


#### Use Case #2a: Update Client Initial Load
The following sequence diagram illustrates how an Update Client performs the paged initial load of a local replica, records the sync timestamp, and runs a `_history` catch-up before serving Query Clients:

```mermaid
sequenceDiagram
    participant QD as Directory<br/>(local replica)
    participant QUC as Query and Update<br/>Client
    participant LRZa as LRZa Directory

    activate QUC
    Note over QUC: Initial load — replica state: LOADING
    loop For each resource type (in recommended order)
        QUC->>LRZa: GET /{resourceType}
        activate LRZa
        LRZa-->>QUC: Bundle (searchset, page 1)<br/>Bundle.meta.lastUpdated = T0
        Note over QUC: Keep T0 as sync timestamp<br/>(LRZa time, from first page, once)
        QUC->>QD: persist page (batch/upsert)
        activate QD
        QD-->>QUC: 200 OK
        deactivate QD
        loop While Bundle.link[next] present
            QUC->>LRZa: GET {next}
            LRZa-->>QUC: Bundle (searchset, next page)
            QUC->>QD: persist page (batch/upsert)
            activate QD
            QD-->>QUC: 200 OK
            deactivate QD
        end
        deactivate LRZa
    end
    Note over QUC,QD: Pages are streamed: each page is written<br/>before the next is fetched.

    Note over QD,LRZa: Catch-up for mutations<br/>during the (non-atomic) load
    loop For each resource type
        QUC->>LRZa: GET /{resourceType}/_history?_since=T0
        activate LRZa
        LRZa-->>QUC: Bundle (history delta)
        deactivate LRZa
        QUC->>QD: persist delta (batch/upsert)
        activate QD
        QD-->>QUC: 200 OK
        deactivate QD
    end
    Note over QUC,QD: Initial load complete. Replica state: READY.<br/>Retain sync timestamp for next sync.
    deactivate QUC
```

#### Use Case #2b: Update Client Incremental Sync
The following sequence diagram illustrates the periodic incremental synchronization, including delta processing, status changes, retry on transient failure, and advancing the sync timestamp:

```mermaid
sequenceDiagram
    participant QD as Directory<br/>(local replica)
    participant QUC as Query and Update<br/>Client
    participant LRZa as LRZa Directory

    Note over QUC: Periodic incremental sync<br/>(single interval for all resource types — see SLA)
    activate QUC
    loop For each resource type
        QUC->>LRZa: GET /{resourceType}/_history?_since={sync ts}
        activate LRZa
        alt success
            LRZa-->>QUC: Bundle (history delta) incl. status changes<br/>(inactive / off / entered-in-error)
        else transient failure (5xx / network)
            LRZa-->>QUC: error
            Note over QUC: Retry with exponential backoff from the<br/>same {sync ts} (do not advance the timestamp)
        end
        deactivate LRZa
    end
    QUC->>QD: persist delta (batch/upsert)
    activate QD
    QD-->>QUC: 200 OK
    deactivate QD
    Note over QUC,QD: Sync complete.<br/>Advance sync timestamp to {sync ts}
    deactivate QUC
```

#### Use Case #2c: Optimistic Locking on Update
The following sequence diagram illustrates the recommended optimistic-locking flow when a Data Source updates a resource: it reads the current `ETag`, sends the update with `If-Match`, and — if another writer advanced the version first — receives `412 Precondition Failed`, then re-reads and retries:

```mermaid
sequenceDiagram
    participant DS as Data Source
    participant LRZa as LRZa Directory

    Note over DS,LRZa: Optimistic locking on update
    DS->>LRZa: GET /Organization/123
    activate LRZa
    LRZa-->>DS: 200 OK, ETag W/"3"
    deactivate LRZa
    Note over DS: Prepare update based on version 3
    DS->>LRZa: PUT /Organization/123, If-Match W/"3"
    activate LRZa
    alt current version is still 3
        LRZa-->>DS: 200 OK, ETag W/"4"
        Note over DS: Update applied
    else another writer advanced it to 4 first
        LRZa-->>DS: 412 Precondition Failed (OperationOutcome)
        deactivate LRZa
        Note over DS: Re-read, re-base the change<br/>on the latest version, retry
        DS->>LRZa: GET /Organization/123
        activate LRZa
        LRZa-->>DS: 200 OK, ETag W/"4"
        deactivate LRZa
        DS->>LRZa: PUT /Organization/123, If-Match W/"4"
        activate LRZa
        LRZa-->>DS: 200 OK, ETag W/"5"
        deactivate LRZa
    end
```

#### Use Case #3: Healthcare service Query
The patient, Vera Brooks, consults with her physician who recommends surgery. The physician can assist the patient in finding a suitable care provider, taking into consideration the location and specialty for orthopedic surgeons.
- Vera Brooks sees her family physician, Dr. West, regarding a recent knee injury.
- Dr. West diagnoses the problem as a torn ACL and decides to refer Vera to a clinic that provides orthopedic specialists.
- Dr. West uses her EHR query tool, which implements a Query Client to search for orthopedic healthcare services within 30km of Vera’s home.
- The EHR retrieves the information from the Directory and displays it to Dr. West.
- Vera and Dr. West decide on the Orthopedic department at Hospital East; Dr. West prepares a referral.

```mermaid
sequenceDiagram
    actor Patient as Vera
    actor Doctor as Dr. West
    participant EHR as EHR (Query Client)
    participant CSD as Directory<br/>(local replica)

    activate Patient
    activate Doctor
    Patient->>Doctor: My knee hurts
    Doctor->>Doctor: diagnosis = torn ACL
    activate EHR
    Doctor->>EHR: use EHR's custom query tool,<br/>search for orthopedic services,<br/>within 30km of Vera's home
    activate CSD
    EHR->>CSD: Find Matching Care Services request<br/>GET [base]/HealthcareService?<br/>type=consultation&specialty=orthopedics
    CSD-->>EHR: response
    EHR->>CSD: Get (parent) Organizations and Locations<br/>for HealthcareServices<br/>GET /Organization/[id], GET /Location/[id], etc
    CSD-->>EHR: response
    EHR->>EHR: Filter results on distance to Vera's home
    deactivate CSD
    EHR-->>Doctor: Review results<br/>with office address, hours of operation
    Doctor-->>Patient: Review and discuss options
    deactivate Patient
    deactivate Doctor
    deactivate EHR
```

#### Use Case #4: Endpoint Discovery
Dr. West just created a referral (for patient Vera Brooks from use case #3). The EHR has to notify Hospital East and the Orthopedic department of this referral. This may include some recurring requests:
- The EHR looks up the HealthcareService instance of the Orthopedic department at the (local) Directory, fetches the related endpoints and checks if these support a 'Request' payloadType. The EHR sends the notification and referral-workflow continues.

```mermaid
sequenceDiagram
    actor Doctor as Dr. West
    participant EHR as EHR
    participant CSD as Directory<br/>(local replica)
    participant EHR2 as Endpoint supporting<br/>Transfer of care<br/>@Hospital East

    activate Doctor
    activate EHR
    rect rgb(238, 242, 245)
        Note over Doctor,EHR: create referral
        Doctor->>EHR: create referral for Dr. East<br/>for Orthopedic department at Hospital East
    end
    activate CSD
    EHR->>CSD: Find HealthcareService of Orthopedic<br/>department including Endpoints<br/>GET /HealthcareService/[id], GET /Endpoint/[id]
    EHR->>EHR: Check Endpoints for 'Transfer of care' support
    deactivate CSD
    EHR-->>Doctor: If no endpoint found: Use other means to send referral
    deactivate Doctor
    activate EHR2
    EHR->>EHR2: Post notification to Endpoint<br/>of Hospital East with referral ID
    deactivate EHR
    deactivate EHR2
```

#### Use Case #5: Endpoint Transition
The general practice from use case #1 replaces its EHR system and plans a cutover moment at which the new system takes over:
- The new service provider registers the Endpoint(s) of the new system with `period.start` set to the cutover moment.
- The superseded Endpoint receives a `period.end` at the same cutover moment — applied by the currently mandated service provider, or combined with the previous step in one transaction Bundle when a single Data Source is mandated for both changes.
- Update Clients synchronize both registrations to the local replicas. Query Clients keep selecting the old Endpoint until the cutover moment, and the new Endpoint thereafter; at no moment are both Endpoints valid.
- After the old system is decommissioned, its Endpoint status is set to `off`.

```mermaid
sequenceDiagram
    actor Admin as Care provider<br/>administrator
    participant SPNew as New EHR<br/>(Data Source B)
    participant SPOld as Old EHR<br/>(Data Source A)
    participant LRZa as LRZa Directory
    participant Replica as Directory<br/>(local replica)
    participant QC as EHR at other<br/>care provider<br/>(Query Client)

    Note over Admin,QC: In this example the practice plans the cutover<br/>to the new EHR at 2024-01-15.

    Note over Admin,QC: Before cutover (2024-01-15)
    activate Admin
    Admin->>SPNew: Prepare migration to new EHR
    activate SPNew
    SPNew->>LRZa: POST /Endpoint<br/>(status=active, period.start=2024-01-15)
    activate LRZa
    deactivate SPNew
    Admin->>SPOld: End usage per 2024-01-15
    activate SPOld
    SPOld->>LRZa: PUT /Endpoint/[old]<br/>(period.end=2024-01-15)
    deactivate SPOld
    deactivate Admin
    Note right of LRZa: Both Endpoints are registered, but their periods<br/>do not overlap: at any moment at most one Endpoint<br/>is valid. If one Data Source is authorized for both<br/>changes, they SHOULD be combined in a single<br/>transaction Bundle.
    Replica->>LRZa: Sync updates (ITI-91)
    activate Replica
    deactivate LRZa
    QC->>Replica: Find Endpoints of the practice
    activate QC
    QC->>QC: Filter: status=active and<br/>period includes now → old Endpoint

    Note over Admin,QC: After cutover (2024-01-15)
    QC->>Replica: Find Endpoints of the practice
    QC->>QC: Filter: status=active and<br/>period includes now → new Endpoint
    deactivate QC
    deactivate Replica

    Note over Admin,QC: After decommissioning the old system
    SPOld->>LRZa: PUT /Endpoint/[old] (status=off)
```



### Roadmap for Care Service Directory

- Security specifications must be aligned with LDN 'veilig netwerk' specifications
- Profile of [GF Authentication](authentication.html) for the LRZa Directory: how a client finds the authorization server of the LRZa Directory. The LRZa Directory is not a care provider and has no mandate, so [Verification of the source](authentication.html#verification-of-the-source) does not apply.
- Access for parties that replicate the LRZa Directory without acting on behalf of a care provider, such as the NVI.
- Digital signing of mutations (FHIR `Provenance`) is currently optional; making it mandatory will hardening security and trustworthiness of the data 
- Versioning of information standards / implementation guides per Endpoint (e.g. which zib release or IG package) is to be elaborated in alignment with the national choice of standards ([epic standaardenkeuze](https://github.com/minvws/generiekefuncties-architectuur/issues/876)); the NDH [fhir-ig extension](https://hl7.org/fhir/us/ndh/StructureDefinition-base-ext-fhir-ig.html) is a candidate mechanism.