Profile: NlGfEndpoint
Parent: Endpoint
Id: nl-gf-endpoint
Title: "NL Generic Functions Endpoint Profile"
Description: "Endpoint profile for electronic services, aligned with IHE mCSD Endpoint constraints and extended with a value set constraint on payloadType and connectionType. An Endpoint does not state which implementation guides the system supports (for example the Nuts ANW, Huisarts-inzage or IKNL PZP implementation guides); for a FHIR endpoint, Update Clients and Local Replicas MAY retrieve these from CapabilityStatement.implementationGuide in the CapabilityStatement of the Endpoint ([address]/metadata)."
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-compliesWithProfile].valueCanonical = "https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Endpoint"
* implicitRules ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Endpoint
* extension contains https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.PurposeOfUse named purposeOfUse 0..* //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Endpoint
* modifierExtension ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Endpoint
* managingOrganization 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Endpoint
* connectionType from NlGfConnectionTypesVS (extensible)
* connectionType obeys nl-gf-connectiontype-req
* payloadType from NlGfPayloadTypeVS (extensible)
* payloadType obeys nl-gf-payloadtype-req

Extension: SupportedActivityDefinitions
Id:        supported-activity-definitions
Title:    "Supported ActivityDefinitions and PlanDefinitions by HealthcareServices"
Description: "ActivityDefinitions or PlanDefinitions to specify the codeable concepts in HealthcareService.type."
Context: HealthcareService.type
* value[x] only Canonical(ActivityDefinition or PlanDefinition)

Profile: NlGfHealthcareService
Parent: HealthcareService
Id: nl-gf-healthcareservice
Title: "NL Generic Functions HealthcareService Profile"
Description: "HealthcareService profile aligned with IHE mCSD HealthcareService constraints, with required value set bindings on type and specialty, support for ActivityDefinition/PlanDefinition references on type, and a required custodian-assigned identifier."
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-compliesWithProfile].valueCanonical = "https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.HealthcareService"
* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier contains
    AssignedId 1..1
* identifier[AssignedId] only CustodianAssignedIdentifier
* implicitRules ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.HealthcareService
* modifierExtension ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.HealthcareService
* name 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.HealthcareService
* type 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.HealthcareService
* providedBy 1.. 
* providedBy only Reference(NlGfOrganization)
* type from NlGfServiceTypeVS (extensible)
* type obeys nl-gf-servicetype-req
* type.extension contains SupportedActivityDefinitions named supportedActivityDefinitions 0..*
* specialty obeys nl-gf-specialty-req
* specialty ^binding.extension[+].url = "http://hl7.org/fhir/tools/StructureDefinition/additional-binding"
* specialty ^binding.extension[=].extension[+].url = "key"
* specialty ^binding.extension[=].extension[=].valueId = "nl-gf-healthcare-specialty"
* specialty ^binding.extension[=].extension[+].url = "purpose"
* specialty ^binding.extension[=].extension[=].valueCode = #extensible
* specialty ^binding.extension[=].extension[+].url = "valueSet"
* specialty ^binding.extension[=].extension[=].valueCanonical = "https://fhir.generiekefuncties.nl/ValueSet/nl-gf-healthcare-specialty-vs"


Profile: NlGfLocation
Parent: $EuLocation
Id: nl-gf-location
Title: "NL Generic Functions Location Profile"
Description: "Location profile based on NL Core Location and aligned with IHE mCSD Location constraints, with a required custodian-assigned identifier. The parent Nictiz NL Core profile does not currently resolve reliably in all tooling; when needed, inspect it manually via Simplifier, for example through https://simplifier.net/nictiz-r4-zib2020."
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-compliesWithProfile].valueCanonical = "https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location"
* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier contains
    AssignedId 1..1
* identifier[AssignedId] only CustodianAssignedIdentifier
* implicitRules ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location
* modifierExtension ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location
* name 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location
* type 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location
* type obeys nl-gf-locationtype-req
* type ^binding.extension[+].url = "http://hl7.org/fhir/tools/StructureDefinition/additional-binding"
* type ^binding.extension[=].extension[+].url = "key"
* type ^binding.extension[=].extension[=].valueId = "nl-gf-location-types"
* type ^binding.extension[=].extension[+].url = "purpose"
* type ^binding.extension[=].extension[=].valueCode = #extensible
* type ^binding.extension[=].extension[+].url = "valueSet"
* type ^binding.extension[=].extension[=].valueCanonical = "https://fhir.generiekefuncties.nl/ValueSet/nl-gf-location-type-vs"

* status 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Location
* managingOrganization 1..



Invariant:   ura-identifier-or-partof
Description: "an Organization instance must either have an identifier of type URA or KVK, or must be 'partOf' some other instance that is an nl-gf-organization instance."
Expression:  "identifier.where(system='http://fhir.nl/fhir/NamingSystem/ura').exists() or identifier.where(system='http://kvk.nl').exists() or partOf.exists()"
Severity:    #error

Invariant:   assigner-identifier-system
Description: "The assigner identifier system must be either URA or KVK."
Expression:  "system = 'http://fhir.nl/fhir/NamingSystem/ura' or system = 'http://kvk.nl'"
Severity:    #error

Invariant:   only-ura-identified-organization-can-refer-to-an-endpoint
Description: "an Organization instance must have a URA-identifier in order to be able to refer to an Endpoint instance."
Expression:  "identifier.where(system='http://fhir.nl/fhir/NamingSystem/ura').exists() or endpoint.empty()"
Severity:    #error

Profile: NlGfOrganization
Parent: $EuOrganization
Id: nl-gf-organization
Title: "NL Generic Functions Organization Profile"
Description: "Organization profile based on NL Core Healthcare Provider Organization and aligned with IHE mCSD Organization constraints, extended with CBS Standaard Bedrijfsindeling (SBI) typing."
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-compliesWithProfile].valueCanonical = "https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Organization"
* obeys ura-identifier-or-partof
* obeys only-ura-identified-organization-can-refer-to-an-endpoint
// * identifier ^slicing.discriminator[0].type = #value
// * identifier ^slicing.discriminator[=].path = "$this"
* identifier ^slicing.discriminator[+].type = #profile
* identifier ^slicing.discriminator[=].path = "$this"
* identifier ^slicing.rules = #open
* identifier contains
    AssignedId 1..1
* identifier[AssignedId] only CustodianAssignedIdentifier
* implicitRules ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Organization
* modifierExtension ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Organization
* name 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Organization
* type 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.Organization
* type from NlGfOrgTypesVS (extensible)
* type obeys nl-gf-orgtype-req



Profile: NlGfOrganizationAffiliation
Parent: OrganizationAffiliation
Id: nl-gf-organizationaffiliation
Title: "NL Generic Functions OrganizationAffiliation Profile"
Description: "OrganizationAffiliation profile aligned with IHE mCSD OrganizationAffiliation constraints, with a required custodian-assigned identifier and extended with a value set constraint on code. It represents relationships between organizations, such as care providers that collaborate in a region. It does not represent mandates of service providers (see GF Authentication)."
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-compliesWithProfile].valueCanonical = "https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation"
* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier contains
    AssignedId 1..1
* identifier[AssignedId] only CustodianAssignedIdentifier
* implicitRules ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* modifierExtension ..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* active 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* organization 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* participatingOrganization 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* network 0..0 //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* code 1.. //compliance to https://profiles.ihe.net/ITI/mCSD/StructureDefinition/IHE.mCSD.OrganizationAffiliation
* code from NlGfAffiliationTypeVS (extensible)
* code obeys nl-gf-affiliationcode-req

Profile: CustodianAssignedIdentifier
Parent: Identifier
Id: nl-gf-custodianassignedidentifier
Title: "Custodian Assigned Identifier"
Description: """An (unique) identifier ***that was assigned by the original custodian***. The custodian is 'The entity that is accountable for maintaining a true an accurate copy of the ***original*** record'. I.e. this custodian is responsible for the 'single source of truth' for this data object. The 'custodian-assigned-identifier' is the unambiguous and persistent identifier for both the data object and the custodian."""
* use 1..
* use = #official
* system 1..
* value 1..
* assigner 1..1
* assigner.identifier 1..1
* assigner.identifier obeys assigner-identifier-system
* assigner.identifier.system 1..1
* assigner.identifier.value 1..1
* assigner.identifier.type 1..1
* assigner.identifier.type.coding 1..1
* assigner.identifier.type.coding.system = $provenance-participant-type
* assigner.identifier.type.coding.code = #custodian


Profile: ConsentRegisterIdentifier
Parent: Identifier
Id: nl-gf-consent-register-identifier
Title: "Consent Register Identifier"
Description: """Identifier of a citizen at the Consent Register (zeggenschapsregister): the pseudo-BSN that the Pseudonym Registration Service derives for the Consent Register only. In a request, the value is the base64url-encoded PRS object with `evaluated_output` and `blind_factor`. The Consent Register stores the de-blinded pseudonym and never returns it."""
* system 1..1
* system = "http://generiekefuncties.nl/zeggenschapsregister/identifier" (exactly)
* value 1..1

// Constraints shared by the GF Consent profiles. The structure follows the EHDS Advance Directive
// Consent (http://hl7.eu/fhir/eps/StructureDefinition/consent-eu-eps), with another scope and a
// constrained provision, and aligns with IHE Privacy Consent on FHIR (PCF): policy.uri, no
// provision.action, actor role IRCP. Nested provisions are constrained in each profile before this
// RuleSet is inserted.
RuleSet: NlGfConsentCommon
* implicitRules ..0
* modifierExtension ..0
* scope = $consentscope#patient-privacy
* category 1..1
* category = $loinc#59284-0
* patient 1..1
* patient only Reference(Patient)
* patient.reference ..0
* patient.identifier 1..1
* patient.identifier only ConsentRegisterIdentifier
* dateTime 1..1
* organization ..0
* source[x] ..0
* policy 1..1
* policy.authority ..0
* policy.uri 1..1
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule 1..1
* verification ..0
* provision 1..1
* provision.type 1..1
* provision.period ..0
* provision.actor ..0
* provision.action ..0
* provision.securityLabel ..0
* provision.class ..0
* provision.code ..0
* provision.dataPeriod ..0
* provision.data ..0

Profile: NlGfConsentPrimaryUse
Parent: Consent
Id: nl-gf-consent-primary-use
Title: "NL Generic Functions Consent for Primary Use"
Description: """A citizen's choice about access to his or her health data by care providers at other institutions for treatment (purpose of use `TREAT`), recorded in the Consent Register. The policy rule is the answer to the question whether care providers at other institutions may access the data: `OPTOUT` (yes: the root provision permits) or `OPTIN` (no: the root provision denies). An optional nested provision lists the care providers that are an exception: with `OPTOUT` the care providers that may not access the data, with `OPTIN` the care providers that may."""
* provision.provision 0..1
* provision.provision.type 1..1
* provision.provision.period ..0
* provision.provision.actor 1..*
* provision.provision.actor.role = $v3-ParticipationType#IRCP
* provision.provision.actor.reference only Reference(Organization)
* provision.provision.actor.reference.reference ..0
* provision.provision.actor.reference.identifier 1..1
* provision.provision.action ..0
* provision.provision.securityLabel ..0
* provision.provision.purpose ..0
* provision.provision.class ..0
* provision.provision.code ..0
* provision.provision.dataPeriod ..0
* provision.provision.data ..0
* provision.provision.provision ..0
* insert NlGfConsentCommon
* policyRule from NlGfConsentPolicyRuleVS (required)
* provision.purpose 1..1
* provision.purpose = $v3-ActReason#TREAT
* obeys nl-gf-consent-pu-1 and nl-gf-consent-pu-2 and nl-gf-consent-pu-3

Profile: NlGfConsentSecondaryUse
Parent: Consent
Id: nl-gf-consent-secondary-use
Title: "NL Generic Functions Consent for Secondary Use"
Description: """A citizen's choices about the secondary use of his or her health data and body material, recorded in the Consent Register. The policy rule is always `OPTOUT`: use for quality improvement (`HQUALIMP`) and research (`HRESCH`) is allowed unless the citizen objects. Each objection is a nested `deny` provision for one sub-purpose from the NL GF Secondary Use Purpose CodeSystem. An objection to research with one kind of data only is a nested `deny` provision for `HRESCH` with the class `Specimen` (body material), `Immunization` (vaccination data) or `MolecularSequence` (raw genetic data). Such an objection applies only while research is allowed, because a deny of `research` covers all research. Without a nested provision for a sub-purpose, the citizen has not objected to it."""
* provision.provision 0..5
* provision.provision.type 1..1
* provision.provision.type = #deny
* provision.provision.period ..0
* provision.provision.actor ..0
* provision.provision.action ..0
* provision.provision.securityLabel ..0
* provision.provision.purpose 1..1
* provision.provision.purpose from NlGfSecondaryUsePurposeVS (required)
* provision.provision.class 0..1
* provision.provision.class from NlGfSecondaryUseDataClassVS (required)
* provision.provision.code ..0
* provision.provision.dataPeriod ..0
* provision.provision.data ..0
* provision.provision.provision ..0
* insert NlGfConsentCommon
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose 2..2
* provision.purpose from NlGfSecondaryUseConsentPurposeVS (required)
* obeys nl-gf-consent-su-1 and nl-gf-consent-su-2 and nl-gf-consent-su-3 and nl-gf-consent-su-4



// These invariants check the code systems underlying the NL GF value sets instead of using memberOf(),
// because memberOf() requires a terminology service that not all validators (e.g. Firely .NET) provide.
// Membership of the individual codes is still validated through the (extensible) value set bindings.

Invariant: nl-gf-connectiontype-req
Description: "The connectionType SHALL be from a code system of the NL GF Connection Types value set (HL7 endpoint-connection-type, NL GF Authorization Server, or Koppeltaal hti-smart-on-fhir)."
Expression:  "system = 'http://terminology.hl7.org/CodeSystem/endpoint-connection-type' or system = 'https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-authorization-server-cs'"
Severity:    #error

Invariant: nl-gf-payloadtype-req
Description: "At least one payloadType coding SHALL be from a code system of the NL GF Payload Type value set (HL7 endpoint-payload-type or NL GF Data Categories); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'http://terminology.hl7.org/CodeSystem/endpoint-payload-type' or system = 'https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-data-categories-cs').exists()"
Severity:    #error

Invariant: nl-gf-servicetype-req
Description: "At least one type coding SHALL be from a code system of the NL GF Service Types value set (HL7 service-type or NL GF Servicetype); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'http://terminology.hl7.org/CodeSystem/service-type' or system = 'https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-servicetype-cs').exists()"
Severity:    #error

Invariant: nl-gf-specialty-req
Description: "At least one specialty coding SHALL be from a code system of the NL GF HealthcareService Specialty value set (SNOMED CT or Vektis COD016-VEKT); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'http://snomed.info/sct' or system = 'http://ei.vektis.nl/codelijsten/COD016-VEKT').exists()"
Severity:    #error

Invariant: nl-gf-locationtype-req
Description: "At least one type coding SHALL be from a code system of the NL GF Location Types value set (SBI or HL7 v3 RoleCode); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'https://www.cbs.nl/standaard-bedrijfsindeling' or system = 'http://terminology.hl7.org/CodeSystem/v3-RoleCode').exists()"
Severity:    #error

Invariant: nl-gf-orgtype-req
Description: "At least one type coding SHALL be from a code system of the NL GF Organization Types value set (HL7 organization-type or SBI); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'http://terminology.hl7.org/CodeSystem/organization-type' or system = 'https://www.cbs.nl/standaard-bedrijfsindeling').exists()"
Severity:    #error

Invariant: nl-gf-affiliationcode-req
Description: "At least one code coding SHALL be from the code system of the NL GF Affiliation Type value set (HL7 organization-role); additional codes from other code systems are also allowed."
Expression:  "coding.where(system = 'http://hl7.org/fhir/organization-role').exists()"
Severity:    #error

Invariant: nl-gf-consent-pu-1
Description: "With policyRule OPTOUT the root provision permits; with OPTIN it denies."
Expression:  "(policyRule.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ActCode' and code = 'OPTOUT').exists() and provision.type = 'permit') or (policyRule.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ActCode' and code = 'OPTIN').exists() and provision.type = 'deny')"
Severity:    #error

Invariant: nl-gf-consent-pu-2
Description: "The nested provision is an exception: its type is the opposite of the type of the root provision."
Expression:  "provision.provision.where(type = %resource.provision.type).empty()"
Severity:    #error

Invariant: nl-gf-consent-pu-3
Description: "Each care provider is listed at most once as an exception."
Expression:  "provision.provision.actor.reference.identifier.select(system & '|' & value).isDistinct()"
Severity:    #error

Invariant: nl-gf-consent-su-1
Description: "The root provision of a consent for secondary use covers the purposes of use HRESCH and HQUALIMP."
Expression:  "provision.purpose.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ActReason' and code = 'HRESCH').exists() and provision.purpose.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ActReason' and code = 'HQUALIMP').exists()"
Severity:    #error

Invariant: nl-gf-consent-su-2
Description: "Each sub-purpose, and each kind of data for research, is denied at most once."
Expression:  "provision.provision.select(purpose.first().system & '|' & purpose.first().code & '|' & class.first().code).isDistinct()"
Severity:    #error

Invariant: nl-gf-consent-su-3
Description: "A nested provision for HRESCH is an objection to research with one kind of data: it has a class (Specimen, Immunization or MolecularSequence). Other nested provisions have no class."
Expression:  "provision.provision.all(class.exists() = purpose.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ActReason' and code = 'HRESCH').exists())"
Severity:    #error

Invariant: nl-gf-consent-su-4
Description: "An objection to research with one kind of data applies only while research is allowed: it is not combined with a deny of research, which covers all research."
Expression:  "provision.provision.where(class.exists()).empty() or provision.provision.where(purpose.where(system = 'https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-secondary-use-purpose-cs' and code = 'research').exists()).empty()"
Severity:    #error
