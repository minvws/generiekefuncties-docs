Instance: nl-gf-directory-for-ITI-130-NL
InstanceOf: CapabilityStatement
Usage: #definition
* version = "20261207"
* title = "Directory capability [ITI-130-NL] for a Data Source actor"
* status = #active
* date = "2026-12-07"
* description = "ITI-130-NL; Dutch profile of the IHE ITI-130 endpoint"
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #application/fhir+xml
* format[+] = #application/fhir+json
* rest
  * mode = #server
  * documentation = "ITI-130-NL; Dutch profile of the IHE ITI-130 endpoint."
  * security
    * service = http://terminology.hl7.org/CodeSystem/restful-security-service#OAuth "OAuth"
    * description = """A Data Source SHALL authenticate as specified in [GF Authentication](authentication.html): over mTLS, with an access token requested with the JWT bearer grant, `purpose_of_use` `HSYSADMIN` and the mandate of the care provider on whose behalf it acts. The LRZa Directory authorizes each mutation on the care provider (`sub`) and the mandate codes recorded for the access token: `HSYSADMIN-custodian` for the Organization, Location, HealthcareService and OrganizationAffiliation resources of that care provider, and `HSYSADMIN-user` for Endpoints of which the service provider itself is `managingOrganization`. See [Authentication and authorization](csd.html#authentication-and-authorization)."""
  * resource[+]
    * insert Expectation(SHALL)
    * type = #HealthcareService
    * supportedProfile = Canonical(NlGfHealthcareService)
    * documentation = "Healthcare services offered by a care provider (`providedBy`), conforming to the NL-GF-HealthcareService profile."
    * versioning = #versioned-update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #delete
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Location
    * supportedProfile[+] = Canonical(NlGfLocation)
    * documentation = "Physical locations conforming to the NL-GF-Location profile."
    * versioning = #versioned-update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #delete
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Organization
    * supportedProfile[+] = Canonical(NlGfOrganization)
    * documentation = "Organizations conforming to the NL-GF-Organization profile."
    * versioning = #versioned-update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #delete
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Endpoint
    * supportedProfile[+] = Canonical(NlGfEndpoint)
    * documentation = "Technical endpoints conforming to the NL-GF-Endpoint profile, managed by the organization in `managingOrganization` (e.g. an IT vendor)."
    * versioning = #versioned-update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #delete
  * resource[+]
    * insert Expectation(SHALL)
    * type = #OrganizationAffiliation
    * supportedProfile[+] = Canonical(NlGfOrganizationAffiliation)
    * documentation = "Relationships between organizations, for example care providers that collaborate in a region (`organization` and `participatingOrganization`), conforming to the NL-GF-OrganizationAffiliation profile."
    * versioning = #versioned-update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #update
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #delete
  * resource[+]
    * insert Expectation(SHALL)
    * type = #Provenance
    * documentation = "A Data Source MAY submit a signed Provenance that references the stored resource version(s)."
    * interaction[+]
      * insert Expectation(SHALL)
      * code = #create
  * interaction[+]
    * insert Expectation(SHALL)
    * code = #transaction