Generic Function Pseudonymisation defines how a national Pseudonym Registration Service (PRS) is used to convert an identifier (e.g. a Burgerservicenummer, BSN) into a recipient-specific, single-use pseudonym. The goal is to allow generic functions such as [GF Localization](./localization.html) to exchange patient-bound information without ever revealing the underlying BSN to the receiving party (e.g. the Nationale Verwijs Index, NVI).
{: .ig-lead}

> **Note:** This page is based on version 0.9.0 of the Functional and Technical Design Documents of the Generic Function Localization (Generieke Functie Lokalisatie). The current and previous versions of this document are available at [www.generiekefuncties.nl/lokalisatie](https://www.generiekefuncties.nl/lokalisatie).

The PRS combines two cryptographic building blocks:

- an **HKDF** key derivation (RFC 5869) that produces a deterministic but recipient-scoped pseudonym from an `Identifier`;
- an **Oblivious Pseudorandom Function (OPRF)** that lets the client blind its input so the PRS can evaluate it without learning the value.

The PRS returns the evaluation result encrypted as a JWE for the intended recipient. The client never sees the cleartext pseudonym; the recipient never sees the BSN.

### Solution overview

The basic process for obtaining and using a pseudonym is:

1. The Pseudonymization Client constructs an `Identifier` for the patient in JSON Canonicalization Scheme - JCS (RFC8785) e.g. `{"landCode":"NL","type":"BSN","value":"999940003"}`.
2. The client derives a recipient-scoped pseudonym from the `Identifier` using HKDF, using a fixed `info` string that binds the result to the intended recipient.
3. The client applies the OPRF blinding step, producing a `blind_factor` (kept locally) and a `blinded_input` (sent to the PRS).
4. The client requests an access token for the PRS as specified in [GF Authentication](./authentication.html), on behalf of the care provider and for the purpose of the downstream transaction, and sends the `blinded_input` with it to the PRS (see [Authentication and Authorization](#authentication-and-authorization)).
5. The PRS evaluates the `blinded_input` and returns the result as a JWE (`evaluated_output`) encrypted with the public key of the intended recipient.
6. The client forwards the JWE (`evaluated_output`) together with the `blind_factor` to the recipient as part of a downstream transaction (for example, a [GF Localization](./localization.html) registration or query).
7. The recipient decrypts the JWE with its own private key and de-blinds it with the `blind_factor` to obtain the final, stable pseudonym for that recipient.

```mermaid
sequenceDiagram
    participant client as Pseudonymization<br/>Client (e.g. EHR)
    participant prs as Pseudonymization<br/>Service (PRS)
    participant recipient as Recipient<br/>(e.g. NVI)

    Note over client,recipient: Client-side preparation
    client->>client: Build Identifier<br/>{ landCode, type, value }
    client->>client: HKDF(SHA-256,<br/>info="{recipient_org}|{recipient_scope}|v1")<br/>→ pseudonym
    client->>client: OPRF.blind(pseudonym)<br/>→ (blind_factor, blinded_input)

    Note over client,recipient: PRS evaluation
    activate prs
    client->>prs: POST /oprf/eval, with access token<br/>{ encryptedPersonalId,<br/>recipientOrganization, recipientScope }
    prs->>prs: Validate access token and input,<br/>evaluate OPRF and encrypt for recipient
    prs-->>client: JWE (evaluated_output)<br/>encrypted to recipient public key
    deactivate prs

    Note over client,recipient: Hand-off to recipient
    client->>client: Compose patient identifier:<br/>base64url(JSON{ evaluated_output,<br/>blind_factor })
    client->>recipient: Request carrying patient identifier
    activate recipient
    recipient->>recipient: Decrypt JWE with own private key
    recipient->>recipient: De-blind with blind_factor → stable pseudonym
    recipient-->>client: Response
    deactivate recipient
```

For more background on how the result is consumed, see [GF Localization](./localization.html).

### National choices

This guide makes the following national choices for pseudonymisation:

1. **Single national PRS.** All generic functions that need to exchange patient-bound information rely on the same national Pseudonym Registration Service. Recipients (such as the NVI) do not operate their own pseudonymisation infrastructure.
2. **OPRF + HKDF.** Pseudonyms are derived using HKDF with SHA-256 ([RFC 5869](https://www.rfc-editor.org/rfc/rfc5869)) and blinded using an OPRF protocol. The PRS only ever sees blinded values.
3. **Recipient-scoped pseudonyms.** A pseudonym is bound to one specific recipient and scope at derivation time (encoded in the HKDF `info` string). The same identifier therefore yields different pseudonyms for different recipients, preventing cross-service correlation. The scope identifies the recipient service only.
4. **JWE container, single use.** The PRS response is a JWE, opaque to the client, intended for one-time use in a single downstream transaction. Clients SHALL NOT cache or persist the JWE beyond the transaction it was obtained for.
5. **No identifier persistence at PRS.** The PRS does not store identifiers, pseudonyms or links between them.

### Actors

| Actor | Role | Transactions |
|---|---|---|
| [Pseudonymization Client](#pseudonymization-client) | Derives and blinds the pseudonym, and forwards the result to the recipient | Client for [GF-PSD-1](#gf-psd-1-evaluate-blinded-input) |
| [Pseudonym Registration Service (PRS)](#pseudonym-registration-service-prs) | Evaluates the blinded input and encrypts the result for the recipient | Server for [GF-PSD-1](#gf-psd-1-evaluate-blinded-input) |
| [Recipient](#recipient) | Decrypts and de-blinds the result to obtain its pseudonym | Specified by the generic function that uses the pseudonym |

#### Pseudonymization Client

A Pseudonymization Client is typically embedded in or alongside an EHR, PACS, or another generic-function client (e.g. a [Localization Registration Client](./localization.html#localization-registration-client) or [Localization Search Client](./localization.html#localization-search-client)). The client:

- SHALL construct the `Identifier` from authoritative source data (e.g. the patient's BSN held in the EHR);
- SHALL derive the pseudonym using HKDF with the agreed `info` string for the intended recipient and scope;
- SHALL perform the OPRF blinding locally, with a new random `blind_factor` for each request (see [OPRF blinding](#oprf-blinding)), and keep the `blind_factor` confidential;
- SHALL authenticate to the PRS as specified in [Authentication and Authorization](#authentication-and-authorization);
- SHALL submit only the `blinded_input` (and the recipient identifiers) to the PRS;
- SHALL forward the resulting JWE together with the `blind_factor` to the recipient as part of a single downstream transaction;
- SHALL NOT log or persist the derived pseudonym, or the `blind_factor` beyond the lifetime of the transaction.

#### Pseudonym Registration Service (PRS)

The PRS is the central national service that evaluates blinded inputs. It uses a key bound to the recipient, and encrypts the result as a JWE with the recipient's public key. The PRS never sees the `Identifier` or the pseudonym, and does not store its input, its output, or any link between them (see [National choices](#national-choices)). Its interface is [GF-PSD-1](#gf-psd-1-evaluate-blinded-input). It is a resource server as in [GF Authentication](./authentication.html).

#### Recipient

The Recipient is the organization for which the pseudonym is intended. It is identified as a service provider in [GF Authentication](./authentication.html#service-provider-identifier), and the recipient scope identifies its service. For example, the Ministry of VWS is the recipient organization for the [NVI](./localization.html#nvi). It publishes a public key at the PRS, decrypts the JWE with the corresponding private key, and de-blinds the result with the `blind_factor` to obtain its stable pseudonym. The generic function that uses the pseudonym specifies the recipient's requirements, for example [GF Localization](./localization.html#gf-loc-1-register-patient).

### Transactions

| ID | Transaction | Client | Server |
|---|---|---|---|
| GF-PSD-1 | [Evaluate blinded input](#gf-psd-1-evaluate-blinded-input) | Pseudonymization Client | PRS |

#### GF-PSD-1: Evaluate blinded input

The client sends the `blinded_input` together with identifiers for the intended recipient to the PRS.

**Request.**

```
POST [prs-base-url]/oprf/eval HTTP/1.1
Authorization: [access token]
Content-Type: application/json

{
  "encryptedPersonalId": "<base64url-encoded blinded_input>",
  "recipientOrganization": "<service provider identifier of the Ministry of VWS>",
  "recipientScope": "nationale-verwijsindex"
}
```

- `encryptedPersonalId`: the `blinded_input`, base64url-encoded. Despite its name, this value is blinded, not encrypted;
- `recipientOrganization`: the identifier of the recipient organization, in the notation of the [service provider identifier](./authentication.html#service-provider-identifier) of GF Authentication: `NTRNL-` followed by its KvK number, also if its OIN contains the KvK number, or else its OIN of 20 digits. Each organization therefore has one value. For the NVI, this is the Ministry of VWS;
- `recipientScope`: the recipient service for which the recipient registered its public key.

**Response.** `200 OK` with the OPRF evaluation as a JWE encrypted to the recipient's public key:

```
HTTP/1.1 200 OK
Content-Type: application/json

{
  "jwe": "<JWE compact serialization>"
}
```

The pair of this JWE and the `blind_factor` together forms the patient identifier that is passed to the recipient. See [GF Localization — Register Patient](./localization.html#gf-loc-1-register-patient) for how this identifier is represented in `Patient.identifier`, where the JWE is called `evaluated_output`.

**Errors.** The PRS returns a JSON body with a `detail` field that describes the error.

| Status | Cause | Client action |
|---|---|---|
| `400 Bad Request` | The PRS cannot evaluate the blinded input, or `recipientOrganization` is not a service provider identifier. | Correct the request. Do not retry unchanged. |
| `401 Unauthorized` | The access token is missing, expired, or invalid. | Obtain a new token and retry. |
| `403 Forbidden` | The access token lacks the scope `prs:oprf-pseudonym`, the recipient does not accept its `purpose_of_use` or mandate codes, or the care provider may not request OPRF pseudonyms (see [Authentication and Authorization](#authentication-and-authorization)). | Do not retry. |
| `404 Not Found` | The recipient is unknown, or has no public key for `recipientScope`. | Check the recipient identifiers. Do not retry unchanged. |
| `409 Conflict` | The PRS has no active key for the recipient. | Retry later. |
| `422 Unprocessable Entity` | The request body is invalid, for example a missing field or a value that is not base64url. | Correct the request. |
| `503 Service Unavailable` | The PRS cannot reach its key store. | Retry later. |

### Data model

#### Identifier

The Identifier is a small JSON object that uniquely identifies the natural person being pseudonymized. For example, a Dutch citizen identified by its BSN:

```json
{"landCode":"NL","type":"BSN","value":"999940003"}
```

The Identifier is never sent to the PRS; it is the input to the local HKDF step. This Identifier SHALL be in  JSON Canonicalization Scheme - JCS (RFC 8785).

#### HKDF derivation

The pseudonym handed to OPRF is derived as:

- algorithm: HMAC-SHA-256
- length: 32 bytes
- salt: none
- info: `"{recipient_organization}|{recipient_scope}|v1"`, with the values of `recipientOrganization` and `recipientScope` in [GF-PSD-1](#gf-psd-1-evaluate-blinded-input)
- input keying material: the UTF-8 JSON serialisation of the Identifier.


#### OPRF blinding

The client SHALL blind the 32-byte HKDF output with the `Blind` function of [RFC 9497](https://www.rfc-editor.org/rfc/rfc9497), OPRF mode (`modeOPRF`), with ciphersuite `ristretto255-SHA512`. This yields two values:

- `blind_factor` — a secret kept by the client and later used by the recipient to de-blind the PRS response;
- `blinded_input` — the value sent to the PRS for evaluation.

Both values are exchanged base64url-encoded.

For each PRS request, the client SHALL generate a new `blind_factor` with a cryptographically secure random number generator, as the `Blind` function of RFC 9497 does. The client SHALL NOT reuse a `blind_factor` for another request. The HKDF output for a patient is always the same. With a reused `blind_factor`, the `blinded_input` would be the same too, and the PRS could link all requests about that patient.

Some reference code calls the `blind_factor` `oprf_key`. It is not the OPRF key of RFC 9497, which is the PRS's secret key.

#### JWE container

The PRS response is a JWE compact serialization encrypted to the recipient's public key. The JWE is opaque to the client and is intended for one-time use in a single downstream transaction.

During a key rotation, the JWE carries the evaluation under the latest key and, in an `extraVersions` claim, the evaluations under older keys that are still active. The recipient can therefore still match pseudonyms it stored under an older key.

### Security

| Transaction | OAuth client | Access token identifies | Never sent |
|---|---|---|---|
| [GF-PSD-1](#gf-psd-1-evaluate-blinded-input) | Pseudonymization Client, as part of a client of the recipient, such as a [Localization Registration Client](./localization.html#localization-registration-client), [Localization Search Client](./localization.html#localization-search-client) or [Consent Query Client](./citizen-data-control.html#consent-query-client) | The care provider (`sub`), the service provider (`client_id`), the `purpose_of_use` of the downstream transaction, and the scope `prs:oprf-pseudonym` | The Identifier, the HKDF output and the `blind_factor`, to the PRS; the pseudonym, to the client |

#### Authentication and Authorization

The Pseudonymization Client authenticates to the PRS as specified in [GF Authentication](./authentication.html): over mTLS, with an access token that the client requests with the JWT bearer grant ([GF-AUTN-4](./authentication.html#gf-autn-4-request-access-token)). A PRS request is a step of a transaction at the recipient. The client therefore requests the token on behalf of the same care provider and for the same purpose: the assertion contains the mandate of the care provider on whose behalf the client acts (`sub`), and the `purpose_of_use` of the transaction at the recipient. In `authorization_details` of the assertion, `locations_organization_id` contains the [service provider identifier](./authentication.html#service-provider-identifier) of the organization that operates the PRS, and `locations` the base URL of the PRS. The PRS and the recipient are different resource servers, so the client requests a separate access token for each.

The PRS SHALL publish its authorization servers in its Protected Resource Metadata ([RFC 9728](https://www.rfc-editor.org/rfc/rfc9728)), as a resource server does in [GF-AUTN-3](./authentication.html#gf-autn-3-get-protected-resource-metadata). A client retrieves the metadata at the well-known path for the base URL of the PRS:

```
GET /.well-known/oauth-protected-resource/[path of the base URL] HTTP/1.1
Host: [host of the PRS]
```

The metadata contains `resource`, the base URL, and `authorization_servers`. The client checks that `resource` equals the base URL, and requests a token at an authorization server from `authorization_servers`. The PRS is not a care provider and has no mandate: its metadata contains no `attestations`, and [Verification of the source](./authentication.html#verification-of-the-source) does not apply.

The token request contains the `scope` `prs:oprf-pseudonym` (see [Extension points](./authentication.html#extension-points)), which the authorization server records with the access token:

```
POST /token HTTP/1.1
Host: [host of the authorization server of the PRS]
Content-Type: application/x-www-form-urlencoded

grant_type=urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Ajwt-bearer
&client_id=https%3A%2F%2Fzorgsoftware-midden.example%2Foauth%2Fclient
&scope=prs%3Aoprf-pseudonym
&assertion=<assertion signed by Zorgsoftware Midden>
```

```mermaid
sequenceDiagram
    participant client as Pseudonymization<br/>Client (e.g. EHR)
    participant authz as Authorization Server<br/>of the PRS
    participant prs as Pseudonym Registration<br/>Service (PRS)

    client->>prs: GF-AUTN-3: GET /.well-known/<br/>oauth-protected-resource/[path]
    prs-->>client: resource, authorization_servers
    client->>authz: GF-AUTN-4: POST /token over mTLS<br/>JWT bearer grant, scope prs:oprf-pseudonym<br/>assertion with mandate, sub and purpose_of_use
    authz->>authz: Validate assertion and mandate,<br/>mandate code for purpose_of_use?
    authz-->>client: Access token, bound to the client certificate
    client->>prs: GF-PSD-1: POST /oprf/eval over mTLS<br/>with access token
    prs->>prs: Token valid and bound to the certificate?<br/>prs:oprf-pseudonym in scope?<br/>Purpose and mandate code accepted for the recipient?
    prs-->>client: JWE for the recipient
```

The PRS accepts the `purpose_of_use` and the [mandate codes](./authentication.html#mandate-codes) that the recipient accepts for the transaction for which the client obtains the pseudonym:

| Recipient (`recipientScope`) | Transaction at the recipient | The client acts for | `purpose_of_use` | Mandate code |
|---|---|---|---|---|
| NVI (`nationale-verwijsindex`) | [GF-LOC-1](./localization.html#gf-loc-1-register-patient) | The custodian | `TREAT`, `PATRQT`, `HRESCH` or `HQUALIMP` | `TREAT-custodian`, `PATRQT-custodian`, `HRESCH-custodian` or `HQUALIMP-custodian` |
| NVI (`nationale-verwijsindex`) | [GF-LOC-4](./localization.html#gf-loc-4-search-localization) | The data user | `TREAT`, `ETREAT`, `PATRQT`, `HRESCH` or `HQUALIMP` | `TREAT-user`, `ETREAT-user`, `PATRQT-user`, `HRESCH-user` or `HQUALIMP-user` |
| Citizen Data Control Register (`zeggenschapsregister`) | [GF-CDC-3](./citizen-data-control.html#gf-cdc-3-search-consent) | The custodian | `TREAT`, `HRESCH` or `HQUALIMP` | `TREAT-custodian`, `HRESCH-custodian` or `HQUALIMP-custodian` |

The mandate code SHALL be for the same purpose as `purpose_of_use`, as at the recipient ([Validation by the authorization server](./authentication.html#validation-by-the-authorization-server)).

In addition to [Validation by the resource server](./authentication.html#validation-by-the-resource-server), the PRS SHALL:
- reject a request whose access token does not contain the scope `prs:oprf-pseudonym`, with `403`;
- reject a request for a recipient (`recipientOrganization` and `recipientScope`) that does not accept the `purpose_of_use` and the mandate codes recorded for the access token, with `403`;
- check that the care provider in `sub` may request OPRF pseudonyms, and that the recipient may receive them.

A client that acts for a citizen does not derive the pseudonym itself. The [Consent Management Client](./citizen-data-control.html#consent-management-client), for example, never receives the BSN: the citizen logs in with DigiD through the trusted authentication service (VAD, *Vertrouwde Authenticatie Dienst*), and the PRS derives the register pseudonym from the BSN that DigiD encrypted for it ([SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid)). How the VAD authenticates to the PRS is an [open issue](#open-issues).

### Reference implementation

The following snippet (adapted from the reference implementation `OPRF.py`) shows the client-side HKDF and OPRF steps:

```python
import base64
import rfc8785
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.kdf.hkdf import HKDF
import pyoprf

def create_blinded_input(personal_identifier, recipient_organization, recipient_scope):
    info = f"{recipient_organization}|{recipient_scope}|v1".encode("utf-8")
    pid = rfc8785.dumps(personal_identifier)

    pseudonym = HKDF(
        algorithm=hashes.SHA256(), length=32, salt=None, info=info
    ).derive(pid)

    blind_factor, blinded_input = pyoprf.blind(pseudonym)

    return (
        base64.urlsafe_b64encode(blind_factor).decode(),
        base64.urlsafe_b64encode(blinded_input).decode(),
    )
```

A full reference flow including the call to the PRS is available in the [`gfmodules-nationale-verwijsindex-registratie-service` repository](https://github.com/minvws/gfmodules-nationale-verwijsindex-registratie-service/blob/main/test_flow/OPRF.py).

### Example use cases

#### Use case: preparing a Localization registration

A care provider's Localization Registration Client needs to register the existence of patient data at the NVI (see the [Radiologist registration use case](./localization.html#use-case-registering-a-patient)). Before submitting the `Patient` resource it:

1. builds the `Identifier` from the patient's BSN;
2. derives the HKDF pseudonym using `recipient_organization = "<service provider identifier of the Ministry of VWS>"` and `recipient_scope = "nationale-verwijsindex"`;
3. blinds it with the OPRF and obtains `(blind_factor, blinded_input)`;
4. requests an access token for the PRS with `purpose_of_use` `TREAT` and its mandate with `TREAT-custodian` ([Authentication and Authorization](#authentication-and-authorization)), and calls `POST /oprf/eval` on the PRS to obtain the JWE ([GF-PSD-1](#gf-psd-1-evaluate-blinded-input));
5. encodes `(evaluated_output, blind_factor)` as the NVI patient identifier and places it in `Patient.identifier`;
6. POSTs the `Patient` resource to the NVI.

#### Use case: preparing a Localization query

A consulting practitioner's Localization Search Client wants to discover which organisations hold data for a patient. The pseudonym is computed in exactly the same way as for registration, with an access token for the purpose of the search and a `-user` mandate code, for example `TREAT` and `TREAT-user`. The resulting NVI patient identifier is used with the `identifier` search parameter on `POST [base]/Patient/_search`, together with a search context (see [Localization](./localization.html#gf-loc-4-search-localization)). Because pseudonyms are deterministic for a given recipient and scope, the value will match the pseudonyms used by the registering parties.

#### Use case: secondary use with a custodian-specific pseudo-BSN

A cohort study is a custodian that may not process the BSN. For each participant it holds a custodian-specific pseudo-BSN, the pseudo-BSN (custodian), which it obtained through DigiD ([SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid)) or with personal characteristics ([SG-ID-2](./identification-su.html#sg-id-2-pseudo-bsn-via-bd-met-persoonskenmerken)). A custodian that processes the BSN needs no pseudo-BSN: it uses the BSN itself ([SG-ID-3](./identification-su.html#sg-id-3-bronhouder-met-bsn)). Without the BSN, the custodian cannot perform the client steps of [GF-PSD-1](#gf-psd-1-evaluate-blinded-input) itself. It therefore asks the PRS to exchange its pseudo-BSN for the pseudonym of the recipient. The PRS turns the pseudo-BSN back into the BSN internally; the custodian never sees the BSN. [GF Identification for secondary use](./identification-su.html) describes these patterns (in Dutch).

| Recipient | Pattern | The PRS returns to the custodian | Pseudonym of the recipient |
|---|---|---|---|
| NVI (`nationale-verwijsindex`) | [SG-ID-5](./identification-su.html#sg-id-5-lokalisatie): register at or search the NVI | The JWE and the `blind_factor`, as the client obtains them in GF-PSD-1 | The NVI pseudonym: one-way, and the same as in primary use |
| Citizen Data Control Register (`zeggenschapsregister`) | [SG-ID-4](./identification-su.html#sg-id-4-zeggenschapscheck): consent check | The JWE and the `blind_factor`, as the client obtains them in GF-PSD-1 | The register pseudonym: one-way, and the same as in primary use |
| HDAB, with the data permit as `recipientScope` | [SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn): data release | The pseudo-BSN (SPE), encrypted for the HDAB | The pseudo-BSN (SPE): reversible by the PRS only, and the same for all custodians that deliver under the same data permit |

For the NVI and the Citizen Data Control Register, the PRS performs the client steps of GF-PSD-1 itself on the BSN: it builds the `Identifier`, derives the HKDF pseudonym for the recipient, blinds it with a new `blind_factor`, and evaluates the OPRF. It returns the JWE and the `blind_factor` without keeping them. The custodian uses them as any other client does, so the NVI and the Citizen Data Control Register see no difference.

For a data release, the custodian sends the request of the HDAB with its pseudo-BSN (EHDS, art. 68(7)). The PRS checks that the custodian may deliver under this data permit, and returns the pseudo-BSN (SPE). With it, the data user links the data of all custodians within the data permit in the SPE, but not across data permits.

The cohort study registers its participants at the NVI, so that it can be found for research. When the HDAB requests data under a data permit, the cohort study checks the consent of each participant before it releases data:

```mermaid
sequenceDiagram
    participant custodian as Custodian<br/>(pseudo-BSN only)
    participant prs as Pseudonym Registration<br/>Service (PRS)
    participant nvi as NVI
    participant zr as Citizen Data Control<br/>Register
    participant hdab as HDAB
    participant spe as SPE

    Note over custodian,nvi: SG-ID-5: registration at the NVI
    custodian->>prs: NVI pseudonym<br/>for pseudo-BSN (custodian)
    prs->>prs: Pseudo-BSN → BSN<br/>HKDF, blind, OPRF (GF-PSD-1)
    prs-->>custodian: JWE (NVI) and blind_factor
    custodian->>nvi: GF-LOC-1: register<br/>(JWE and blind_factor)

    hdab->>custodian: Request for data (data permit)
    Note over custodian,zr: SG-ID-4: consent check
    custodian->>prs: Register pseudonym<br/>for pseudo-BSN (custodian)
    prs->>prs: Pseudo-BSN → BSN<br/>HKDF, blind, OPRF (GF-PSD-1)
    prs-->>custodian: JWE (register) and blind_factor
    custodian->>zr: GF-CDC-3: search with purpose HRESCH<br/>(JWE and blind_factor)
    zr-->>custodian: Consent for secondary use
    opt No objection to research
        Note over custodian,spe: SG-ID-7: data release
        custodian->>prs: Pseudo-BSN (SPE) for pseudo-BSN (custodian)<br/>with the request of the HDAB
        prs->>prs: Check the request<br/>pseudo-BSN (custodian) → BSN → pseudo-BSN (SPE)
        prs-->>custodian: Pseudo-BSN (SPE), encrypted for the HDAB
        custodian->>spe: Data with pseudo-BSN (SPE)
    end
```

The custodian applies the Consent for secondary use as in [GF Citizen Data Control](./citizen-data-control.html#secondary-use). With a `deny` for `research`, it releases no data of the participant. With a `deny` for a kind of data, such as body material, it releases no data of that kind. Without a Consent, it releases no raw genetic data.

A custodian that is a care provider requests each exchange for the purpose `HRESCH`, with the mandate code `HRESCH-custodian` ([Authentication and Authorization](#authentication-and-authorization)). A custodian that processes the BSN can also use GF-PSD-1 itself, with the BSN, for the NVI and the Citizen Data Control Register.

The exchange of a pseudo-BSN is not yet specified in this guide (see [Open issues](#open-issues)). The reference implementation offers the exchange for a pseudo-BSN (SPE), but not the exchange for the NVI pseudonym and the register pseudonym, and does not yet check the request of the HDAB ([Appendix of GF Identification for secondary use](./identification-su.html#bijlage-omkeerbare-pseudoniemen-in-de-prs)).

### Roadmap for GF Pseudonymisation

#### Open issues
- The base URL of the PRS, from which a client finds its [Protected Resource Metadata](#authentication-and-authorization).
- Authentication of the VAD to the PRS, which derives the register pseudonym for the Consent Management Client of [GF Citizen Data Control](./citizen-data-control.html#open-issues) from a DigiD assertion.
- Identification of organizations: the [reference implementation](https://github.com/minvws/gfmodules-pseudoniemendienst/blob/main/docs/trust-model.md) identifies the caller, the client and the recipient as `oin:` followed by the OIN, and requires each calling organization to be registered at the PRS. This guide uses the identifiers of [GF Authentication](./authentication.html): the URA of the care provider (`sub`), and the [service provider identifier](./authentication.html#service-provider-identifier) of the client (`act.sub`) and of the recipient (`recipientOrganization`). The reference implementation has to be adapted.
- The exchange of a pseudo-BSN for the NVI pseudonym, the register pseudonym and the pseudo-BSN (SPE) ([use case](#use-case-secondary-use-with-a-custodian-specific-pseudo-bsn)): its interface and scope, and the form of the request of the HDAB that the PRS checks.
- Authentication of a custodian that is not a care provider, such as a cohort study: it has no URA, and therefore no mandate as in [GF Authentication](./authentication.html).
