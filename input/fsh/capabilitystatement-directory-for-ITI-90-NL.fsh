Instance: nl-gf-directory-for-ITI-90-NL
InstanceOf: CapabilityStatement
Usage: #definition
* version = "20261207"
* title = "Directory capability [ITI-90-NL] for Update Client actor"
* status = #active
* date = "2026-12-07"
* description = "ITI-90-NL; Dutch profile of the IHE ITI mCSD ITI-90 endpoint. Note that this CapabilityStatement excludes nearly all search parameters. This search interaction SHOULD only be used to retrieve the latest state of all resources of a specific type. For the initial load the server SHALL page results: it SHALL include `Bundle.link` with relation `next` until all results are returned, enforcing a maximum page size (advertised by the server; value in the LRZa SLA)."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #application/fhir+xml
* format[+] = #application/fhir+json
* rest
  * mode = #server
  * documentation = "ITI-90-NL; Dutch profile of the IHE ITI mCSD ITI-90 endpoint. Note that this CapabilityStatement excludes nearly all search parameters. This search interaction SHOULD only be used to retrieve the latest state of all resources of a specific type."
  * security
    * service = http://terminology.hl7.org/CodeSystem/restful-security-service#OAuth "OAuth"
    * description = """An Update Client SHALL authenticate as specified in [GF Authentication](authentication.html): over mTLS, with an access token requested with the JWT bearer grant, `purpose_of_use` `HSYSADMIN` and a mandate with the code `HSYSADMIN-user` of a care provider. See [Authentication and authorization](csd.html#authentication-and-authorization)."""
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Organization
    * supportedProfile[+] = Canonical(NlGfOrganization)
    * documentation = "."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Location
    * supportedProfile[+] = Canonical(NlGfLocation)
    * documentation = "."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read
  * resource[+]
    * insert Expectation(SHALL)
    * type = #HealthcareService
    * supportedProfile = Canonical(NlGfHealthcareService)
    * documentation = "."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Endpoint
    * supportedProfile[+] = Canonical(NlGfEndpoint)
    * documentation = "."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read
  * resource[+]
    * insert Expectation(SHALL)
    * type = #OrganizationAffiliation
    * supportedProfile[+] = Canonical(NlGfOrganizationAffiliation)
    * documentation = "Relationships between organizations, for example care providers that collaborate in a region."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Provenance
    * documentation = "Provenance records are only present when a Data Source has signed its mutations (see ITI-130-NL). When present, they are synchronized to the local replica during the initial load so that replica operators, auditors or supervisors that wish to verify the origin and integrity of accepted mutations. Signing is not mandatory; as a growth path it may become mandatory."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #search-type
    * searchParam[+]
      * insert Expectation(SHALL)
      * name = "identifier"
      * type = #token
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #read