CodeSystem: NlGfAuthorizationTypeCS
Id: nl-gf-authorization-type-cs
Title: "NL GF Authorization Type CodeSystem"
Description: "Local code system for authorization types used in NL Generic Functions for managing authorization and access control"
* ^url = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-authorization-type-cs"
* ^status = #active
* ^caseSensitive = true
* ^property[+].code = #smart-on-fhir-scope
* ^property[=].description = "SMART on FHIR v2 scope associated with this authorization type."
* ^property[=].type = #string
* #lrza-careprovider-admin "LRZa Care Provider Administration" "Authorization to create and update manage all GF Care Service Directory entities for a care provider."
  * ^property[+].code = #smart-on-fhir-scope
  * ^property[=].valueString = "system/Organization.cruds"
  * ^property[+].code = #smart-on-fhir-scope
  * ^property[=].valueString = "system/Location.cruds"
  * ^property[+].code = #smart-on-fhir-scope
  * ^property[=].valueString = "system/HealthcareService.cruds"
  * ^property[+].code = #smart-on-fhir-scope
  * ^property[=].valueString = "system/Endpoint.cruds"
* #lrza-endpoint-admin "LRZa Care Provider Endpoint Administration" "Authorization to manage references to (owned) Endpoint at care provider entities."
  * ^property[+].code = #smart-on-fhir-scope
  * ^property[=].valueString = "system/Endpoint.cruds"
