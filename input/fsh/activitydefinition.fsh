Instance: nl-gf-nursing-care-6VV
InstanceOf: ActivityDefinition
Usage: #definition
Title: "Nursing Care Activity Definition"
Description: "Definition of a nursing care request. To instantiate this activity, the patient's coverage and condition are required as inputs."
* url = "https://fhir.generiekefuncties.nl/ActivityDefinition/nl-gf-nursing-care-6VV"
* name = "NursingCareActivityDefinition"
* status = #draft
* experimental = true
* kind = #ServiceRequest
* code = NlGfServicetypeCS#10487 "6VV: Protected living with intensive personal care and nursing"
* library = Canonical(nl-gf-nursing-care-6VV-input-requirements)


Instance: nl-gf-nursing-care-6VV-input-requirements
InstanceOf: Library
Usage: #definition
Title: "Nursing Care Input Requirements"
Description: "Data requirements for a nursing care request: the patient's coverage and condition are required."
* url = "https://fhir.generiekefuncties.nl/Library/nl-gf-nursing-care-6VV-input-requirements"
* name = "NursingCareInputRequirements"
* status = #draft
* experimental = true
* type = http://terminology.hl7.org/CodeSystem/library-type#logic-library
* dataRequirement[+].type = #Coverage
* dataRequirement[+].type = #Condition