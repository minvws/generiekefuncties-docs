<div markdown="1" class="w-100 bg-info">

> [Open issues and Architectural Decision Records (ADRs) can be found in the GitHub repository](https://github.com/minvws/generiekefuncties-docs/issues)

</div>

Every published version, with its guide, release notes and NPM package, is listed in the [publication history](https://fhir.generiekefuncties.nl/history.html).

### Version: 26.3.0
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/26.3.0)
- [Compare this version to 26.2.0](https://github.com/minvws/generiekefuncties-docs/compare/26.2.0...26.3.0)
#### Significant changes:
- Identification; added concept documentation for secondary use, including ten design decisions tested against the EHDS and communication patterns for pseudo-BSN issuance and use in opt-out checks, localization, re-identification and data provision. The guide explains which parties process the BSN and includes an example of reversible pseudonyms.
- General; reorganized the navigation around identification, authentication, authorization and addressing, with links to their related topics.
- Authorization; the main authorization page and secondary-use authorization page are placeholders pending further documentation.
- Care Services; **breaking:** the LRZa Directory authorizes Data Sources and Update Clients with mandates as specified in [GF Authentication](authentication.html), with `purpose_of_use` `HSYSADMIN`: the mandate code `HSYSADMIN-custodian` (replacing `lrza-careprovider-admin`) to maintain the Organizations, Locations, HealthcareServices and OrganizationAffiliations of a care provider, and `HSYSADMIN-user` (replacing `lrza-endpoint-admin`) to replicate the LRZa Directory and maintain the service provider's own Endpoints. See [Authentication and authorization](csd.html#authentication-and-authorization). The [Handboek Adressering](csd-handbook.html) and the ITI-130-NL, ITI-90-NL and ITI-91-NL CapabilityStatements are updated accordingly.
- Care Services; **breaking:** `OrganizationAffiliation` no longer records which service provider may manage the entities of a care provider. Recording mandates in the LRZa as `OrganizationAffiliation` was an option in [GF-AUTN-ADR-1](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-1-waar-staat-de-machtiging), but was not chosen. An `OrganizationAffiliation` now only represents a relationship between organizations, such as care providers that collaborate in a region, and grants no rights. The NL GF Authorization Type CodeSystem (`nl-gf-authorization-type-cs`, with `lrza-careprovider-admin` and `lrza-endpoint-admin`) is removed; the NL GF Affiliation Type value set now contains the HL7 organization-role codes only, and the examples are regional collaborations (`member`).
- Care Services; the [Resource signing](signing.html) example now signs an `OrganizationAffiliation` for a regional collaboration, with a signature that verifies against the canonical JSON shown. A care provider that signs a mutation itself MAY provisionally use its UZI server certificate.
- Localization; clients authenticate to the NVI with mandates as specified in [GF Authentication](authentication.html). Registration and maintenance accept `purpose_of_use` `TREAT`, `PATRQT` or `HRESCH`, with the mandate code `TREAT-custodian`, `PATRQT-custodian` or `HRESCH-custodian`; a search accepts `TREAT`, `ETREAT`, `PATRQT` or `HRESCH`, with `TREAT-user`, `ETREAT-user`, `PATRQT-user` or `HRESCH-user`. The NVI passes the `purpose_of_use` of a search on in the Authorization Decision. The registering client in `meta.source` uses the `client_id` of GF Authentication: the URL of the client's Client ID Metadata Document. See [Authentication and Authorization](localization.html#authentication-and-authorization).
- Authentication; the [mandate codes](authentication.html#mandate-codes) for `ETREAT`, `PATRQT` and `HRESCH` now also cover searching or registering at the NVI for that purpose.
- Authorization; added a [prototype of a citizen interface for consent choices](GFZeggenschap-burgerinterface-optieC-TnB-Centraal.html) (in Dutch, not a real service), in which each choice is linked to an HL7 v3 ActReason purpose of use.

### Version: 26.2.0
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/26.2.0)
- [Compare this version to 26.1.1](https://github.com/minvws/generiekefuncties-docs/compare/26.1.1...26.2.0)
#### Significant changes:
- Maintenance updates to FSH artifacts and local build tooling.
- Payload types; the NL GF Payload Types value set directly includes HL7 endpoint-payload-type (`any` and `none`) and NL GF data categories, matching the Endpoint profile's existing coding requirement. It no longer imports the R4 example value set's IHE document-format codes, whose code system is unavailable during terminology expansion.
- Care Services; **breaking:** the codes of the [NL GF Zorgvragen CodeSystem](CodeSystem-nl-gf-zorgvragen-cs.html) changed from hierarchical text codes (e.g. `aanvullende-zorg.leefstijlcoaching`) to 5-digit numeric codes, numbered from `10000` in the code system's order (e.g. `aanvullende-zorg` is `10000` and `aanvullende-zorg.leefstijlcoaching` is `10001`). The hierarchy and display names are unchanged. HealthcareService resources and searches using the previous codes must be updated.
- Care Services; added the [NL GF Servicetype CodeSystem](CodeSystem-nl-gf-servicetype-cs.html) for types of care services, now used by the NL GF Service Types value set. It combines codes from several sources: the care questions of the NL GF Zorgvragen CodeSystem (with the same codes), and exactly one equivalent code for every Wlz care intensity package (zorgzwaartepakket) of iWlz COD163, except the administrative codes 996–999. Where a care question duplicates a care intensity package, only the package code is kept (Palliative care, `10409`, is covered by 10VV, `10493`). The care intensity packages are grouped under the care question for their Wlz sector: VV under Nursing, personal care & home care (with 9VV A and 9VV B under 9VV); GGZ B, C and W under Mental health care; VG, LVG/SGLVG, LG, ZGvis and ZGaud under new sector codes below Disability care. These additions are numbered `10424`–`10493`. The concept maps [Zorgvragen to Servicetypes](ConceptMap-zorgvragen-to-servicetypes.html) and [COD163 Zorgzwaartepakket to Servicetypes](ConceptMap-cod163-to-servicetypes.html) translate both sources to their equivalent Servicetype codes.
- Care Services; added the [NL GF Transmurale verwijsorders CodeSystem](CodeSystem-nl-gf-transmurale-verwijsorders-cs.html) with 218 types of transmural referral orders (transmurale verwijsorders) of Dutch hospitals and rehabilitation centres (`20000`–`20217`). They are deduplicated from the descriptions of the individual orders, which differ in organisation name, location, abbreviation, spelling, urgency, setting and process. The [Transmurale verwijsorders to Servicetypes](ConceptMap-transmurale-verwijsorders-to-servicetypes.html) concept map maps each type to exactly one equivalent Servicetype code. Types of care that the Servicetype CodeSystem did not contain were added to it (`10494`–`10643`): disciplines without any Servicetype code (for example Radiology, Emergency department, Cardiothoracic surgery, Intensive care and allied health care), and more specific codes below an existing Servicetype code (for example Neurosurgery, Interventional cardiology and the radiotherapy tumour groups).
- Care Services; **breaking:** each HealthcareService `type` SHALL now contain at least one coding from HL7 service-type or the NL GF Servicetype CodeSystem (previously NL GF Zorgvragen). 
- Care Services; this guide now publishes the actual coverage areas (no longer examples) for the whole of the Netherlands: the country, all provinces (12) and all postal-code areas (PC4, 4,070), generated from CBS open data (CBS Gebiedsindelingen 2026 and the CBS PC4 dataset). Each PC4 area is part of its province, and each province is part of the Netherlands, via `Location.partOf`. Each area has an identifier with system `https://www.cbs.nl/postcode` (e.g. `NL`, `PV-Gelderland`, `PC4-1013`).
- Care Services; clarified that an Endpoint does not state which implementation guides the system supports (e.g. Nuts ANW, Huisarts-inzage or IKNL PZP). For a FHIR endpoint, Update Clients and Local Replicas MAY retrieve these from `CapabilityStatement.implementationGuide` (`[address]/metadata`); see [Versioning and conformance](csd.html#versioning-and-conformance).

### Version: 26.1.1
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/26.1.1)
- [Compare this version to 26.1.0](https://github.com/minvws/generiekefuncties-docs/compare/26.1.0...26.1.1)
#### Significant changes:
- IG Publication improvements

### Version: 26.1.0
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/26.1.0)
- [Compare this version to 26.0.0](https://github.com/minvws/generiekefuncties-docs/compare/26.0.0...26.1.0)
#### Significant changes/Closed issues:
- Authentication; added the [GF Authentication](authentication.html) specification (draft): how two healthcare providers establish each other's identity, and the purpose of an exchange, when exchanging health data through their service providers. It specifies URA-signed mandates (machtigingen) issued as SD-JWT Verifiable Credentials, OAuth 2.0 client authentication with Client ID Metadata Documents, token requests, and validation by the authorization and resource servers. The underlying memos ([Harmonisatie van authenticatie en autorisatie voor BgZ en eOverdracht](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html), approved by MT DICIO, and [Vervolg harmonisatie: clientregistratie en machtiging](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html)) are included as pages.
- Authentication; added the `URA-signed-mandate` SD-JWT VC Type Metadata (published under `/vct/`), the `URA-signed-mandate` code to the NL GF Authorization Types CodeSystem and the NL GF Payload Types value set, the `openid4vci` connectionType code (Credential Issuer endpoints) to the NL GF Authorization Server CodeSystem, and the NL GF Purpose of Use value set.
- Localization; the registration key now includes the registering client (`meta.source`): the NVI stores one `Patient` resource per patient, custodian and Localization Registration Client. A custodian MAY use more than one registration client (e.g., an EHR and a PACS); each client maintains only its own registrations. The registering client is never returned to data users and does not affect search results.
- Localization; Authorization Decision: the NVI timeout for the custodian's response is lowered from 10 seconds to 1 second, and the requested data categories are clarified to be the `organization.endpoint.payload-type` values in the search; when the search specifies no data categories, the NVI sends one `HEAD` request on `Patient`.
- General; the canonical URL of this guide changed from `http://fhir.generiekefuncties.nl` to `https://fhir.generiekefuncties.nl`.

### Version: 26.0.0
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/26.0.0)
- [Compare this version to 1.0.0](https://github.com/minvws/generiekefuncties-docs/compare/1.0.0...26.0.0)
#### Significant changes/Closed issues:
- Care Services; added the [Handboek Adressering voor zorgaanbieders](csd-handbook.html), a non-technical guide (in Dutch) for care providers covering an introduction to the generic functions and GF Addressing, its relation to other generic functions (including data retrieval with Localization), LandelijkAfsprakenStelsel TA's (a.k.a. Twiin TA's) and existing address services, the data model with fictional care provider examples, the roles of IT service providers, and a step-by-step plan.
- Localization; localization records (NVI-pseudonyms) no longer contain a data-category code.
- Localization; data users search with a search context (zoekcontext) containing custodian characteristics, and the NVI only returns relevant custodians with an allow Authorization Decision (HEAD request on the custodian's FHIR API). Localization-Patients contain a custodian-assigned patient identifier.
- Care Services; added [LRZa-managed elements](lrza-managed-elements.html), listing the Organization and Location elements and codes copied from the KvK and Dezi-register (including the Organization and Location created from a KvK vestiging to which a URA number is linked); the LRZa Directory refuses mutations of these elements by Data Sources. Documented the resources of the ITI-130-NL CapabilityStatement accordingly.
- Care Services; renamed the data category property `fhir-resourcetype-params` to `path-query-param`: the relative path(s) and query parameters under the base URL in `Endpoint.address` at which a payload is offered. An authorization server Endpoint (connectionType from the NL-GF Authorization Server CodeSystem) points to the metadata endpoint of the authorization server and has payloadType `none`.
- Care Services; added the optional `HealthcareService.coverageArea`, with example coverage-area Locations (provinces, cities and postal-code areas). A register/structure for coverage-area Locations is on the roadmap.
- Care Services; `Endpoint.connectionType` is now primarily bound (extensible) to the NL-GF Connection Types value set, instead of through an additional binding, so codes from the NL-GF Authorization Server CodeSystem (e.g. `oauth-nuts`) no longer cause a binding warning against the NL-GF-Endpoint profile.

### Version: 1.0.0
- [Implementation Guide](https://build.fhir.org/ig/minvws/generiekefuncties-docs/branches/1.0.0/)
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/1.0.0)
- [Compare this version to 0.9.0-ballot](https://github.com/minvws/generiekefuncties-docs/compare/0.9.0-ballot...1.0.0)
#### Significant changes/Closed issues:
- Pseudonymisation; added the pseudonymisation specification, including the requirement to use JSON Canonicalization Scheme (JCS) for PRS input.
- Care Services; clarified Endpoint lifecycle, period-based transitions and selection, and added machine-readable FHIR version guidance.
- Care Services; added synchronization requirements for paging, concurrency, retention and error handling, and expanded Endpoint management and directory support.
- Care Services; added Chamber of Commerce (KvK) data transformation guidance and support for publishing notification Endpoints.
- Localization; removed Device and used the OAuth client ID as the source.
- Authorization; added resource signing requirements and support for deletes.
- Terminology and interoperability; added subscription as a data category, a code system for care questions, and aligned the guide with EHDS.

### Version: 0.9.0-ballot
- [Implementation Guide](https://build.fhir.org/ig/minvws/generiekefuncties-docs/branches/0.9.0-ballot/)
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/0.9.0-ballot)
- [Compare this version to v0.1.0](https://github.com/minvws/generiekefuncties-docs/compare/v0.1.0...0.9.0-ballot)
#### Significant changes/Closed issues:
- Care-services; Simplified architecture and synchronization between directories.
- Care-services; Support for Endpoint-management for all organizations that own/operate endpoints (not just the service providers that supply an mCSD-Directory); added OrganizationAffiliations-profile and Device-profile 
- Care-services & Localization; updated codesystem/valueset 'data categories' for (Care-services) Endpoint.payloadType and (Localization) List.code (a.k.a. 'zorgcontext'). 'Oauth'-endpoints are specified by connectionType (not PayloadType)
- Care-services; Renamed transactions and CapabilityStatements to, e.g., ITI-91-***NL*** to reflect Generic Function Care Service Directory is the Dutch implementation of the IHE mCSD implementation Guide
- Care-services; Added structuremaps for Chamber-of-commerce (KvK) data transformation to FHIR Organization and Location resourcetypes


### Version: v0.1.0 
- [Implementation Guide](https://build.fhir.org/ig/minvws/generiekefuncties-docs/branches/v0.1.0/)
- [Source code](https://github.com/minvws/generiekefuncties-docs/tree/v0.1.0)