This FHIR Implementation Guide specifies the Generic Function Identification, a national initiative led by the Dutch Ministry of Health, Welfare and Sport (VWS). The GF Identification aims to establish a standardized, interoperable system for identifying healthcare organizations, IT vendor organizations, healthcare professionals, patients and data-objects, enabling reliable and efficient exchange of health data across healthcare systems and organizations.

This guide specifies the identifiers and authentic sources to be used. Key design principles include:
- Conform to national healthcare information models ('Zorginformatiebouwstenen')
- Conform to national FHIR-profiles ('nl-core profiles')
- Each identifier originates from one authentic source

By adhering to these principles, this Implementation Guide supports consistent and secure identification fostering improved interoperability within the healthcare ecosystem.

### Solution overview

The GF Identification follows the national FHIR-profiles for patient, healthcare provider and health professional. For the identification of non-care-provider organizations the GF Identification uses the Chamber of Commerce. For data-object identification a globally resolvable URL is used.

### Data-object Identification

Data objects (e.g. Observation, Condition, Medication, or HealthcareService resources) are identified by an identifier ***that was assigned by the original custodian***. The custodian is "The entity that is accountable for maintaining a true an accurate copy of the ***original*** record". I.e. this custodian is responsible for the 'single source of truth' for this data object. The 'custodian-assigned-identifier' is the unambiguous and persistent identifier for both the data object and the custodian. 

Example identifier for a Condition registered at a Care provider with URA-number '11111111':
```
"identifier": [{
    "system": "https://cp1-test.example.org/Condition",
    "value": "8cdd8f8d-f75b-4285-851e-ff302dad46fb",
    "use": "official",
    "assigner": {
        "identifier": {
        "system": "urn:oid:2.16.528.1.1007.3.3",
        "value": "11111111",
        "type": {
            "coding": [{
                "code": "custodian",
                "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type"
    }]}}}}]
```

Example identifier for a HealthcareService (registered at the [LRZa Directory](./csd.html#lrza-directory) with KvK-number of custodian CiBG):
```
"identifier": [{
    "system": "urn:ietf:rfc:3986",
    "value": "urn:uuid:9d47ca45-4166-4531-a23d-ef5fa613ece4",
    "use": "official",
    "assigner": {
    "identifier": {
        "system": "http://kvk.nl",
        "value": "50000535",
        "type": {
        "coding": [{
            "code": "custodian",
            "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type"
    }]}}}}]
```

However, the custodian may have multiple systems or endpoints that expose the data-object in varying formats (e.g. FHIR STU3 and R4). Systems may also changes over time. This requires a lookup of the actual system/endpoint using [GF Care Service Directory](./csd.md)

This identifier is applied in the profiles specified in this IG (e.g. [NL-GF-Organization](./StructureDefinition-nl-gf-organization.html) or [NL-GF-HealthCareService](./StructureDefinition-nl-gf-healthcareservice.html)) and example FHIR-resources (e.g. [Organization](./Organization-e1ce0872-8a80-5fdd-8b30-a3b2203ef46b.json.html) (department), [Condition](./Condition-5a7f34e7-9b7b-4e5c-ba7c-890edbc4d757.json.html) and [Task](./Task-a0fc5221-bcd9-46f1-922f-c2913dae5d63.json.html) that references the example Organization/department). For discussion and other solutions that were considered, see [GF-Identification, ADR#48](https://github.com/nuts-foundation/nl-generic-functions-ig/issues/48) and [GF-Identification, ADR#33](https://github.com/nuts-foundation/nl-generic-functions-ig/issues/33).

### Patient Identification

Patients are identified by BSN ([nl-core-Patient](http://nictiz.nl/fhir/StructureDefinition/nl-core-Patient)). Patient identification serves two purposes in GF:
- it ensures that exchanged data relate to the right patient;
- it represents the treatment relationship between the patient and the data user.

A care provider identifies a patient when the patient first seeks care from it. A data user that uses a patient identifier in a GF transaction therefore states that it has identified the patient for the care it provides. GF has no separate register or token for treatment relationships.

#### Patient identifiers

| Identifier | System | Used for | Source |
|---|---|---|---|
| BSN | `http://fhir.nl/fhir/NamingSystem/bsn` (OID `2.16.840.1.113883.2.4.6.3`) | Patient records, data requests to custodians, input for pseudonymisation | BSN registers, consulted through [SBV-Z](https://www.sbv-z.nl/) |
| NVI pseudonym | [NVI Identifier](./StructureDefinition-nl-gf-nvi-identifier.html) | Registration and search in [GF Localization](./localization.html) | Derived from the BSN by the [Pseudonym Registration Service](./pseudonymisation.html) |
| Custodian-assigned identifier | The custodian's own namespace | [Authorization Decisions](./localization.html#gf-loc-5-authorization-decision) by the custodian | Custodian |
| Healthcare attributes | Set of the patient's Member State of affiliation | Cross-border exchange through MyHealth@EU | Member State of affiliation |

#### Treatment relationship

A treatment relationship (behandelrelatie) is the relationship between a patient and the care professional who has a treatment agreement with the patient (art. 7:446 BW), who is directly involved in carrying out that agreement, or who substitutes for that care professional ([Wabvpz](https://wetten.overheid.nl/BWBR0023864) art. 1(k)). NEN 7510-2 § 9.1.1 limits access to personal health information to users who have such a relationship with the patient. NEN 7513 § 7.4.7 requires the audit log to record the protocol by which the treatment relationship was established, where applicable.

GF represents the treatment relationship as follows:
1. The data user identifies the patient while providing care, as required by the [legal requirements](#legal-requirements).
2. The data user sends the BSN, or a pseudonym derived from it, in a GF transaction. The access token identifies the care provider and the practitioner (see [GF Localization](./localization.html#authentication-and-authorization)).
3. The NVI and the custodian rely on this statement and log it.

A treatment relationship is necessary for access, but not sufficient. The custodian's authorization policy decides, including the patient's consent where required (for example [Wabvpz](https://wetten.overheid.nl/BWBR0023864) art. 15a).

```mermaid
flowchart TD
    start([Patient seeks care]) --> how{Identification}
    how -->|In person| doc[Check identity document,<br/>record type and number]
    how -->|Online| eid[eID means at assurance<br/>level substantial or high]
    how -->|Referral or transfer| ref[BSN from the referring<br/>care provider]
    how -->|Emergency| emg[Identity not established:<br/>request and consult only]
    doc --> sbvz[Verify BSN through SBV-Z]
    eid --> sbvz
    sbvz --> bsn[BSN in patient record]
    ref --> bsn
    bsn --> gf[GF transaction with BSN or NVI pseudonym,<br/>care provider and practitioner]
    emg --> gf
    gf --> cus[Custodian: authorization policy,<br/>consent and audit log]
```

#### Legal requirements

##### Dutch law

The [Wabvpz](https://wetten.overheid.nl/BWBR0023864) (formerly Wbsn-z) sets the rules for patient identification by care providers:

| Requirement | Source |
|---|---|
| The care provider processes the BSN to ensure that the personal data it processes for care relate to that patient. | Wabvpz art. 4(1) |
| The care provider establishes the patient's identity and BSN when the patient first seeks care from it. | Wabvpz art. 5(a) |
| The care provider establishes the identity with a valid identity document, such as a passport, identity card, residence document or driving licence, and records the type and number of the document. | Wabvpz art. 6; [WID](https://wetten.overheid.nl/BWBR0006297) art. 1 |
| The care provider verifies the BSN in the BSN number register and registrations, which also show whether a Dutch identity document is valid. In practice, it uses [SBV-Z](https://www.sbv-z.nl/). It may skip this check if it obtained the BSN from the BRP, or from another BSN user that must verify it by law, such as a referring care provider. | Wabvpz art. 7; [Wabb](https://wetten.overheid.nl/BWBR0022428) art. 3 |
| The care provider records the BSN with the patient's data, and always includes it when it provides these data to another care provider, the CIZ or a health insurer. | Wabvpz art. 8(1), 9(1) |
| The care provider processes the BSN of a legal representative or authorised person who accesses the patient's record only to establish that person's identity and authority. | Wabvpz art. 4(2) |
| In emergency care, the care provider may deviate from art. 5–7 for as long as necessary. If the identity has not been established, the BSN may only be used to request and consult the patient's data; art. 8 and 9 (recording and providing the BSN) do not apply. | Wabvpz art. 12 |

##### European law

For exchange through MyHealth@EU, [Regulation (EU) 2025/327](http://data.europa.eu/eli/reg/2025/327/oj) (EHDS) art. 16 and [Implementing Regulation (EU) 2026/2099](https://eur-lex.europa.eu/eli/reg_impl/2026/2099/oj/eng) set these requirements:

| Requirement | Article | Applies from |
|---|---|---|
| Before requesting a patient's data through MyHealth@EU, the health professional or healthcare provider identifies the patient. It may collect the patient's healthcare attributes for this. | 4(1) | 26 March 2027 |
| For a request that the patient submits online, the health professional identifies and authenticates the patient with an eIDAS electronic identification means at assurance level substantial, or high from 26 March 2030. | 4(2) | 26 March 2027 |
| For an authorised person or legal representative, the health professional identifies that person and verifies their authority. | 4(3) | 26 March 2027 |
| The requesting national contact point (NCP) sends the patient's healthcare attributes to the NCP of the other Member State. If the attributes are incomplete, the health professional asks the patient for the missing ones. | 5(1), 5(3) | 26 March 2027 |
| Each Member State defines its set of healthcare attributes for identifying patients and notifies it to the Commission, which publishes it. | 3(1), 3(2) | Notification by 26 March 2028 |
| On request, the Member State of affiliation issues the patient's healthcare attributes to the patient's European Digital Identity Wallet. Health professionals accept healthcare attributes from the wallet, in person and online. | 3(3), 5(2) | 26 March 2029 |
| The requesting NCP sends the identification data of the health professional and healthcare provider, as listed in the [Annex](https://eur-lex.europa.eu/eli/reg_impl/2026/2099/oj/eng#anx_1). Health professionals authenticate at assurance level substantial, or high from 26 March 2032. | 6, 7 | 26 March 2027 |

##### MyHealth@EU in the Netherlands

[NCPeH-NL](https://www.ncpeh.nl/documenten/vraag-en-antwoord/algemeen/hoe-werkt-het-ncpeh-nl), operated by CIBG, is the Dutch national contact point. A Dutch health professional retrieves the Patient Summary of a patient from another EU Member State as follows:
1. The patient reads and signs the [Patient Information Notice](https://ec.europa.eu/assets/sante/health/pins/netherlands/netherlands_psb_english.pdf) (PIN). A separate procedure applies if the patient cannot sign, for example when unconscious.
2. The health professional logs in to NCPeH-NL, verifies the patient's identity, and enters the identification data that the Member State of affiliation requires. The administrative data used for identification are name, date of birth, sex and nationality.
3. The Member State of affiliation verifies the identity through the NCPeH network and checks the patient's consent.
4. If identification fails, the Patient Summary is not available.

NCPeH-NL does not store the Patient Summary; the care provider stores it in its own record.

#### Technical requirements

##### Data user

A data user, and every client that acts for it, such as a [Localization Search Client](./localization.html#localization-search-client) or a [Pseudonymization Client](./pseudonymisation.html#pseudonymization-client):
- SHALL use a patient identifier in a GF transaction only for a patient with whom the practitioner on whose behalf it acts has a current or starting treatment relationship;
- SHALL use only a BSN that it established as required by Wabvpz art. 5–7, or, for a referral or transfer before the first contact, that it received from the referring care provider (art. 7(2)). A BSN that was only looked up from demographic data, such as name, date of birth and address, does not meet this requirement, except to request and consult data in emergency care (art. 12);
- SHALL record how it identified the patient: the identity document type and number, the eID means and assurance level, the referring care provider, or the emergency exception;
- SHOULD log this as the treatment-relationship protocol (NEN 7513 § 7.4.7) for each GF transaction;
- SHOULD identify a patient who seeks care online with an eID means at assurance level substantial or high, such as [DigiD](https://www.digid.nl/) Substantieel or Hoog. For exchange through MyHealth@EU, this is required (Implementing Regulation (EU) 2026/2099 art. 4(2)).

##### Custodian

A Custodian Server:
- SHALL support patient search by identifier, as the [EU Health Data API](https://hl7.eu/fhir/health-data-api/en/patient-match.html) does by constraining IHE PDQm [ITI-78](https://profiles.ihe.net/ITI/PDQm/ITI-78.html) to require the `identifier` parameter. This covers `Patient?identifier=http://fhir.nl/fhir/NamingSystem/bsn|[BSN]` and chained `patient.identifier` searches on the resource types it exposes;
- SHALL NOT resolve a patient for a GF transaction from demographic data alone;
- SHALL treat the patient identifier in a request, together with the authenticated care provider and practitioner, as the data user's statement of a treatment relationship, and SHALL log both (NEN 7513);
- SHALL evaluate its authorization policy, including consent, for every request. A patient identifier alone never grants access.

GF transactions do not use `Patient/$match` ([ITI-119](https://profiles.ihe.net/ITI/PDQm/ITI-119.html)), which the EU Health Data API offers for cases without a patient identifier: a GF data user always identifies the patient by BSN.

In [GF Localization](./localization.html), the NVI pseudonym carries the data user's statement. The Localization Search Client derives it from the BSN. The NVI then requests the Authorization Decision with the custodian-assigned identifier and the data user's identity ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)), so the custodian does not receive the BSN.

##### Cross-border exchange

GF Localization and GF Pseudonymisation require a BSN. For a patient from another EU Member State without a BSN, the data user uses MyHealth@EU through NCPeH-NL instead, and identifies the patient with the healthcare attributes of the Member State of affiliation. From 26 March 2029, it SHALL accept these attributes from the patient's European Digital Identity Wallet (Implementing Regulation (EU) 2026/2099 art. 5(2)). For the identification data of the care provider and practitioner, see [GF Localization](./localization.html#authentication-and-authorization).

### Practitioner Identification

Practitioners' main identifier is the UZI number (to be renamed in DEZI number) as specified in the [nl-core-HealthProfessional-Practitioner profile](http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthProfessional-Practitioner). The authentic source for this identifier is Dezi-register that is administered by CIBG.

### Care Provider Identification

Care providers' main identifier is the URA number as specified in the [nl-core-HealthcareProvider-Organization profile](http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthcareProvider-Organization). The authentic source for this identifier is URA-register that is administered by CIBG. However, organization departments, locations and healthcare services aren't registered in the LRZa (URA-register). These entities can be identified by the mandatory [local data-object identifier](#data-object-identification).

#### Role
<a name="careprovider.role"></a>
Care provider organizations are further classified by their role using the [Nictiz healthcare provider roles](https://decor.nictiz.nl/ad/#/nictiz2bbr-/terminology/codesystems/2.16.840.1.113883.2.4.15.1060/2024-11-14T22:13:01).

The system for this classification is `2.16.840.1.113883.2.4.15.1060`.

### Organization Identification

Non-care-provider organizations, like EHR software vendors, are identified by their (Dutch) Chamber of Commerce number (`identifier.system: http://www.kvk.nl/`). The authentic source for this identifier is handelsregister that is administered by Kamer van Koophandel.
