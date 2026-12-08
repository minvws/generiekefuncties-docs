

ValueSet: NlGfOrgTypesVS
Id: nl-gf-org-types-vs
Title: "NL GF Organization Types ValueSet"
Description: "The Organization Types supported by the NL Generic Functions."
* ^status = #active
* include codes from system http://terminology.hl7.org/CodeSystem/organization-type
* include codes from system NlGfSBICS

ValueSet: NlGfLocationTypeVS
Id: nl-gf-location-type-vs
Title: "NL GF Location Types ValueSet"
Description: "The Location Types supported by the NL Generic Functions."
* ^status = #active
* include codes from system NlGfSBICS
* include codes from valueset http://terminology.hl7.org/ValueSet/v3-ServiceDeliveryLocationRoleType


ValueSet: NlGfHealthcareSpecialtyVS
Id: nl-gf-healthcare-specialty-vs
Title: "NL GF HealthcareService Specialty ValueSet"
Description: "Specialty codes for HealthcareService, combining the core practice/specialty codes with the Vektis COD016-VEKT 'Zorgverlenersspecificatie (subberoepsgroep)' codes."
* ^status = #active
* include codes from valueset http://hl7.org/fhir/ValueSet/c80-practice-codes
* include codes from system http://ei.vektis.nl/codelijsten/COD016-VEKT

ValueSet: NlGfConnectionTypesVS
Id: nl-gf-connection-types-vs
Title: "NL GF Connection Types ValueSet"
Description: "Authorization and endpoint connection type codes supported by NL Generic Functions."
* ^status = #active
* include codes from system NlGfAuthorizationServerCS
* include codes from valueset http://hl7.org/fhir/ValueSet/endpoint-connection-type


ValueSet: NlGfPayloadTypeVS
Id: nl-gf-payload-type-vs
Title: "NL GF Data exchange capabilities"
Description: "The data exchange capabilities supported: HL7 endpoint-payload-type codes (any and none) and NL GF data categories."
* ^status = #active
* include codes from system http://terminology.hl7.org/CodeSystem/endpoint-payload-type
* include codes from system NlGfDataCategoriesCS


ValueSet: NlGfAffiliationTypeVS
Id: nl-gf-affiliation-type-vs
Title: "NL GF Affiliation Type ValueSet"
Description: "Types of relationships between organizations, for example care providers that collaborate in a region."
* ^status = #active
* include codes from system http://hl7.org/fhir/organization-role

ValueSet: NlGfPurposeOfUseVS
Id: nl-gf-purpose-of-use-vs
Title: "NL GF Purpose of Use ValueSet"
Description: "The purposes of use supported by GF Authentication: the allowed values of `purpose_of_use` in the RAR object, and the purpose part of mandate codes (`<purpose>-<role>`). The codes come from HL7 v3 ActReason (PurposeOfUse). Only the listed codes are allowed, and each code stands only for itself: a mandate for a code does not grant rights for its child codes in the ActReason hierarchy. A mandate for `TREAT`, for example, does not cover `ETREAT`, `BTG` or `POPHLTH`."
* ^status = #active
* $v3-ActReason#TREAT "treatment"
* $v3-ActReason#ETREAT "Emergency Treatment"
* $v3-ActReason#PATRQT "patient requested"
* $v3-ActReason#HRESCH "healthcare research"
* $v3-ActReason#HQUALIMP "health quality improvement"
* $v3-ActReason#HSYSADMIN "health system administration"

ValueSet: NlGfConsentPolicyRuleVS
Id: nl-gf-consent-policy-rule-vs
Title: "NL GF Consent Policy Rule ValueSet"
Description: "The base policy of a GF Consent: opt-out (use is allowed unless an exception denies it) or opt-in (use is not allowed unless an exception permits it). A consent for primary use has either policy; a consent for secondary use always has opt-out."
* ^status = #active
* $v3-ActCode#OPTOUT
* $v3-ActCode#OPTIN

ValueSet: NlGfSecondaryUseConsentPurposeVS
Id: nl-gf-secondary-use-consent-purpose-vs
Title: "NL GF Secondary Use Consent Purposes ValueSet"
Description: "The HL7 v3 ActReason purposes of use that a GF Consent for secondary use covers."
* ^status = #active
* $v3-ActReason#HRESCH "healthcare research"
* $v3-ActReason#HQUALIMP "health quality improvement"

ValueSet: NlGfSecondaryUsePurposeVS
Id: nl-gf-secondary-use-purpose-vs
Title: "NL GF Secondary Use Objections ValueSet"
Description: "The purposes to which a citizen can object in a GF Consent for secondary use: the sub-purposes of the NL GF Secondary Use Purpose CodeSystem, and `HRESCH` for an objection to research with one kind of data only (body material, vaccination data or genetic data)."
* ^status = #active
* include codes from system NlGfSecondaryUsePurposeCS
* $v3-ActReason#HRESCH "healthcare research"

ValueSet: NlGfSecondaryUseDataClassVS
Id: nl-gf-secondary-use-data-class-vs
Title: "NL GF Secondary Use Data Classes ValueSet"
Description: "The FHIR resource types for which a citizen can object to research in a GF Consent for secondary use: body material (`Specimen`), vaccination data (`Immunization`) and raw genetic data (`MolecularSequence`)."
* ^status = #active
* $resource-types#Specimen "Specimen"
* $resource-types#Immunization "Immunization"
* $resource-types#MolecularSequence "MolecularSequence"

ValueSet: NlGfServiceTypeVS
Id: nl-gf-service-types-vs
Title: "NL GF Service Types ValueSet"
Description: "The Service Types supported by the NL Generic Functions."
* ^status = #active
* include codes from system http://terminology.hl7.org/CodeSystem/service-type
* include codes from system NlGfServicetypeCS
