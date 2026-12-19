GF Citizen Data Control (Generieke Functie Zeggenschap) lets citizens record, in one place, their choices about the use of their health data: whether care providers at other institutions may access it for their care, and whether it may be used for quality improvement and research. The choices are stored centrally in the Citizen Data Control Register (zeggenschapsregister), which knows a citizen only by a pseudo-BSN. Custodians retrieve the choices of a patient before they make data available.
{: .ig-lead}

> **Note:** This page is a draft. Screenshots of a prototype of the citizen interface are shown with the examples. The functional requirements, assumptions and design decisions are in [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html) (in Dutch).

### Scope

This page specifies:
- how a citizen records his or her choices through a citizen interface, and how the Citizen Data Control Register stores them under a pseudo-BSN;
- how a custodian retrieves and evaluates the choices of a patient;
- the Consent profiles for primary use (treatment) and for secondary use (quality improvement and research).

This page does not specify:
- the design of the citizen interface, and how pseudonyms are derived ([GF Pseudonymization](./pseudonymisation.html));
- access to data within one care provider: a choice concerns access by and disclosure to other parties;
- emergency treatment (`ETREAT`), which is out of scope by policy decision (assumption 3 in [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html#aannames));
- representation of a citizen, and support for citizens with fewer digital skills: these are separate functions (assumption 4 in [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html#aannames));
- consent for a specific study, or for the collection of new body material.

### Terminology

| Term | Meaning |
|---|---|
| Citizen Data Control Register | The central service that stores the choices of citizens as Consent resources (*zeggenschapsregister*). |
| Citizen | The natural person whose health data the choices concern. In the Consent resources, the patient. |
| Custodian | A care provider that holds data for a patient and makes it available (*bronhouder*), as in [GF Localization](./localization.html#terminology). |
| Consent Management Client | The software through which a citizen views and records his or her choices: the centrally hosted citizen interface, or a citizen interface in an MGO or PGO app. |
| Consent Query Client | The software of a custodian, such as an EHR, that retrieves the choices of a patient. |
| Register pseudonym | The pseudo-BSN by which the Citizen Data Control Register knows a citizen. The [PRS](./pseudonymisation.html) derives it from the BSN for the Citizen Data Control Register only. |
| Primary use | Use of health data for the care of the patient: purpose of use `TREAT`. |
| Secondary use | Use of health data for quality improvement (`HQUALIMP`) and research (`HRESCH`), and of body material for research. |
| Sub-purpose | One question about secondary use, as a code in the [NL GF Secondary Use Purpose CodeSystem](./CodeSystem-nl-gf-secondary-use-purpose-cs.html). Each sub-purpose specializes an HL7 v3 ActReason purpose of use. |
| Exception | A nested `provision` in a Consent, which reverses the root provision for some care providers, a sub-purpose or a kind of data. |

When this page says that a citizen or custodian sends a request, its Consent Management Client or Consent Query Client sends it.

### Solution overview

Citizens record their choices:

1. The citizen opens the citizen interface and logs in with DigiD, through the trusted authentication service (VAD, *Vertrouwde Authenticatie Dienst*). DigiD gives the VAD the BSN, encrypted for the PRS, as in [SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid).
2. The PRS decrypts the BSN and derives the register pseudonym from it, performing the client steps of [GF-PSD-1](./pseudonymisation.html#gf-psd-1-evaluate-blinded-input) itself. Through the VAD, the Consent Management Client receives the PRS object: the JWE for the Citizen Data Control Register and the `blind_factor`. The client and the VAD never see the BSN, and the Citizen Data Control Register never receives it.
3. The client retrieves the current choices of the citizen from the Citizen Data Control Register, and shows them. Without stored choices, it shows the defaults.
4. The citizen changes his or her choices, and the client records them: one Consent for primary use and one for secondary use.
5. The Citizen Data Control Register de-blinds the pseudonym and stores the Consents under it.

Custodians retrieve the choices of a patient:

1. Before a custodian makes data available, for example in an [Authorization Decision](./localization.html#gf-loc-5-authorization-decision) or before a release for secondary use, it derives the register pseudonym of the patient with the PRS.
2. It searches the Citizen Data Control Register for the Consent for the purpose of the disclosure: `TREAT` for primary use, `HRESCH` for secondary use.
3. It evaluates the Consent, together with its own authorization policy. Without a Consent, the defaults apply.

```mermaid
flowchart LR
    C([Citizen]) --> CMC["Consent Management Client<br/>(citizen interface or MGO/PGO app)"]
    C -- DigiD --> VAD["Vertrouwde Authenticatie Dienst (VAD)"]
    VAD -- "BSN, encrypted for the PRS" --> PRS[Pseudonym Registration Service]
    VAD -- "PRS object" --> CMC
    CMC -- "GF-CDC-1, GF-CDC-2" --> ZR[("Citizen Data Control<br/>Register")]
    CQC["Consent Query Client<br/>(custodian)"] -- GF-PSD-1 --> PRS
    CQC -- GF-CDC-3 --> ZR
```

### Actors

| Actor | Role | Transactions | Requirements |
|---|---|---|---|
| [Citizen Data Control Register](#citizen-data-control-register) | Stores the choices of citizens under the register pseudonym, and answers searches (IHE PCF: Consent Registry) | Server for [GF-CDC-1](#gf-cdc-1-retrieve-consents) to [GF-CDC-3](#gf-cdc-3-search-consent) | [CapabilityStatement](./CapabilityStatement-nl-gf-citizen-data-control-register.html), [Consent profiles](#data-models) |
| [Consent Management Client](#consent-management-client) | Shows and records the choices of a citizen (IHE PCF: Consent Recorder) | Client for [GF-CDC-1](#gf-cdc-1-retrieve-consents) and [GF-CDC-2](#gf-cdc-2-record-consent) | [Consent profiles](#data-models), [Mapping from the citizen interface](#mapping-from-the-citizen-interface) |
| [Consent Query Client](#consent-query-client) | Retrieves the choices of a patient for a custodian (IHE PCF: Consent Authorization Server) | Client for [GF-CDC-3](#gf-cdc-3-search-consent) | [Evaluating a consent](#evaluating-a-consent) |
| [Pseudonym Registration Service](#pseudonym-registration-service) | Evaluates the OPRF for register pseudonyms | See [GF Pseudonymization](./pseudonymisation.html) | [GF Pseudonymization](./pseudonymisation.html) |

#### Citizen Data Control Register

The Citizen Data Control Register SHALL implement these [FHIR capabilities](./CapabilityStatement-nl-gf-citizen-data-control-register.html), and publish its [Protected Resource Metadata](#authentication-and-authorization). It stores, per citizen, at most one Consent for primary use and at most one Consent for secondary use, under the register pseudonym. It SHALL NOT store the BSN, and SHALL NOT return the register pseudonym.

#### Consent Management Client

The Consent Management Client SHALL support [GF-CDC-1](#gf-cdc-1-retrieve-consents) and [GF-CDC-2](#gf-cdc-2-record-consent), and record the answers of the citizen as specified in [Mapping from the citizen interface](#mapping-from-the-citizen-interface).

The client does not receive the BSN. The citizen logs in with DigiD through the VAD, as in [SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid): DigiD gives the VAD the BSN encrypted for the PRS, and the PRS derives the register pseudonym from it, performing the client steps of [GF-PSD-1](./pseudonymisation.html#gf-psd-1-evaluate-blinded-input) itself. The client receives the resulting PRS object through the VAD, and SHALL NOT store it beyond the session of the citizen.

#### Consent Query Client

The Consent Query Client acts for a custodian. It SHALL support [GF-CDC-3](#gf-cdc-3-search-consent), and the custodian SHALL evaluate the result as specified in [Evaluating a consent](#evaluating-a-consent). The custodian SHALL store the last result per patient, to apply it when the Citizen Data Control Register cannot be reached (see [Error handling](#error-handling)).

#### Pseudonym Registration Service

The Pseudonym Registration Service (PRS) derives the register pseudonym as for the NVI in [GF Localization](./localization.html#gf-loc-1-register-patient), with the Citizen Data Control Register as recipient: `recipientOrganization` is the [service provider identifier](./authentication.html#service-provider-identifier) of the organization that operates the Citizen Data Control Register, and `recipientScope` is `zeggenschapsregister`. For the Consent Management Client, and for a custodian that holds only a pseudo-BSN, the PRS also performs the client steps itself ([SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid), [SG-ID-4](./identification-su.html#sg-id-4-zeggenschapscheck)).

### Transactions

| ID | Transaction | Client | Server | IHE PCF |
|---|---|---|---|---|
| GF-CDC-1 | [Retrieve Consents](#gf-cdc-1-retrieve-consents) | Consent Management Client | Citizen Data Control Register | Access Consent [ITI-108]: search |
| GF-CDC-2 | [Record Consent](#gf-cdc-2-record-consent) | Consent Management Client | Citizen Data Control Register | Access Consent [ITI-108]: create and update |
| GF-CDC-3 | [Search Consent](#gf-cdc-3-search-consent) | Consent Query Client | Citizen Data Control Register | Access Consent [ITI-108]: search |

The transactions are, as close as possible, based on Access Consent [ITI-108] of [IHE PCF](https://profiles.ihe.net/ITI/PCF/).

Each request identifies the citizen by a register patient identifier: the base64url-encoded PRS object with the JWE (`evaluated_output`) and the `blind_factor`, as for the NVI in [GF-LOC-1](./localization.html#gf-loc-1-register-patient). The client obtains a new PRS object for each transaction. The Citizen Data Control Register decrypts and de-blinds it to find the register pseudonym. In the examples below, `{register-patient-identifier}` stands for this value.

#### GF-CDC-1: Retrieve Consents

The Consent Management Client retrieves the current choices of the citizen, to show them.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-citizen-data-control-register.html) (`search-type` interaction, `patient` search parameter).

**Request.** The client SHALL search using `POST [base]/Consent/_search` with `Content-Type: application/x-www-form-urlencoded`, so the PRS object is not exposed in URLs or access logs:

```
POST [base]/Consent/_search HTTP/1.1
Authorization: [access token]
Content-Type: application/x-www-form-urlencoded

patient:identifier=http://generiekefuncties.nl/zeggenschapsregister/identifier|{register-patient-identifier}
```

**Response.** `200 OK` with a `searchset` Bundle with the Consents of the citizen: none, one or two. Each Consent carries its `meta.versionId`, which the client uses for an update ([GF-CDC-2](#gf-cdc-2-record-consent)). The Consents contain no `patient.identifier`, and are marked with the `SUBSETTED` tag. Without a Consent of a type, the client shows the defaults for that type (see [Data models](#data-models)).

#### GF-CDC-2: Record Consent

The Consent Management Client records the choices of the citizen, one Consent per type.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-citizen-data-control-register.html) (`create` and `update` interactions), [Consent for primary use](./StructureDefinition-nl-gf-consent-primary-use.html), [Consent for secondary use](./StructureDefinition-nl-gf-consent-secondary-use.html).

**Request.** For a type without a stored Consent, the client SHALL create it with a conditional create, so a retry never creates a second Consent of that type:

```
POST [base]/Consent HTTP/1.1
Authorization: [access token]
Content-Type: application/fhir+json
If-None-Exist: patient:identifier=http://generiekefuncties.nl/zeggenschapsregister/identifier|{register-patient-identifier}&purpose=http://terminology.hl7.org/CodeSystem/v3-ActReason|TREAT
```

The condition contains the same PRS object as `patient.identifier` in the Consent, and the root purpose of the type: `TREAT` for primary use, `HRESCH` for secondary use.

For a stored Consent, the client SHALL update it with the version that it retrieved:

```
PUT [base]/Consent/[id] HTTP/1.1
Authorization: [access token]
Content-Type: application/fhir+json
If-Match: W/"[versionId]"
```

The Consent SHALL conform to its profile, and SHALL contain the register patient identifier in `patient.identifier` and the moment of the choice in `dateTime`. The client sends the whole Consent: an answer that the citizen did not change is sent again.

**Processing.** The Citizen Data Control Register SHALL:
1. decrypt and de-blind the register patient identifier, and replace it in the Consent by the register pseudonym before it stores the Consent;
2. for an update, reject the request if the register pseudonym differs from that of the stored Consent;
3. validate the Consent against its profile.

**Response.**

| Status | Meaning |
|---|---|
| `201 Created` | The Citizen Data Control Register created the Consent. |
| `200 OK` | The Citizen Data Control Register updated the Consent, or, on a conditional create, a Consent of that type exists. The client SHALL then retrieve it ([GF-CDC-1](#gf-cdc-1-retrieve-consents)) and update it. |
| `412 Precondition Failed` | The version in `If-Match` is not the current version, or more than one Consent matches the condition. The client SHALL retrieve the Consents again. |

For other errors, see [Error handling](#error-handling).

#### GF-CDC-3: Search Consent

The Consent Query Client retrieves the choice of a patient for the purpose for which the custodian makes data available.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-citizen-data-control-register.html) (`search-type` interaction, `patient`, `purpose` and `status` search parameters).

**Request.**

```
POST [base]/Consent/_search HTTP/1.1
Authorization: [access token]
Content-Type: application/x-www-form-urlencoded

patient:identifier=http://generiekefuncties.nl/zeggenschapsregister/identifier|{register-patient-identifier}
&purpose=http://terminology.hl7.org/CodeSystem/v3-ActReason|TREAT
&status=active
```

The `purpose` is `TREAT` for the Consent for primary use, and `HRESCH` for the Consent for secondary use, also when the custodian supplies data for `HQUALIMP`.

**Response.** `200 OK` with a `searchset` Bundle with at most one Consent, without `patient.identifier` and marked with the `SUBSETTED` tag. An empty Bundle means that the patient has recorded no choice of this type; the defaults then apply.

In a Consent for primary use, the Citizen Data Control Register SHALL leave out of the exception each `actor` that identifies the care provider in `sub` of the access token, and SHALL leave out the exception if no `actor` remains. An exception concerns a care provider as a data user at other custodians, not its own record. A custodian therefore never sees what the citizen chose about itself (EHDS, art. 8; [GF-CDC-ADR-10](./citizen-data-control-adrs.html#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug)). The Consent for secondary use is returned without omissions.

The custodian SHALL:
- search for each decision;
- store the result for the patient, the Consent or the absence of a Consent, replacing the previously stored result, and use a stored result only as specified in [Error handling](#error-handling);
- evaluate the Consent as specified in [Evaluating a consent](#evaluating-a-consent).

### Data models

GF Citizen Data Control has two types of Consent. Both are FHIR R4 Consent resources with `scope` `patient-privacy`, `category` LOINC `59284-0`, `policy.uri` `https://eur-lex.europa.eu/eli/reg/2025/327/oj` (the EHDS, the law on which the choices are based), and a `patient` identified by the [Citizen Data Control Register Identifier](#citizen-data-control-register-identifier). The type of the root provision records the decision, as in IHE Privacy Consent on FHIR. Neither has a `policyRule`: in HL7 v3, `OPTIN` is the assent and `OPTOUT` the dissent of the patient, which the root provision already records. The two types differ in their purpose of use, their root provision and their exceptions:

| | [Consent for primary use](#consent-for-primary-use) | [Consent for secondary use](#consent-for-secondary-use) |
|---|---|---|
| Profile | [NL GF Consent for Primary Use](./StructureDefinition-nl-gf-consent-primary-use.html) | [NL GF Consent for Secondary Use](./StructureDefinition-nl-gf-consent-secondary-use.html) |
| Purpose of use (root provision) | `TREAT` | `HRESCH` and `HQUALIMP` |
| Root provision | `permit` ('Ja') or `deny` ('Nee') | Always `permit` |
| Exceptions | At most one nested provision of the opposite type, with the care providers that are an exception | One nested `deny` per sub-purpose or kind of data to which the citizen objects |
| Without a Consent | Access is allowed | All sub-purposes are allowed, except research with raw genetic data |

The defaults follow the citizen interface, in which 'Ja' is preselected for every question, except the sub-question about raw genetic data. An answer 'Ja' is not recorded as an exception.

#### Citizen Data Control Register Identifier

The [Citizen Data Control Register Identifier](./StructureDefinition-nl-gf-citizen-data-control-register-identifier.html) identifies the citizen in `Consent.patient.identifier`, with system `http://generiekefuncties.nl/zeggenschapsregister/identifier`. In a request, its value is the base64url-encoded PRS object. The Citizen Data Control Register stores the de-blinded register pseudonym instead, and never returns it. `Consent.patient` contains no reference.

#### Consent for primary use

The [NL GF Consent for Primary Use](./StructureDefinition-nl-gf-consent-primary-use.html) records whether care providers at other institutions may access the citizen's health data for treatment, as in the HL7 example [Withhold consent for disclosure to a specific provider organization](https://hl7.org/fhir/R4/consent-example-notOrg.json.html).

| Element | Card. | Description |
|---|---|---|
| status | 1..1 | `active` for the current choice. A Consent that was recorded by mistake is `entered-in-error`. |
| scope, category, policy.uri | 1..1 | `patient-privacy`; LOINC `59284-0`; `https://eur-lex.europa.eu/eli/reg/2025/327/oj` |
| patient.identifier | 1..1 | The [Citizen Data Control Register Identifier](#citizen-data-control-register-identifier). |
| dateTime | 1..1 | When the citizen recorded the choice. |
| provision.type | 1..1 | `permit` if the citizen answered 'Ja', `deny` if 'Nee'. |
| provision.purpose | 1..1 | `TREAT` |
| provision.provision | 0..1 | The exception: the care providers for which the opposite applies. Its `type` is the opposite of the root provision (`nl-gf-consent-pu-1`). |
| provision.provision.actor | 1..* | One per care provider, with `role` `IRCP` (information recipient), and in `reference.identifier` its URA (`http://fhir.nl/fhir/NamingSystem/ura`), or for a care provider in another EU Member State its identifier in the national register, such as the IK number in Germany. Each care provider occurs once (`nl-gf-consent-pu-2`). |

With 'Ja', the root provision permits access, and the exception denies it to the care providers that the citizen excludes. With 'Nee', the root provision denies access, and the exception permits it to the care providers that the citizen chooses.

Examples:
- ['Ja', without exceptions](./Consent-nl-gf-consent-primary-use-permit-example.html);
- ['Ja', except two care providers](./Consent-nl-gf-consent-primary-use-permit-exceptions-example.html), one of which is a German hospital;
- ['Nee', except two care providers](./Consent-nl-gf-consent-primary-use-deny-exceptions-example.html).

The answers of these examples in the citizen interface (in the same order; click to enlarge):

<div>
<a href="citizen-data-control-ui-primary-use-permit.png"><img src="citizen-data-control-ui-primary-use-permit.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Ja', without exceptions."/></a>
<a href="citizen-data-control-ui-primary-use-permit-exceptions.png"><img src="citizen-data-control-ui-primary-use-permit-exceptions.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Ja', except Zorgcentrum De Horizon and a German hospital."/></a>
<a href="citizen-data-control-ui-primary-use-deny-exceptions.png"><img src="citizen-data-control-ui-primary-use-deny-exceptions.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee', except Huisartsenpraktijk De Linde and Duinzicht Ziekenhuis."/></a>
</div>

#### Consent for secondary use

The [NL GF Consent for Secondary Use](./StructureDefinition-nl-gf-consent-secondary-use.html) records to which secondary use the citizen objects. Its root provision always permits: health data is available for secondary use unless the citizen objects (EHDS, art. 71). Each 'Nee' to a question is a nested `deny` with a sub-purpose. Each 'Nee' to a sub-question about research is a nested `deny` for `HRESCH` with the class of that kind of data.

| Element | Card. | Description |
|---|---|---|
| status, scope, category, policy.uri, patient.identifier, dateTime | | As in the [Consent for primary use](#consent-for-primary-use). |
| provision.type | 1..1 | `permit` |
| provision.purpose | 2..2 | `HRESCH` and `HQUALIMP` (`nl-gf-consent-su-1`) |
| provision.provision | 0..5 | One per sub-purpose or kind of data to which the citizen objects, each once (`nl-gf-consent-su-2`). |
| provision.provision.type | 1..1 | `deny` |
| provision.provision.purpose | 1..1 | The sub-purpose, or `HRESCH` for research with one kind of data. |
| provision.provision.class | 0..1 | With `HRESCH` only: `Specimen`, `Immunization` or `MolecularSequence` ([NL GF Secondary Use Data Classes](./ValueSet-nl-gf-secondary-use-data-class-vs.html), `nl-gf-consent-su-3`). Not combined with a `deny` for `research` (`nl-gf-consent-su-4`). |

The sub-purposes ([NL GF Secondary Use Purpose CodeSystem](./CodeSystem-nl-gf-secondary-use-purpose-cs.html)):

| Sub-purpose | Specializes | A `deny` records |
|---|---|---|
| `quality-registry` | `HQUALIMP` | The objection to the supply of data to a quality registry in the register of Zorginstituut Nederland (Wkkgz, art. 11q(1)(d), from 1 January 2027). |
| `research` | `HRESCH` | The objection to research (EHDS, art. 71). It covers all research, including research with body material, vaccination data and raw genetic data. |
| `incidental-findings` | `HRESCH` | The request not to be informed of significant findings (EHDS, art. 58(3)). |

The kinds of data with a sub-question, asked only after a 'Ja' to research:

| Kind of data | Default | `class` | Note |
|---|---|---|---|
| Body material | Ja | `Specimen` | Body material that remains after diagnosis or treatment (BW, art. 7:467); not the collection of new body material. |
| Vaccination data | Ja | `Immunization` | Which vaccinations the citizen received, and when. |
| Raw genetic data | Nee | `MolecularSequence` | The sequence of the citizen's DNA (EHDS, art. 51(1)(f)). Research with it requires a 'Ja' (assumption 6 in [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html#aannames)). Results derived from it, such as a variant in an Observation, fall under `research`. Raw genetic data is often stored outside the EHR, for example as sequence files at a laboratory; the custodian applies the choice to those data too. |

Examples:
- [the defaults](./Consent-nl-gf-consent-secondary-use-default-example.html), with the objection to research with raw genetic data;
- [objection to quality registries, and to research with body material and vaccination data](./Consent-nl-gf-consent-secondary-use-partial-example.html);
- ['Nee' to all questions](./Consent-nl-gf-consent-secondary-use-optout-example.html).

The answers of these examples in the citizen interface (in the same order; click to enlarge):

<div>
<a href="citizen-data-control-ui-secondary-use-default.png"><img src="citizen-data-control-ui-secondary-use-default.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: the defaults; 'Nee' only for DNA data."/></a>
<a href="citizen-data-control-ui-secondary-use-partial.png"><img src="citizen-data-control-ui-secondary-use-partial.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee' to quality registries, body material and vaccination data."/></a>
<a href="citizen-data-control-ui-secondary-use-optout.png"><img src="citizen-data-control-ui-secondary-use-optout.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee' to all questions."/></a>
</div>

#### Mapping from the citizen interface

The Consent Management Client records the answers in the citizen interface as follows. An answer 'Ja' to a question about secondary use adds nothing.

| Question or field | Answer | Consent |
|---|---|---|
| Mogen zorgverleners uw gezondheidsgegevens bij andere instellingen bekijken als dat nodig is voor uw zorg? | Ja | Primary use: `provision.type` `permit` |
| | Nee | Primary use: `provision.type` `deny` |
| Zorginstellingen (with Ja: excluded; with Nee: chosen) | One or more care providers | Primary use: `provision.provision` of the opposite type, with an `actor` per care provider |
| Mogen kwaliteitsregistraties uw gezondheidsgegevens gebruiken om de zorg te verbeteren? | Nee | Secondary use: `deny` for `quality-registry` |
| Mogen onderzoekers uw gezondheidsgegevens gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `research` |
| Mogen onderzoekers ook uw lichaamsmateriaal gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `HRESCH` with the class `Specimen` |
| Mogen onderzoekers ook uw vaccinatiegegevens gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `HRESCH` with the class `Immunization` |
| Mogen onderzoekers ook uw DNA-gegevens gebruiken voor onderzoek? (default 'Nee') | Nee | Secondary use: `deny` for `HRESCH` with the class `MolecularSequence` |
| Wilt u het weten als onderzoek een aandoening vindt die te behandelen is? | Nee, ik wil dit niet weten | Secondary use: `deny` for `incidental-findings` |

Before the answers are recorded, the citizen interface shows them in a check screen. With a restriction for primary use, it warns about the consequences for the citizen's care (EHDS, art. 8); with 'Ja' without exceptions, it shows no warning.

<a href="citizen-data-control-ui-check-warning.png"><img src="citizen-data-control-ui-check-warning.png" width="40%" style="float: none" alt="Check screen of the citizen interface with a warning about the consequences of a restriction for care."/></a>

### Evaluating a consent

A custodian evaluates the Consent together with its own authorization policy. A permit in GF Citizen Data Control never grants access by itself: the custodian still applies the other rules for the exchange, such as those of [GF Authentication](./authentication.html).

#### Primary use

For a request from a care provider (the data user, identified by its URA in `sub` of the access token) for the purpose `TREAT`, the custodian SHALL:
1. search the Consent for primary use ([GF-CDC-3](#gf-cdc-3-search-consent));
2. without a Consent: allow;
3. with a root provision `permit`: allow, unless the care provider is an actor in the exception;
4. with a root provision `deny`: deny, unless the care provider is an actor in the exception.

The custodian SHALL NOT reveal to the data user that the patient restricted access (EHDS, art. 8): it answers a deny because of the Consent like any other deny.

#### Secondary use

Before a custodian uses or discloses data or body material for a sub-purpose, for example before a release to a Secure Processing Environment ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)) or the re-identification of a patient to inform him or her of a significant finding ([SG-ID-6](./identification-su.html#sg-id-6-re-identificatie-bij-een-nevenbevinding)), it SHALL:
1. search the Consent for secondary use ([GF-CDC-3](#gf-cdc-3-search-consent));
2. without a Consent: allow, except research with raw genetic data: deny;
3. with a `deny` for the sub-purpose: deny, unless the law requires or allows the use regardless of the objection, such as for public bodies with a task in public health (EHDS, art. 71(4));
4. for research with body material, vaccination data or raw genetic data: also deny with a `deny` for `HRESCH` with the matching class, under the same condition;
5. otherwise: allow.

An objection to research applies to data permits that are granted after the objection (EHDS, art. 71(3)).

### Error handling

The Citizen Data Control Register SHOULD return an `OperationOutcome` that describes the error for every `4xx` and `5xx` response.

| Status | Cause | Client action |
|---|---|---|
| `400 Bad Request` | The request is malformed, for example a search without `patient:identifier`. | Correct the request. Do not retry unchanged. |
| `401 Unauthorized` | The access token is missing, expired, or invalid. | Obtain a new token and retry. |
| `403 Forbidden` | The client is not authorized for this request, for example a custodian that searches for a type of Consent that its `purpose_of_use` does not cover, or an update for another citizen. | Do not retry. |
| `412 Precondition Failed` | The version in `If-Match` is not current, or a conditional create matches more than one Consent. | Retrieve the Consents again ([GF-CDC-1](#gf-cdc-1-retrieve-consents)). |
| `422 Unprocessable Entity` | The Consent does not conform to its profile, or the Citizen Data Control Register cannot decrypt or de-blind the register patient identifier. | Correct the Consent or obtain a new PRS object. |
| `5xx` | The Citizen Data Control Register cannot process the request. | Retry later. |

If the Citizen Data Control Register or the PRS cannot be reached in time, or returns a `5xx` status, the custodian SHALL apply the result that it stored for the patient at its last search ([GF-CDC-3](#gf-cdc-3-search-consent)): the stored Consent, or the defaults if the patient had no Consent. Without a stored result, the custodian SHALL deny the disclosure, and SHALL NOT apply the defaults. In other error cases, the custodian SHALL deny the disclosure ([GF-CDC-ADR-11](./citizen-data-control-adrs.html#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)).

### Security

| Transaction | OAuth client | Access token identifies | Never sent |
|---|---|---|---|
| PRS evaluation | Consent Query Client | As for [GF-CDC-3](#gf-cdc-3-search-consent), with the scope `prs:oprf-pseudonym` ([GF Pseudonymisation](./pseudonymisation.html#security)) | The BSN or the derived pseudonym, to the PRS |
| Register pseudonym for the citizen interface | VAD, to the PRS | An [open issue](#open-issues) | The readable BSN, to the VAD and the Consent Management Client: DigiD encrypts it for the PRS |
| [GF-CDC-1](#gf-cdc-1-retrieve-consents) and [GF-CDC-2](#gf-cdc-2-record-consent) | Consent Management Client | The client; the citizen is identified by the register patient identifier | The BSN, to the Citizen Data Control Register |
| [GF-CDC-3](#gf-cdc-3-search-consent) | Consent Query Client | The custodian (`sub`) and the `purpose_of_use` | The BSN, to the Citizen Data Control Register; the register pseudonym, to the custodian |

#### Authentication and Authorization

The Consent Query Client authenticates to the PRS as specified in [GF Pseudonymisation](./pseudonymisation.html#authentication-and-authorization), with the `purpose_of_use` and mandate code of its search ([GF-CDC-3](#gf-cdc-3-search-consent)).

The citizen logs in with DigiD, at least at level Substantieel, through the VAD. The Consent Management Client does not receive the BSN, but the PRS object that the PRS derives from it (see [Consent Management Client](#consent-management-client)). How the Consent Management Client authenticates to the Citizen Data Control Register, and the VAD to the PRS, is an [open issue](#open-issues).

The Citizen Data Control Register SHALL publish its authorization servers in its Protected Resource Metadata ([RFC 9728](https://www.rfc-editor.org/rfc/rfc9728)), as a resource server does in [GF-AUTN-3](./authentication.html#gf-autn-3-get-protected-resource-metadata). A client retrieves the metadata at the well-known path for the base URL of the Citizen Data Control Register:

```
GET /.well-known/oauth-protected-resource/[path of the base URL] HTTP/1.1
Host: [host of the Citizen Data Control Register]
```

The metadata contains `resource`, the base URL, and `authorization_servers`. The client checks that `resource` equals the base URL, and requests a token at an authorization server from `authorization_servers`. In `authorization_details` of the assertion, `locations_organization_id` contains the [service provider identifier](./authentication.html#service-provider-identifier) of the organization that operates the Citizen Data Control Register, and `locations` the base URL. The Citizen Data Control Register is not a care provider and has no mandate: its metadata contains no `attestations`, and [Verification of the source](./authentication.html#verification-of-the-source) does not apply. The base URL of the Citizen Data Control Register is not yet defined (see [Open issues](#open-issues)).

The Consent Query Client authenticates as specified in [GF Authentication](./authentication.html): over mTLS, with an access token that the client requests with the JWT bearer grant, with the mandate of the custodian (`sub`) and the `purpose_of_use` for which the custodian makes data available. The Citizen Data Control Register accepts these purposes, each with the matching [mandate code](./authentication.html#mandate-codes), and SHALL reject a search for another type of Consent than the `purpose_of_use` allows, with `403`:

| `purpose_of_use` | Mandate code | Consent that the client may retrieve |
|---|---|---|
| `TREAT` | `TREAT-custodian` | Consent for primary use |
| `HRESCH` | `HRESCH-custodian` | Consent for secondary use |
| `HQUALIMP` | `HQUALIMP-custodian` | Consent for secondary use |

#### Privacy considerations

- **Pseudonym only:** the Citizen Data Control Register stores the register pseudonym, never the BSN, and never returns it. The pseudonym is recipient-scoped, so custodians cannot link their patients through it.
- **Disclosure to the Citizen Data Control Register:** each search shows the Citizen Data Control Register which custodian asks about which register pseudonym, and for which purpose. The Citizen Data Control Register can derive from this at which custodians a citizen is known (see also [GF Identification for secondary use](./identification-su.html#privacy--en-beveiligingsoverwegingen)).
- **Disclosure to custodians:** a custodian sees the other care providers that are an exception, which it needs to apply the choice. Such a list can be sensitive, for example when it contains a mental health care provider. The custodian does not reveal the restriction to the data user, and protects the stored Consent like the other data of the patient.

### Example use cases

#### Use case: A citizen excludes a care provider

A citizen does not want the care providers of Zorgcentrum De Horizon to access her health data at other institutions. She opens the citizen interface in her MGO app.

```mermaid
sequenceDiagram
    actor citizen as Citizen
    participant cmc as Consent Management Client<br/>(MGO app)
    participant vad as Vertrouwde Authenticatie<br/>Dienst (VAD)
    participant prs as Pseudonym Registration<br/>Service (PRS)
    participant zr as Citizen Data Control<br/>Register

    citizen->>vad: Log in with DigiD
    vad->>prs: DigiD assertion<br/>(BSN encrypted for the PRS)
    prs->>prs: Decrypt the BSN<br/>HKDF, blind, OPRF (GF-PSD-1)
    prs-->>vad: PRS objects for the register
    vad-->>cmc: PRS objects (no BSN)
    cmc->>zr: GF-CDC-1: POST /Consent/_search<br/>patient:identifier
    zr->>zr: Decrypt and de-blind
    zr-->>cmc: No Consent for primary use
    cmc-->>citizen: Show the defaults ('Ja')
    citizen->>cmc: Keep 'Ja', exclude Zorgcentrum De Horizon
    cmc->>zr: GF-CDC-2: POST /Consent (If-None-Exist)<br/>permit TREAT,<br/>deny for URA 33333333
    zr->>zr: Decrypt, de-blind, validate,<br/>store under the register pseudonym
    zr-->>cmc: 201 Created
    cmc-->>citizen: Choices saved
```

The result is like the example [Consent for primary use: 'Yes', except two care providers](./Consent-nl-gf-consent-primary-use-permit-exceptions-example.html).

#### Use case: A data holder checks the opt-out before a release

Before a data holder releases data to the Secure Processing Environment under a data permit, it checks per participant whether he or she objects to research ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)). It searches the Consent for secondary use with `purpose` `HRESCH`, and does not release the data of participants with a `deny` for `research`.

### Roadmap for GF Citizen Data Control

#### Open issues
- Authentication of the Consent Management Client to the Citizen Data Control Register, for a central citizen interface and for MGO and PGO apps, and of the VAD to the PRS.
- How the PRS provides a new PRS object for each transaction in a citizen's session, after one DigiD login. As in [SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid), DigiD has to be able to encrypt the BSN for the PRS.
- The base URL of the Citizen Data Control Register, from which a client finds its [Protected Resource Metadata](#authentication-and-authorization).
- The transition from existing consent registrations, such as in Mitz. These are not converted (assumption 5 in [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html#aannames)); whether they coexist with GF Citizen Data Control during the transition is open.
- The full opt-out for primary use (EHDS, art. 10), which the Netherlands provides for, and how far it reaches.
- Raw genetic data: whether the Netherlands requires a 'Ja' for it (EHDS, art. 51(4)), and which data count as raw genetic data, also outside FHIR.
- Performance: a search for each decision, including a PRS exchange, adds latency to many transactions.
- Identification of care providers in other EU Member States, and the identifier systems to use.
