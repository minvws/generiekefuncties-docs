Instance: nl-gf-consent-register
InstanceOf: CapabilityStatement
Usage: #definition
* version = "20261207"
* title = "Consent Register (Zeggenschapsregister)"
* status = #active
* date = "2026-12-07"
* description = """Dutch requirements for the Consent Register (zeggenschapsregister) of GF Consent, which stores the choices of citizens as Consent resources under a pseudo-BSN. The Consent Register corresponds to the Consent Registry of [IHE Privacy Consent on FHIR](https://profiles.ihe.net/ITI/PCF/), with the deviations from Access Consent [ITI-108] described in [Alignment with IHE Privacy Consent on FHIR](consent.html#alignment-with-ihe-privacy-consent-on-fhir). See [GF Consent](consent.html)."""
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #application/fhir+json
* rest
  * mode = #server
  * security
    * service = http://terminology.hl7.org/CodeSystem/restful-security-service#OAuth "OAuth"
    * description = """The Consent Register SHALL publish its authorization servers in its Protected Resource Metadata (RFC 9728), as in [GF-AUTN-3](authentication.html#gf-autn-3-get-protected-resource-metadata), without `attestations`. A Consent Management Client acts for a citizen who authenticated with DigiD; how it authenticates to the Consent Register is an open issue. A Consent Query Client SHALL authenticate as specified in [GF Authentication](authentication.html), with the `purpose_of_use` for which the custodian makes data available, and the matching mandate code: `TREAT` with `TREAT-custodian` for the Consent for primary use, and `HRESCH` with `HRESCH-custodian` or `HQUALIMP` with `HQUALIMP-custodian` for the Consent for secondary use. Emergency treatment (`ETREAT`) is out of scope of GF Consent. See [Security](consent.html#security)."""
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Consent
    * supportedProfile[+] = Canonical(NlGfConsentPrimaryUse)
    * supportedProfile[+] = Canonical(NlGfConsentSecondaryUse)
    * documentation = """One Consent for primary use and at most one Consent for secondary use per citizen. The Consent Register identifies the citizen by the de-blinded pseudonym in `patient.identifier`, and never returns that pseudonym: search results are marked `SUBSETTED` and contain no `patient.identifier`. In a search by a Consent Query Client, the Consent Register leaves the care provider in `sub` of the access token out of the exception of a Consent for primary use (GF-CNS-3)."""
    * versioning = #versioned-update
    * conditionalCreate = true
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
      * documentation = """GF-CNS-2. SHALL support conditional create with `If-None-Exist: patient:identifier=[PRS object]&purpose=[root purpose]`, so a citizen has at most one Consent of each type."""
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
      * documentation = """GF-CNS-2. SHALL require `If-Match`, and SHALL reject an update whose `patient.identifier` does not resolve to the pseudonym of the stored Consent."""
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
      * documentation = """GF-CNS-1 and GF-CNS-3. SHALL support search using `POST [base]/Consent/_search` (`application/x-www-form-urlencoded`), so the PRS object is not exposed in URLs or access logs. A search SHALL include `patient:identifier`."""
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "patient"
      * definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
      * type = #reference
      * documentation = "SHALL support the `:identifier` modifier with the Consent Register identifier system. The value is the base64url-encoded PRS object; the Consent Register de-blinds it to find the citizen."
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "purpose"
      * definition = "http://hl7.org/fhir/SearchParameter/Consent-purpose"
      * type = #token
      * documentation = "The purpose of the root provision: `TREAT` for the consent for primary use, `HRESCH` or `HQUALIMP` for the consent for secondary use."
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "status"
      * definition = "http://hl7.org/fhir/SearchParameter/Consent-status"
      * type = #token
      * documentation = "A Consent Query Client searches for `active` Consents."
