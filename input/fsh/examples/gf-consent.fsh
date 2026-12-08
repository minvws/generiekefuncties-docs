// Examples of GF Consent, based on the answers in the citizen interface prototype; the
// screenshots input/images/consent-ui-*.png show each example. The patient identifier carries the
// PRS object as submitted by the Consent Management Client; the Consent Register stores the de-blinded pseudonym.

// ----------------------------------------------------------------
// Primary use (treatment)

Instance: nl-gf-consent-primary-use-optout-example
InstanceOf: NlGfConsentPrimaryUse
Usage: #example
Title: "Consent for primary use: 'Yes', without exceptions"
Description: "Example: the citizen answered 'Ja' to the question whether care providers at other institutions may access his or her health data for treatment, and excluded no care providers. The policy is opt-out and the root provision permits."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T09:30:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose = $v3-ActReason#TREAT "treatment"

Instance: nl-gf-consent-primary-use-optout-exceptions-example
InstanceOf: NlGfConsentPrimaryUse
Usage: #example
Title: "Consent for primary use: 'Yes', except two care providers"
Description: "Example: the citizen answered 'Ja', but care providers of Zorgcentrum De Horizon and of a German hospital may not access his or her health data at other institutions. The policy is opt-out; the nested provision denies access to these care providers."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T09:45:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose = $v3-ActReason#TREAT "treatment"
* provision.provision.type = #deny
* provision.provision.actor[+].role = $v3-ParticipationType#IRCP "information recipient"
* provision.provision.actor[=].reference.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura"
* provision.provision.actor[=].reference.identifier.value = "33333333"
* provision.provision.actor[=].reference.display = "Zorgcentrum De Horizon"
* provision.provision.actor[+].role = $v3-ParticipationType#IRCP "information recipient"
* provision.provision.actor[=].reference.identifier.system = "http://fhir.de/sid/arge-ik/iknr"
* provision.provision.actor[=].reference.identifier.value = "260999991"
* provision.provision.actor[=].reference.display = "Klinikum Beispielstadt"

Instance: nl-gf-consent-primary-use-optin-example
InstanceOf: NlGfConsentPrimaryUse
Usage: #example
Title: "Consent for primary use: 'No', except two care providers"
Description: "Example: the citizen answered 'Nee' to the question whether care providers at other institutions may access his or her health data for treatment, but chose that care providers of Huisartsenpraktijk De Linde and Duinzicht Ziekenhuis may. The policy is opt-in; the root provision denies and the nested provision permits access to these care providers."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T10:00:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTIN
* provision.type = #deny
* provision.purpose = $v3-ActReason#TREAT "treatment"
* provision.provision.type = #permit
* provision.provision.actor[+].role = $v3-ParticipationType#IRCP "information recipient"
* provision.provision.actor[=].reference.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura"
* provision.provision.actor[=].reference.identifier.value = "11111111"
* provision.provision.actor[=].reference.display = "Huisartsenpraktijk De Linde"
* provision.provision.actor[+].role = $v3-ParticipationType#IRCP "information recipient"
* provision.provision.actor[=].reference.identifier.system = "http://fhir.nl/fhir/NamingSystem/ura"
* provision.provision.actor[=].reference.identifier.value = "22222222"
* provision.provision.actor[=].reference.display = "Duinzicht Ziekenhuis"

// ----------------------------------------------------------------
// Secondary use (research and quality)

Instance: nl-gf-consent-secondary-use-default-example
InstanceOf: NlGfConsentSecondaryUse
Usage: #example
Title: "Consent for secondary use: the defaults"
Description: "Example: the citizen kept the defaults in the citizen interface: 'Ja' to quality registries, research, body material and vaccination data, 'Nee' to raw genetic data, and 'Ja' to being informed of significant findings. The only objection is to research with raw genetic data (a deny of HRESCH for the class MolecularSequence)."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T09:30:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose[+] = $v3-ActReason#HRESCH "healthcare research"
* provision.purpose[+] = $v3-ActReason#HQUALIMP "health quality improvement"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = $v3-ActReason#HRESCH "healthcare research"
* provision.provision[=].class = $resource-types#MolecularSequence "MolecularSequence"

Instance: nl-gf-consent-secondary-use-partial-example
InstanceOf: NlGfConsentSecondaryUse
Usage: #example
Title: "Consent for secondary use: objection to quality registries, body material and vaccination data"
Description: "Example: the citizen objects to quality registries, allows research, but objects to research with his or her body material (a deny of HRESCH for the class Specimen) and vaccination data (class Immunization). He or she answered 'Ja' to raw genetic data, so research with raw genetic data is allowed, and wants to be informed of significant findings."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T09:45:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose[+] = $v3-ActReason#HRESCH "healthcare research"
* provision.purpose[+] = $v3-ActReason#HQUALIMP "health quality improvement"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = NlGfSecondaryUsePurposeCS#quality-registry "Quality registry"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = $v3-ActReason#HRESCH "healthcare research"
* provision.provision[=].class = $resource-types#Specimen "Specimen"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = $v3-ActReason#HRESCH "healthcare research"
* provision.provision[=].class = $resource-types#Immunization "Immunization"

Instance: nl-gf-consent-secondary-use-optout-example
InstanceOf: NlGfConsentSecondaryUse
Usage: #example
Title: "Consent for secondary use: 'No' to all questions"
Description: "Example: the citizen objects to all secondary use about which he or she can choose, and asks not to be informed of significant findings. The deny of research covers research with body material, vaccination data and raw genetic data too, so the sub-questions do not apply."
* status = #active
* scope = $consentscope#patient-privacy
* category = $loinc#59284-0
* patient.identifier.system = "http://generiekefuncties.nl/zeggenschapsregister/identifier"
* patient.identifier.value = "eyJldmFsdWF0ZWRfb3V0cHV0IjoiLi4uIiwiYmxpbmRfZmFjdG9yIjoiLi4uIn0"
* dateTime = "2026-12-07T10:00:00+01:00"
* policy.uri = "https://eur-lex.europa.eu/eli/reg/2025/327/oj"
* policyRule = $v3-ActCode#OPTOUT
* provision.type = #permit
* provision.purpose[+] = $v3-ActReason#HRESCH "healthcare research"
* provision.purpose[+] = $v3-ActReason#HQUALIMP "health quality improvement"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = NlGfSecondaryUsePurposeCS#quality-registry "Quality registry"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = NlGfSecondaryUsePurposeCS#research "Research"
* provision.provision[+].type = #deny
* provision.provision[=].purpose = NlGfSecondaryUsePurposeCS#incidental-findings "Notification of significant findings"
