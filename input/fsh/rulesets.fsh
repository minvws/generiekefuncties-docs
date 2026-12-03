
RuleSet: Expectation( conformance )
* extension[+]
  * url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
  * valueCode = #{conformance}

RuleSet: BundleEntryPUT (base, type, resource)
* entry[+].fullUrl = "{base}{resource}"
* entry[=].resource = {resource}
* entry[=].request.method = #PUT
* entry[=].request.url = "{type}/{resource}"

RuleSet: CustodianAssignedIdentifier (system, value, assigner-system, assigner-value)
* identifier[+].system = {system}
* identifier[=].value = {value}
* identifier[=].use = #official
* identifier[=].assigner.identifier.system = {assigner-system}
* identifier[=].assigner.identifier.value = {assigner-value}
* identifier[=].assigner.identifier.type = $provenance-participant-type#custodian
