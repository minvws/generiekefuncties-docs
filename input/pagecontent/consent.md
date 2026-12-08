GF Consent (Generieke Functie Zeggenschap) lets citizens record, in one place, their choices about the use of their health data: whether care providers at other institutions may access it for their care, and whether it may be used for quality improvement and research. The choices are stored centrally in the Consent Register (zeggenschapsregister), which knows a citizen only by a pseudo-BSN. Custodians retrieve the choices of a patient before they make data available.
{: .ig-lead}

> **Note:** This page is a draft, based on a prototype of the citizen interface (in Dutch, not a real service). Screenshots of it are shown with the examples. The functional requirements, assumptions and design decisions are in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html) (in Dutch). The data model follows the EHDS Advance Directive Consent and IHE Privacy Consent on FHIR where possible (see [Alignment with other specifications](#alignment-with-other-specifications)).

### Scope

This page specifies:
- how a citizen records his or her choices through a citizen interface, and how the Consent Register stores them under a pseudo-BSN;
- how a custodian retrieves and evaluates the choices of a patient;
- the Consent profiles for primary use (treatment) and for secondary use (quality improvement and research).

This page does not specify:
- the design of the citizen interface, and how pseudonyms are derived ([GF Pseudonymization](./pseudonymisation.html));
- access to data within one care provider: a choice concerns access by and disclosure to other parties;
- emergency treatment (`ETREAT`), which is out of scope by policy decision (assumption 3 in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html#aannames));
- representation of a citizen, and support for citizens with fewer digital skills: these are separate functions (assumption 4 in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html#aannames));
- consent for a specific study, or for the collection of new body material.

### Terminology

| Term | Meaning |
|---|---|
| Consent Register | The central service that stores the choices of citizens as Consent resources (*zeggenschapsregister*). |
| Citizen | The natural person whose health data the choices concern. In the Consent resources, the patient. |
| Custodian | A care provider that holds data for a patient and makes it available (*bronhouder*), as in [GF Localization](./localization.html#terminology). |
| Consent Management Client | The software through which a citizen views and records his or her choices: the centrally hosted citizen interface, or a citizen interface in an MGO or PGO app. |
| Consent Query Client | The software of a custodian, such as an EHR, that retrieves the choices of a patient. |
| Register pseudonym | The pseudo-BSN by which the Consent Register knows a citizen. The [PRS](./pseudonymisation.html) derives it from the BSN for the Consent Register only. |
| Primary use | Use of health data for the care of the patient: purpose of use `TREAT`. |
| Secondary use | Use of health data for quality improvement (`HQUALIMP`) and research (`HRESCH`), and of body material for research. |
| Sub-purpose | One question about secondary use, as a code in the [NL GF Secondary Use Purpose CodeSystem](./CodeSystem-nl-gf-secondary-use-purpose-cs.html). Each sub-purpose specializes an HL7 v3 ActReason purpose of use. |
| Exception | A nested `provision` in a Consent, which reverses the root provision for some care providers, a sub-purpose or a kind of data. |

When this page says that a citizen or custodian sends a request, its Consent Management Client or Consent Query Client sends it.

### Solution overview

Citizens record their choices:

1. The citizen opens the citizen interface and logs in with DigiD.
2. The Consent Management Client derives the register pseudonym with the PRS, using the BSN from the authentication, in an OPRF exchange with a random blinding factor. The Consent Register never receives the BSN.
3. The client retrieves the current choices of the citizen from the Consent Register, and shows them. Without stored choices, it shows the defaults.
4. The citizen changes his or her choices, and the client records them: one Consent for primary use and one for secondary use.
5. The Consent Register de-blinds the pseudonym and stores the Consents under it.

Custodians retrieve the choices of a patient:

1. Before a custodian makes data available, for example in an [Authorization Decision](./localization.html#gf-loc-5-authorization-decision) or before a release for secondary use, it derives the register pseudonym of the patient with the PRS.
2. It searches the Consent Register for the Consent for the purpose of the disclosure: `TREAT` for primary use, `HRESCH` for secondary use.
3. It evaluates the Consent, together with its own authorization policy. Without a Consent, the defaults apply.

```mermaid
flowchart LR
    C([Citizen]) -- DigiD --> CMC["Consent Management Client<br/>(citizen interface or MGO/PGO app)"]
    CMC -- GF-PSD-1 --> PRS[Pseudonym Registration Service]
    CMC -- "GF-CNS-1, GF-CNS-2" --> ZR[(Consent Register)]
    CQC["Consent Query Client<br/>(custodian)"] -- GF-PSD-1 --> PRS
    CQC -- GF-CNS-3 --> ZR
```

### Actors

| Actor | Role | Transactions | Requirements |
|---|---|---|---|
| [Consent Register](#consent-register) | Stores the choices of citizens under the register pseudonym, and answers searches (IHE PCF: Consent Registry) | Server for [GF-CNS-1](#gf-cns-1-retrieve-consents) to [GF-CNS-3](#gf-cns-3-search-consent) | [CapabilityStatement](./CapabilityStatement-nl-gf-consent-register.html), [Consent profiles](#data-models) |
| [Consent Management Client](#consent-management-client) | Shows and records the choices of a citizen (IHE PCF: Consent Recorder) | Client for [GF-CNS-1](#gf-cns-1-retrieve-consents) and [GF-CNS-2](#gf-cns-2-record-consent) | [Consent profiles](#data-models), [Mapping from the citizen interface](#mapping-from-the-citizen-interface) |
| [Consent Query Client](#consent-query-client) | Retrieves the choices of a patient for a custodian (IHE PCF: Consent Authorization Server) | Client for [GF-CNS-3](#gf-cns-3-search-consent) | [Evaluating a consent](#evaluating-a-consent) |
| [Pseudonym Registration Service](#pseudonym-registration-service) | Evaluates the OPRF for register pseudonyms | See [GF Pseudonymization](./pseudonymisation.html) | [GF Pseudonymization](./pseudonymisation.html) |

#### Consent Register

The Consent Register SHALL implement these [FHIR capabilities](./CapabilityStatement-nl-gf-consent-register.html), and publish its [Protected Resource Metadata](#authentication-and-authorization). It stores, per citizen, at most one Consent for primary use and at most one Consent for secondary use, under the register pseudonym. It SHALL NOT store the BSN, and SHALL NOT return the register pseudonym.

#### Consent Management Client

The Consent Management Client SHALL support [GF-CNS-1](#gf-cns-1-retrieve-consents) and [GF-CNS-2](#gf-cns-2-record-consent), and record the answers of the citizen as specified in [Mapping from the citizen interface](#mapping-from-the-citizen-interface). It SHALL NOT store the BSN or the register pseudonym beyond the session of the citizen.

#### Consent Query Client

The Consent Query Client acts for a custodian. It SHALL support [GF-CNS-3](#gf-cns-3-search-consent), and the custodian SHALL evaluate the result as specified in [Evaluating a consent](#evaluating-a-consent). The custodian SHALL store the last result per patient, to apply it when the Consent Register cannot be reached (see [Error handling](#error-handling)).

#### Pseudonym Registration Service

The Pseudonym Registration Service (PRS) derives the register pseudonym as for the NVI in [GF Localization](./localization.html#gf-loc-1-register-patient), with the Consent Register as recipient: `recipientOrganization` is the OIN of the organization that operates the Consent Register, and `recipientScope` is `zeggenschapsregister`. A custodian that holds only a pseudo-BSN has the pseudonymisation service perform these steps ([SG-ID-4](./identification-su.html#sg-id-4-zeggenschapscheck)).

### Transactions

| ID | Transaction | Client | Server | IHE PCF |
|---|---|---|---|---|
| GF-CNS-1 | [Retrieve Consents](#gf-cns-1-retrieve-consents) | Consent Management Client | Consent Register | Access Consent [ITI-108]: search |
| GF-CNS-2 | [Record Consent](#gf-cns-2-record-consent) | Consent Management Client | Consent Register | Access Consent [ITI-108]: create and update |
| GF-CNS-3 | [Search Consent](#gf-cns-3-search-consent) | Consent Query Client | Consent Register | Access Consent [ITI-108]: search |

The transactions are based on Access Consent [ITI-108] of [IHE PCF](https://profiles.ihe.net/ITI/PCF/), with the deviations in [Alignment with IHE Privacy Consent on FHIR](#alignment-with-ihe-privacy-consent-on-fhir).

Each request identifies the citizen by a register patient identifier: the base64url-encoded PRS object with the JWE (`evaluated_output`) and the `blind_factor`, as for the NVI in [GF-LOC-1](./localization.html#gf-loc-1-register-patient). The client obtains a new PRS object for each transaction. The Consent Register decrypts and de-blinds it to find the register pseudonym. In the examples below, `{register-patient-identifier}` stands for this value.

#### GF-CNS-1: Retrieve Consents

The Consent Management Client retrieves the current choices of the citizen, to show them.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-consent-register.html) (`search-type` interaction, `patient` search parameter).

**Request.** The client SHALL search using `POST [base]/Consent/_search` with `Content-Type: application/x-www-form-urlencoded`, so the PRS object is not exposed in URLs or access logs:

```
POST [base]/Consent/_search HTTP/1.1
Authorization: [access token]
Content-Type: application/x-www-form-urlencoded

patient:identifier=http://generiekefuncties.nl/zeggenschapsregister/identifier|{register-patient-identifier}
```

**Response.** `200 OK` with a `searchset` Bundle with the Consents of the citizen: none, one or two. Each Consent carries its `meta.versionId`, which the client uses for an update ([GF-CNS-2](#gf-cns-2-record-consent)). The Consents contain no `patient.identifier`, and are marked with the `SUBSETTED` tag. Without a Consent of a type, the client shows the defaults for that type (see [Data models](#data-models)).

#### GF-CNS-2: Record Consent

The Consent Management Client records the choices of the citizen, one Consent per type.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-consent-register.html) (`create` and `update` interactions), [Consent for primary use](./StructureDefinition-nl-gf-consent-primary-use.html), [Consent for secondary use](./StructureDefinition-nl-gf-consent-secondary-use.html).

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

**Processing.** The Consent Register SHALL:
1. decrypt and de-blind the register patient identifier, and replace it in the Consent by the register pseudonym before it stores the Consent;
2. for an update, reject the request if the register pseudonym differs from that of the stored Consent;
3. validate the Consent against its profile.

**Response.**

| Status | Meaning |
|---|---|
| `201 Created` | The Consent Register created the Consent. |
| `200 OK` | The Consent Register updated the Consent, or, on a conditional create, a Consent of that type exists. The client SHALL then retrieve it ([GF-CNS-1](#gf-cns-1-retrieve-consents)) and update it. |
| `412 Precondition Failed` | The version in `If-Match` is not the current version, or more than one Consent matches the condition. The client SHALL retrieve the Consents again. |

For other errors, see [Error handling](#error-handling).

#### GF-CNS-3: Search Consent

The Consent Query Client retrieves the choice of a patient for the purpose for which the custodian makes data available.

**Artifacts.** [CapabilityStatement](./CapabilityStatement-nl-gf-consent-register.html) (`search-type` interaction, `patient`, `purpose` and `status` search parameters).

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

In a Consent for primary use, the Consent Register SHALL leave out of the exception each `actor` that identifies the care provider in `sub` of the access token, and SHALL leave out the exception if no `actor` remains. An exception concerns a care provider as a data user at other custodians, not its own record. A custodian therefore never sees what the citizen chose about itself (EHDS, art. 8; [GF-CNS-ADR-10](./consent-adrs.html#gf-cns-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug)). The Consent for secondary use is returned without omissions.

The custodian SHALL:
- search for each decision;
- store the result for the patient, the Consent or the absence of a Consent, replacing the previously stored result, and use a stored result only as specified in [Error handling](#error-handling);
- evaluate the Consent as specified in [Evaluating a consent](#evaluating-a-consent).

### Data models

GF Consent has two types of Consent. Both are FHIR R4 Consent resources with `scope` `patient-privacy`, `category` LOINC `59284-0`, `policy.uri` `https://eur-lex.europa.eu/eli/reg/2025/327/oj` (the EHDS, the law on which the choices are based), and a `patient` identified by the [Consent Register Identifier](#consent-register-identifier). They differ in their purpose of use, their policy rule and their exceptions:

| | [Consent for primary use](#consent-for-primary-use) | [Consent for secondary use](#consent-for-secondary-use) |
|---|---|---|
| Profile | [NL GF Consent for Primary Use](./StructureDefinition-nl-gf-consent-primary-use.html) | [NL GF Consent for Secondary Use](./StructureDefinition-nl-gf-consent-secondary-use.html) |
| Purpose of use (root provision) | `TREAT` | `HRESCH` and `HQUALIMP` |
| Policy rule | `OPTOUT` ('Ja') or `OPTIN` ('Nee') | Always `OPTOUT` |
| Root provision | `permit` with `OPTOUT`, `deny` with `OPTIN` | `permit` |
| Exceptions | At most one nested provision of the opposite type, with the care providers that are an exception | One nested `deny` per sub-purpose or kind of data to which the citizen objects |
| Without a Consent | Access is allowed | All sub-purposes are allowed, except research with raw genetic data |

The defaults follow the citizen interface, in which 'Ja' is preselected for every question, except the sub-question about raw genetic data. An answer 'Ja' is not recorded as an exception.

#### Consent Register Identifier

The [Consent Register Identifier](./StructureDefinition-nl-gf-consent-register-identifier.html) identifies the citizen in `Consent.patient.identifier`, with system `http://generiekefuncties.nl/zeggenschapsregister/identifier`. In a request, its value is the base64url-encoded PRS object. The Consent Register stores the de-blinded register pseudonym instead, and never returns it. `Consent.patient` contains no reference.

#### Consent for primary use

The [NL GF Consent for Primary Use](./StructureDefinition-nl-gf-consent-primary-use.html) records whether care providers at other institutions may access the citizen's health data for treatment, as in the HL7 example [Withhold consent for disclosure to a specific provider organization](https://hl7.org/fhir/R4/consent-example-notOrg.json.html).

| Element | Card. | Description |
|---|---|---|
| status | 1..1 | `active` for the current choice. A Consent that was recorded by mistake is `entered-in-error`. |
| scope, category, policy.uri | 1..1 | `patient-privacy`; LOINC `59284-0`; `https://eur-lex.europa.eu/eli/reg/2025/327/oj` |
| patient.identifier | 1..1 | The [Consent Register Identifier](#consent-register-identifier). |
| dateTime | 1..1 | When the citizen recorded the choice. |
| policyRule | 1..1 | `OPTOUT` if the citizen answered 'Ja', `OPTIN` if 'Nee' ([NL GF Consent Policy Rule](./ValueSet-nl-gf-consent-policy-rule-vs.html)). |
| provision.type | 1..1 | `permit` with `OPTOUT`, `deny` with `OPTIN` (`nl-gf-consent-pu-1`). |
| provision.purpose | 1..1 | `TREAT` |
| provision.provision | 0..1 | The exception: the care providers for which the opposite applies. Its `type` is the opposite of the root provision (`nl-gf-consent-pu-2`). |
| provision.provision.actor | 1..* | One per care provider, with `role` `IRCP` (information recipient), and in `reference.identifier` its URA (`http://fhir.nl/fhir/NamingSystem/ura`), or for a care provider in another EU Member State its identifier in the national register, such as the IK number in Germany. Each care provider occurs once (`nl-gf-consent-pu-3`). |

With 'Ja', the root provision permits access, and the exception denies it to the care providers that the citizen excludes. With 'Nee', the root provision denies access, and the exception permits it to the care providers that the citizen chooses.

Examples:
- ['Ja', without exceptions](./Consent-nl-gf-consent-primary-use-optout-example.html);
- ['Ja', except two care providers](./Consent-nl-gf-consent-primary-use-optout-exceptions-example.html), one of which is a German hospital;
- ['Nee', except two care providers](./Consent-nl-gf-consent-primary-use-optin-example.html).

The answers of these examples in the citizen interface (in the same order; click to enlarge):

<div>
<a href="consent-ui-primary-use-optout.png"><img src="consent-ui-primary-use-optout.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Ja', without exceptions."/></a>
<a href="consent-ui-primary-use-optout-exceptions.png"><img src="consent-ui-primary-use-optout-exceptions.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Ja', except Zorgcentrum De Horizon and a German hospital."/></a>
<a href="consent-ui-primary-use-optin.png"><img src="consent-ui-primary-use-optin.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee', except Huisartsenpraktijk De Linde and Duinzicht Ziekenhuis."/></a>
</div>

#### Consent for secondary use

The [NL GF Consent for Secondary Use](./StructureDefinition-nl-gf-consent-secondary-use.html) records to which secondary use the citizen objects. Its policy rule is always `OPTOUT`: health data is available for secondary use unless the citizen objects (EHDS, art. 71). Each 'Nee' to a question is a nested `deny` with a sub-purpose. Each 'Nee' to a sub-question about research is a nested `deny` for `HRESCH` with the class of that kind of data.

| Element | Card. | Description |
|---|---|---|
| status, scope, category, policy.uri, patient.identifier, dateTime | | As in the [Consent for primary use](#consent-for-primary-use). |
| policyRule | 1..1 | `OPTOUT` |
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
| Raw genetic data | Nee | `MolecularSequence` | The sequence of the citizen's DNA (EHDS, art. 51(1)(f)). Research with it requires a 'Ja' (assumption 6 in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html#aannames)). Results derived from it, such as a variant in an Observation, fall under `research`. Raw genetic data is often stored outside the EHR, for example as sequence files at a laboratory; the custodian applies the choice to those data too. |

Examples:
- [the defaults](./Consent-nl-gf-consent-secondary-use-default-example.html), with the objection to research with raw genetic data;
- [objection to quality registries, and to research with body material and vaccination data](./Consent-nl-gf-consent-secondary-use-partial-example.html);
- ['Nee' to all questions](./Consent-nl-gf-consent-secondary-use-optout-example.html).

The answers of these examples in the citizen interface (in the same order; click to enlarge):

<div>
<a href="consent-ui-secondary-use-default.png"><img src="consent-ui-secondary-use-default.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: the defaults; 'Nee' only for DNA data."/></a>
<a href="consent-ui-secondary-use-partial.png"><img src="consent-ui-secondary-use-partial.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee' to quality registries, body material and vaccination data."/></a>
<a href="consent-ui-secondary-use-optout.png"><img src="consent-ui-secondary-use-optout.png" width="32%" style="float: none; vertical-align: top" alt="Citizen interface: 'Nee' to all questions."/></a>
</div>

#### Mapping from the citizen interface

The Consent Management Client records the answers in the citizen interface as follows. An answer 'Ja' to a question about secondary use adds nothing.

| Question or field | Answer | Consent |
|---|---|---|
| Mogen zorgverleners uw gezondheidsgegevens bij andere instellingen bekijken als dat nodig is voor uw zorg? | Ja | Primary use: `policyRule` `OPTOUT`, `provision.type` `permit` |
| | Nee | Primary use: `policyRule` `OPTIN`, `provision.type` `deny` |
| Zorginstellingen (with Ja: excluded; with Nee: chosen) | One or more care providers | Primary use: `provision.provision` of the opposite type, with an `actor` per care provider |
| Mogen kwaliteitsregistraties uw gezondheidsgegevens gebruiken om de zorg te verbeteren? | Nee | Secondary use: `deny` for `quality-registry` |
| Mogen onderzoekers uw gezondheidsgegevens gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `research` |
| Mogen onderzoekers ook uw lichaamsmateriaal gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `HRESCH` with the class `Specimen` |
| Mogen onderzoekers ook uw vaccinatiegegevens gebruiken voor onderzoek? | Nee | Secondary use: `deny` for `HRESCH` with the class `Immunization` |
| Mogen onderzoekers ook uw DNA-gegevens gebruiken voor onderzoek? (default 'Nee') | Nee | Secondary use: `deny` for `HRESCH` with the class `MolecularSequence` |
| Wilt u het weten als onderzoek een aandoening vindt die te behandelen is? | Nee, ik wil dit niet weten | Secondary use: `deny` for `incidental-findings` |

Before the answers are recorded, the citizen interface shows them in a check screen. With a restriction for primary use, it warns about the consequences for the citizen's care (EHDS, art. 8); with 'Ja' without exceptions, it shows no warning.

<a href="consent-ui-check-warning.png"><img src="consent-ui-check-warning.png" width="40%" style="float: none" alt="Check screen of the citizen interface with a warning about the consequences of a restriction for care."/></a>

### Evaluating a consent

A custodian evaluates the Consent together with its own authorization policy. A permit in GF Consent never grants access by itself: the custodian still applies the other rules for the exchange, such as those of [GF Authentication](./authentication.html).

#### Primary use

For a request from a care provider (the data user, identified by its URA in `sub` of the access token) for the purpose `TREAT`, the custodian SHALL:
1. search the Consent for primary use ([GF-CNS-3](#gf-cns-3-search-consent));
2. without a Consent: allow;
3. with `OPTOUT`: allow, unless the care provider is an actor in the exception;
4. with `OPTIN`: deny, unless the care provider is an actor in the exception.

In an [Authorization Decision](./localization.html#gf-loc-5-authorization-decision), the outcome determines whether the NVI may return the custodian to the data user. The custodian SHALL NOT reveal to the data user that the patient restricted access (EHDS, art. 8): it answers a deny because of the Consent like any other deny.

#### Secondary use

Before a custodian uses or discloses data or body material for a sub-purpose, for example before a release to the Health Data Access Body ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)) or the re-identification of a patient to inform him or her of a significant finding ([SG-ID-6](./identification-su.html#sg-id-6-re-identificatie-bij-een-nevenbevinding)), it SHALL:
1. search the Consent for secondary use ([GF-CNS-3](#gf-cns-3-search-consent));
2. without a Consent: allow, except research with raw genetic data: deny;
3. with a `deny` for the sub-purpose: deny, unless the law requires or allows the use regardless of the objection, such as for public bodies with a task in public health (EHDS, art. 71(4));
4. for research with body material, vaccination data or raw genetic data: also deny with a `deny` for `HRESCH` with the matching class, under the same condition;
5. otherwise: allow.

An objection to research applies to data permits that are granted after the objection (EHDS, art. 71(3)).

### Error handling

The Consent Register SHOULD return an `OperationOutcome` that describes the error for every `4xx` and `5xx` response.

| Status | Cause | Client action |
|---|---|---|
| `400 Bad Request` | The request is malformed, for example a search without `patient:identifier`. | Correct the request. Do not retry unchanged. |
| `401 Unauthorized` | The access token is missing, expired, or invalid. | Obtain a new token and retry. |
| `403 Forbidden` | The client is not authorized for this request, for example a custodian that searches for a type of Consent that its `purpose_of_use` does not cover, or an update for another citizen. | Do not retry. |
| `412 Precondition Failed` | The version in `If-Match` is not current, or a conditional create matches more than one Consent. | Retrieve the Consents again ([GF-CNS-1](#gf-cns-1-retrieve-consents)). |
| `422 Unprocessable Entity` | The Consent does not conform to its profile, or the Consent Register cannot decrypt or de-blind the register patient identifier. | Correct the Consent or obtain a new PRS object. |
| `5xx` | The Consent Register cannot process the request. | Retry later. |

If the Consent Register or the PRS cannot be reached in time, or returns a `5xx` status, the custodian SHALL apply the result that it stored for the patient at its last search ([GF-CNS-3](#gf-cns-3-search-consent)): the stored Consent, or the defaults if the patient had no Consent. Without a stored result, the custodian SHALL deny the disclosure, and SHALL NOT apply the defaults. In other error cases, the custodian SHALL deny the disclosure ([GF-CNS-ADR-11](./consent-adrs.html#gf-cns-adr-11-wat-als-het-register-niet-bereikbaar-is)).

### Security

| Transaction | OAuth client | Access token identifies | Never sent |
|---|---|---|---|
| PRS evaluation | Consent Management Client or Consent Query Client | See [GF Pseudonymization](./pseudonymisation.html#security) | The BSN or the derived pseudonym, to the PRS |
| [GF-CNS-1](#gf-cns-1-retrieve-consents) and [GF-CNS-2](#gf-cns-2-record-consent) | Consent Management Client | The client; the citizen is identified by the register patient identifier | The BSN, to the Consent Register |
| [GF-CNS-3](#gf-cns-3-search-consent) | Consent Query Client | The custodian (`sub`) and the `purpose_of_use` | The BSN, to the Consent Register; the register pseudonym, to the custodian |

#### Authentication and Authorization

See [GF Pseudonymization](./pseudonymisation.html#security) for PRS authentication requirements.

The citizen authenticates to the Consent Management Client with DigiD, at least at level Substantieel. The Consent Management Client takes the BSN from the authentication only to derive the register pseudonym. How the Consent Management Client authenticates to the Consent Register and the PRS is an [open issue](#open-issues).

The Consent Register SHALL publish its authorization servers in its Protected Resource Metadata ([RFC 9728](https://www.rfc-editor.org/rfc/rfc9728)), as a resource server does in [GF-AUTN-3](./authentication.html#gf-autn-3-get-protected-resource-metadata). A client retrieves the metadata at the well-known path for the base URL of the Consent Register:

```
GET /.well-known/oauth-protected-resource/[path of the base URL] HTTP/1.1
Host: [host of the Consent Register]
```

The metadata contains `resource`, the base URL, and `authorization_servers`. The client checks that `resource` equals the base URL, and requests a token at an authorization server from `authorization_servers`. The Consent Register is not a care provider and has no mandate: its metadata contains no `attestations`, and [Verification of the source](./authentication.html#verification-of-the-source) does not apply. The base URL of the Consent Register is not yet defined (see [Open issues](#open-issues)).

The Consent Query Client authenticates as specified in [GF Authentication](./authentication.html): over mTLS, with an access token that the client requests with the JWT bearer grant, with the mandate of the custodian (`sub`) and the `purpose_of_use` for which the custodian makes data available. The Consent Register accepts these purposes, each with the matching [mandate code](./authentication.html#mandate-codes), and SHALL reject a search for another type of Consent than the `purpose_of_use` allows, with `403`:

| `purpose_of_use` | Mandate code | Consent that the client may retrieve |
|---|---|---|
| `TREAT` | `TREAT-custodian` | Consent for primary use |
| `HRESCH` | `HRESCH-custodian` | Consent for secondary use |
| `HQUALIMP` | `HQUALIMP-custodian` | Consent for secondary use |

#### Privacy considerations

- **Pseudonym only:** the Consent Register stores the register pseudonym, never the BSN, and never returns it. The pseudonym is recipient-scoped, so custodians cannot link their patients through it.
- **Disclosure to the Consent Register:** each search shows the Consent Register which custodian asks about which register pseudonym, and for which purpose. The Consent Register can derive from this at which custodians a citizen is known (see also [GF Identification for secondary use](./identification-su.html#privacy--en-beveiligingsoverwegingen)).
- **Disclosure to custodians:** a custodian sees the other care providers that are an exception, which it needs to apply the choice. Such a list can be sensitive, for example when it contains a mental health care provider. The custodian does not reveal the restriction to the data user, and protects the stored Consent like the other data of the patient.

### Example use cases

#### Use case: A citizen excludes a care provider

A citizen does not want the care providers of Zorgcentrum De Horizon to access her health data at other institutions. She opens the citizen interface in her MGO app.

```mermaid
sequenceDiagram
    actor citizen as Citizen
    participant cmc as Consent Management Client<br/>(MGO app)
    participant prs as Pseudonym Registration Service
    participant zr as Consent Register

    citizen->>cmc: Log in with DigiD
    cmc->>cmc: Derive pseudonym from BSN<br/>and blind it
    cmc->>prs: GF-PSD-1: OPRF exchange
    prs-->>cmc: JWE for the Consent Register
    cmc->>zr: GF-CNS-1: POST /Consent/_search<br/>patient:identifier
    zr->>zr: Decrypt and de-blind
    zr-->>cmc: No Consent for primary use
    cmc-->>citizen: Show the defaults ('Ja')
    citizen->>cmc: Keep 'Ja', exclude Zorgcentrum De Horizon
    cmc->>prs: GF-PSD-1: OPRF exchange
    prs-->>cmc: JWE for the Consent Register
    cmc->>zr: GF-CNS-2: POST /Consent (If-None-Exist)<br/>OPTOUT, permit TREAT,<br/>deny for URA 33333333
    zr->>zr: Decrypt, de-blind, validate,<br/>store under the register pseudonym
    zr-->>cmc: 201 Created
    cmc-->>citizen: Choices saved
```

The result is like the example [Consent for primary use: 'Yes', except two care providers](./Consent-nl-gf-consent-primary-use-optout-exceptions-example.html).

#### Use case: A data holder checks the opt-out before a release

Before a data holder releases data to the Secure Processing Environment under a data permit, it checks per participant whether he or she objects to research ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)). It searches the Consent for secondary use with `purpose` `HRESCH`, and does not release the data of participants with a `deny` for `research`.

### Alignment with other specifications

#### Alignment with the EHDS Advance Directive Consent

The [EHDS Advance Directive Consent](https://build.fhir.org/ig/hl7-eu/eps/en/StructureDefinition-consent-eu-eps.html) (`consent-eu-eps`) of the European Patient Summary, and the advance directive and treatment directive of the Dutch information standard [Proactieve Zorgplanning (PZP)](https://api.iknl.nl/docs/pzp/r4/en/), are FHIR R4 Consent resources. The GF Consent profiles use the same base resource and elements, but cannot derive from them, because these fix `scope` to `adr` or `treatment`, whereas a GF Consent concerns privacy (`patient-privacy`). See the comparison in the next section.

#### Alignment with IHE Privacy Consent on FHIR

[IHE Privacy Consent on FHIR (PCF)](https://profiles.ihe.net/ITI/PCF/) 1.1.0 specifies actors, the transaction Access Consent [ITI-108], and three Consent profiles: Basic, Intermediate and Advanced. GF Consent follows its actors and transaction (see [Actors](#actors) and [Transactions](#transactions)), and aligns its profiles where the design allows. The GF Consent profiles cannot derive from the PCF profiles: these require a `performer`, an `organization` and a source document, and do not allow `provision.class`.

The transactions deviate from ITI-108:
- A search uses `POST [base]/Consent/_search` with `patient:identifier`, because the PRS object must not appear in URLs or access logs. It adds the search parameter `purpose`.
- There is no `read` and no `delete`. A client finds a Consent with a search, and a citizen changes a Consent with an update.
- A create is conditional (`If-None-Exist`), and an update requires `If-Match`, so that a citizen has at most one Consent of each type.
- For a custodian, the Consent Register leaves the custodian out of the exception, and marks the result `SUBSETTED` ([GF-CNS-3](#gf-cns-3-search-consent)).

| Element | EHDS Advance Directive (EPS) | IHE PCF (Advanced) | GF Consent |
|---|---|---|---|
| `scope` | `adr` | `patient-privacy` | `patient-privacy` |
| `category` | Type of living will | LOINC `59284-0` in the examples | LOINC `59284-0` |
| `patient` | Reference to the patient | Required | Required, identifier only: the register pseudonym |
| `performer` | Who agrees to the policy | Required | Not used: only the citizen records choices (assumption 4 in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html#aannames)) |
| `organization` | — | Required: the organization that enforces the policy | Not used: a choice applies to all custodians |
| `source[x]` | The living will document | Required: the signed consent | Not allowed: the citizen records structured choices after authentication with DigiD |
| `policy.uri` | — | Required: usually the version-specific privacy policy | Required: the EHDS |
| `policyRule` | Not constrained | Not used | `OPTOUT` or `OPTIN` |
| `provision.action` | Not constrained | Not allowed | Not allowed |
| `provision.actor.role` | Not constrained | `IRCP` | `IRCP` |
| `provision.class` | Not constrained | Not allowed | In an objection to research: `Specimen`, `Immunization` or `MolecularSequence` |
| `provision.provision` | Not constrained | One level | One level |

### Roadmap for GF Consent

#### Open issues
- Authentication of the Consent Management Client to the Consent Register and the PRS, for a central citizen interface and for MGO and PGO apps. The PRS now expects a client that acts for a care provider.
- The base URL of the Consent Register, from which a client finds its [Protected Resource Metadata](#authentication-and-authorization).
- The transition from existing consent registrations, such as in Mitz. These are not converted (assumption 5 in [GF Zeggenschap: ontwerpbeslissingen](./consent-adrs.html#aannames)); whether they coexist with GF Consent during the transition is open.
- The full opt-out for primary use (EHDS, art. 10), which the Netherlands provides for, and how far it reaches.
- Raw genetic data: whether the Netherlands requires a 'Ja' for it (EHDS, art. 51(4)), and which data count as raw genetic data, also outside FHIR.
- Performance: a search for each decision, including a PRS exchange, adds latency to every Authorization Decision.
- Identification of care providers in other EU Member States, and the identifier systems to use.
