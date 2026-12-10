CodeSystem: NlGfSecondaryUsePurposeCS
Id: nl-gf-secondary-use-purpose-cs
Title: "NL GF Secondary Use Purpose CodeSystem"
Description: "Sub-purposes of secondary use about which a citizen can make a choice in GF Citizen Data Control. Each sub-purpose specializes an HL7 v3 ActReason purpose of use, given in the property `purpose-of-use`. The codes correspond to the questions about quality and research in the citizen interface. The sub-questions about research with body material, vaccination data and genetic data have no code of their own: a consent records an objection to them as a deny of `HRESCH` for the class `Specimen`, `Immunization` or `MolecularSequence`."
* ^url = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-secondary-use-purpose-cs"
* ^status = #active
* ^caseSensitive = true
* ^property[+].code = #purpose-of-use
* ^property[=].description = "The HL7 v3 ActReason purpose of use that this sub-purpose specializes."
* ^property[=].type = #Coding
* #research "Research" "Use of the patient's health data and body material for scientific research, for example by a health data user with a data permit of the Health Data Access Body (EHDS, secondary use). A deny covers all research, including research with body material, vaccination data and raw genetic data."
  * ^property[+].code = #purpose-of-use
  * ^property[=].valueCoding = $v3-ActReason#HRESCH "healthcare research"
* #quality-registry "Quality registry" "Use of the patient's health data in a quality registry that measures and improves the quality of care for a client population (Wkkgz, chapter 2, paragraph 3). A deny is the patient's objection to the supply of his or her data to a quality registry in the register of Zorginstituut Nederland (Wkkgz, art. 11q(1)(d), from 1 January 2027); the care provider checks it before it supplies the data."
  * ^property[+].code = #purpose-of-use
  * ^property[=].valueCoding = $v3-ActReason#HQUALIMP "health quality improvement"
* #incidental-findings "Notification of significant findings" "Re-identification of the patient to inform the patient, or the treating health professional, of a significant finding related to the patient's health that a health data user made (EHDS, articles 58(3) and 61(5)). A deny records the request not to be informed."
  * ^property[+].code = #purpose-of-use
  * ^property[=].valueCoding = $v3-ActReason#HRESCH "healthcare research"
