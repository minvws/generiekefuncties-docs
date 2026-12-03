Instance: ZorgvragenToServicetypes
InstanceOf: ConceptMap
Usage: #definition
* id = "zorgvragen-to-servicetypes"
* url = "https://fhir.generiekefuncties.nl/ConceptMap/zorgvragen-to-servicetypes"
* name = "ZorgvragenToServicetypes"
* title = "Zorgvragen to Servicetypes"
* description = """Concept map from the NL GF Zorgvragen code system, which contains the care questions (zorgvragen) of the care question tree (zorgvraagboom) of the ZorgDomein referral application, to the NL GF Servicetypes code system. The Servicetypes code system includes the Zorgvragen codes with the same code, display and position in the hierarchy, so every Zorgvragen code is equivalent to the Servicetypes code with the same number.

The exceptions are Zorgvragen codes 10021 (Disability care) and 10375 (Geriatric medicine speciality). They repeat their parent concept and are not separate codes in the Servicetypes code system, so they are equivalent to Servicetypes codes 10020 and 10374, just like their parents. Zorgvragen code 10409 (Palliative care) duplicates the Wlz care intensity package 10VV and is equivalent to Servicetypes code 10493 (10VV: Protected stay with intensive palliative terminal care); the Servicetypes code system keeps only the code from COD163. Other Servicetypes codes from other sources, such as the Wlz care intensity packages (see [COD163 Zorgzwaartepakket to Servicetypes](ConceptMap-cod163-to-servicetypes.html)), have no Zorgvragen equivalent."""
* status = #draft
* group[+].source = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-zorgvragen-cs"
* group[=].target = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-servicetype-cs"

* group[=].element[+].code = #10000
* group[=].element[=].display = "Additional care"
* group[=].element[=].target[+].code = #10000
* group[=].element[=].target[=].display = "Additional care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10001
* group[=].element[=].display = "Lifestyle coaching"
* group[=].element[=].target[+].code = #10001
* group[=].element[=].target[=].display = "Lifestyle coaching"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10002
* group[=].element[=].display = "Chiropody"
* group[=].element[=].target[+].code = #10002
* group[=].element[=].target[=].display = "Chiropody"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10003
* group[=].element[=].display = "Mental health care"
* group[=].element[=].target[+].code = #10003
* group[=].element[=].target[=].display = "Mental health care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10004
* group[=].element[=].display = "Adjustment and processing problems"
* group[=].element[=].target[+].code = #10004
* group[=].element[=].target[=].display = "Adjustment and processing problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10005
* group[=].element[=].display = "ADHD"
* group[=].element[=].target[+].code = #10005
* group[=].element[=].target[=].display = "ADHD"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10006
* group[=].element[=].display = "Anxiety symptoms"
* group[=].element[=].target[+].code = #10006
* group[=].element[=].target[=].display = "Anxiety symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10007
* group[=].element[=].display = "Autism"
* group[=].element[=].target[+].code = #10007
* group[=].element[=].target[=].display = "Autism"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10008
* group[=].element[=].display = "Cognitive problems (e.g. dementia)"
* group[=].element[=].target[+].code = #10008
* group[=].element[=].target[=].display = "Cognitive problems (e.g. dementia)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10009
* group[=].element[=].display = "Eating problems"
* group[=].element[=].target[+].code = #10009
* group[=].element[=].target[=].display = "Eating problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10010
* group[=].element[=].display = "Behavioural problems"
* group[=].element[=].target[+].code = #10010
* group[=].element[=].target[=].display = "Behavioural problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10011
* group[=].element[=].display = "Personality problems"
* group[=].element[=].target[+].code = #10011
* group[=].element[=].target[=].display = "Personality problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10012
* group[=].element[=].display = "Psychosis"
* group[=].element[=].target[+].code = #10012
* group[=].element[=].target[=].display = "Psychosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10013
* group[=].element[=].display = "Psychotrauma-related symptoms"
* group[=].element[=].target[+].code = #10013
* group[=].element[=].target[=].display = "Psychotrauma-related symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10014
* group[=].element[=].display = "Relationship and family problems"
* group[=].element[=].target[+].code = #10014
* group[=].element[=].target[=].display = "Relationship and family problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10015
* group[=].element[=].display = "Sexological problems"
* group[=].element[=].target[+].code = #10015
* group[=].element[=].target[=].display = "Sexological problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10016
* group[=].element[=].display = "Somatoform symptoms"
* group[=].element[=].target[+].code = #10016
* group[=].element[=].target[=].display = "Somatoform symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10017
* group[=].element[=].display = "Mood symptoms"
* group[=].element[=].target[+].code = #10017
* group[=].element[=].target[=].display = "Mood symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10018
* group[=].element[=].display = "Addiction problems"
* group[=].element[=].target[+].code = #10018
* group[=].element[=].target[=].display = "Addiction problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10019
* group[=].element[=].display = "Other care questions Mental health care"
* group[=].element[=].target[+].code = #10019
* group[=].element[=].target[=].display = "Other care questions Mental health care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10020
* group[=].element[=].display = "Disability care"
* group[=].element[=].target[+].code = #10020
* group[=].element[=].target[=].display = "Disability care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10021
* group[=].element[=].display = "Disability care"
* group[=].element[=].target[+].code = #10020
* group[=].element[=].target[=].display = "Disability care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10022
* group[=].element[=].display = "Assistive devices"
* group[=].element[=].target[+].code = #10022
* group[=].element[=].target[=].display = "Assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10023
* group[=].element[=].display = "Auditory and visual assistive devices"
* group[=].element[=].target[+].code = #10023
* group[=].element[=].target[=].display = "Auditory and visual assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10024
* group[=].element[=].display = "Compression and wound materials"
* group[=].element[=].target[+].code = #10024
* group[=].element[=].target[=].display = "Compression and wound materials"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10025
* group[=].element[=].display = "Continence and urological materials"
* group[=].element[=].target[+].code = #10025
* group[=].element[=].target[=].display = "Continence and urological materials"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10026
* group[=].element[=].display = "Diabetes supplies"
* group[=].element[=].target[+].code = #10026
* group[=].element[=].target[=].display = "Diabetes supplies"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10027
* group[=].element[=].display = "Irrigation and ostomy supplies"
* group[=].element[=].target[+].code = #10027
* group[=].element[=].target[=].display = "Irrigation and ostomy supplies"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10028
* group[=].element[=].display = "Mobility"
* group[=].element[=].target[+].code = #10028
* group[=].element[=].target[=].display = "Mobility"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10029
* group[=].element[=].display = "Orthoses and prostheses"
* group[=].element[=].target[+].code = #10029
* group[=].element[=].target[=].display = "Orthoses and prostheses"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10030
* group[=].element[=].display = "Other assistive devices"
* group[=].element[=].target[+].code = #10030
* group[=].element[=].target[=].display = "Other assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10031
* group[=].element[=].display = "Pain management"
* group[=].element[=].target[+].code = #10031
* group[=].element[=].target[=].display = "Pain management"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10032
* group[=].element[=].display = "Respiratory assistive devices"
* group[=].element[=].target[+].code = #10032
* group[=].element[=].target[=].display = "Respiratory assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10033
* group[=].element[=].display = "Nursing assistive devices"
* group[=].element[=].target[+].code = #10033
* group[=].element[=].target[=].display = "Nursing assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10034
* group[=].element[=].display = "Personal care assistive devices"
* group[=].element[=].target[+].code = #10034
* group[=].element[=].target[=].display = "Personal care assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10035
* group[=].element[=].display = "Nutrition and medication supplies"
* group[=].element[=].target[+].code = #10035
* group[=].element[=].target[=].display = "Nutrition and medication supplies"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10036
* group[=].element[=].display = "Foot assistive devices"
* group[=].element[=].target[+].code = #10036
* group[=].element[=].target[=].display = "Foot assistive devices"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10037
* group[=].element[=].display = "Youth care"
* group[=].element[=].target[+].code = #10037
* group[=].element[=].target[=].display = "Youth care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10038
* group[=].element[=].display = "Cognitive development"
* group[=].element[=].target[+].code = #10038
* group[=].element[=].target[=].display = "Cognitive development"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10039
* group[=].element[=].display = "Family and environmental problems"
* group[=].element[=].target[+].code = #10039
* group[=].element[=].target[=].display = "Family and environmental problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10040
* group[=].element[=].display = "Parenting problems"
* group[=].element[=].target[+].code = #10040
* group[=].element[=].target[=].display = "Parenting problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10041
* group[=].element[=].display = "Problems in the parent-child relationship"
* group[=].element[=].target[+].code = #10041
* group[=].element[=].target[=].display = "Problems in the parent-child relationship"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10042
* group[=].element[=].display = "Neglect / maltreatment / abuse"
* group[=].element[=].target[+].code = #10042
* group[=].element[=].target[=].display = "Neglect / maltreatment / abuse"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10043
* group[=].element[=].display = "Other care questions Youth care"
* group[=].element[=].target[+].code = #10043
* group[=].element[=].target[=].display = "Other care questions Youth care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10044
* group[=].element[=].display = "Specialist medical care"
* group[=].element[=].target[+].code = #10044
* group[=].element[=].target[=].display = "Specialist medical care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10045
* group[=].element[=].display = "Allergology"
* group[=].element[=].target[+].code = #10045
* group[=].element[=].target[=].display = "Allergology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10046
* group[=].element[=].display = "Allergy / hyperreactivity of upper airways"
* group[=].element[=].target[+].code = #10046
* group[=].element[=].target[=].display = "Allergy / hyperreactivity of upper airways"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10047
* group[=].element[=].display = "Allergic skin conditions"
* group[=].element[=].target[+].code = #10047
* group[=].element[=].target[=].display = "Allergic skin conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10048
* group[=].element[=].display = "Allergological conditions in children"
* group[=].element[=].target[+].code = #10048
* group[=].element[=].target[=].display = "Allergological conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10049
* group[=].element[=].display = "Asthma"
* group[=].element[=].target[+].code = #10049
* group[=].element[=].target[=].display = "Asthma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10050
* group[=].element[=].display = "Drug allergy"
* group[=].element[=].target[+].code = #10050
* group[=].element[=].target[=].display = "Drug allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10051
* group[=].element[=].display = "Insect venom allergy"
* group[=].element[=].target[+].code = #10051
* group[=].element[=].target[=].display = "Insect venom allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10052
* group[=].element[=].display = "Feeding problems / food allergy"
* group[=].element[=].target[+].code = #10052
* group[=].element[=].target[=].display = "Feeding problems / food allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10053
* group[=].element[=].display = "Other care questions Allergology"
* group[=].element[=].target[+].code = #10053
* group[=].element[=].target[=].display = "Other care questions Allergology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10054
* group[=].element[=].display = "Anaesthesiology, pain and palliative medicine"
* group[=].element[=].target[+].code = #10054
* group[=].element[=].target[=].display = "Anaesthesiology, pain and palliative medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10055
* group[=].element[=].display = "Acute pain"
* group[=].element[=].target[+].code = #10055
* group[=].element[=].target[=].display = "Acute pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10056
* group[=].element[=].display = "Chronic pain"
* group[=].element[=].target[+].code = #10056
* group[=].element[=].target[=].display = "Chronic pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10057
* group[=].element[=].display = "Oncological pain"
* group[=].element[=].target[+].code = #10057
* group[=].element[=].target[=].display = "Oncological pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10058
* group[=].element[=].display = "Other care questions Anaesthesiology, pain and palliative medicine"
* group[=].element[=].target[+].code = #10058
* group[=].element[=].target[=].display = "Other care questions Anaesthesiology, pain and palliative medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10059
* group[=].element[=].display = "Cardiology"
* group[=].element[=].target[+].code = #10059
* group[=].element[=].target[=].display = "Cardiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10060
* group[=].element[=].display = "Cardiovascular risk"
* group[=].element[=].target[+].code = #10060
* group[=].element[=].target[=].display = "Cardiovascular risk"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10061
* group[=].element[=].display = "Heart failure"
* group[=].element[=].target[+].code = #10061
* group[=].element[=].target[=].display = "Heart failure"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10062
* group[=].element[=].display = "Cardiac arrhythmias"
* group[=].element[=].target[+].code = #10062
* group[=].element[=].target[=].display = "Cardiac arrhythmias"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10063
* group[=].element[=].display = "Valvular disease"
* group[=].element[=].target[+].code = #10063
* group[=].element[=].target[=].display = "Valvular disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10064
* group[=].element[=].display = "Chest pain"
* group[=].element[=].target[+].code = #10064
* group[=].element[=].target[=].display = "Chest pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10065
* group[=].element[=].display = "Other care questions Cardiology"
* group[=].element[=].target[+].code = #10065
* group[=].element[=].target[=].display = "Other care questions Cardiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10066
* group[=].element[=].display = "Surgery"
* group[=].element[=].target[+].code = #10066
* group[=].element[=].target[=].display = "Surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10067
* group[=].element[=].display = "Conditions of abdominal wall / inguinal canal / scrotum"
* group[=].element[=].target[+].code = #10067
* group[=].element[=].target[=].display = "Conditions of abdominal wall / inguinal canal / scrotum"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10068
* group[=].element[=].display = "Abdominal surgery"
* group[=].element[=].target[+].code = #10068
* group[=].element[=].target[=].display = "Abdominal surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10069
* group[=].element[=].display = "(Acute) abdominal pain"
* group[=].element[=].target[+].code = #10069
* group[=].element[=].target[=].display = "(Acute) abdominal pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10070
* group[=].element[=].display = "Gallstone disease"
* group[=].element[=].target[+].code = #10070
* group[=].element[=].target[=].display = "Gallstone disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10071
* group[=].element[=].display = "Obesity"
* group[=].element[=].target[+].code = #10071
* group[=].element[=].target[=].display = "Obesity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10072
* group[=].element[=].display = "Proctological conditions"
* group[=].element[=].target[+].code = #10072
* group[=].element[=].target[=].display = "Proctological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10073
* group[=].element[=].display = "Other care questions Abdominal surgery"
* group[=].element[=].target[+].code = #10073
* group[=].element[=].target[=].display = "Other care questions Abdominal surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10074
* group[=].element[=].display = "Minor surgical procedures"
* group[=].element[=].target[+].code = #10074
* group[=].element[=].target[=].display = "Minor surgical procedures"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10075
* group[=].element[=].display = "Carpal Tunnel Syndrome (CTS)"
* group[=].element[=].target[+].code = #10075
* group[=].element[=].target[=].display = "Carpal Tunnel Syndrome (CTS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10076
* group[=].element[=].display = "Ganglion"
* group[=].element[=].target[+].code = #10076
* group[=].element[=].target[=].display = "Ganglion"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10077
* group[=].element[=].display = "Skin / subcutaneous tissue / nails"
* group[=].element[=].target[+].code = #10077
* group[=].element[=].target[=].display = "Skin / subcutaneous tissue / nails"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10078
* group[=].element[=].display = "Trigger finger (TVS)"
* group[=].element[=].target[+].code = #10078
* group[=].element[=].target[=].display = "Trigger finger (TVS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10079
* group[=].element[=].display = "Other care questions Minor procedures"
* group[=].element[=].target[+].code = #10079
* group[=].element[=].target[=].display = "Other care questions Minor procedures"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10080
* group[=].element[=].display = "Breast pathology"
* group[=].element[=].target[+].code = #10080
* group[=].element[=].target[=].display = "Breast pathology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10081
* group[=].element[=].display = "Trauma surgery"
* group[=].element[=].target[+].code = #10081
* group[=].element[=].target[=].display = "Trauma surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10082
* group[=].element[=].display = "Leg / foot"
* group[=].element[=].target[+].code = #10082
* group[=].element[=].target[=].display = "Leg / foot"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10083
* group[=].element[=].display = "Pelvis / hip"
* group[=].element[=].target[+].code = #10083
* group[=].element[=].target[=].display = "Pelvis / hip"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10084
* group[=].element[=].display = "Hand / wrist"
* group[=].element[=].target[+].code = #10084
* group[=].element[=].target[=].display = "Hand / wrist"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10085
* group[=].element[=].display = "Shoulder / arm"
* group[=].element[=].target[+].code = #10085
* group[=].element[=].target[=].display = "Shoulder / arm"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10086
* group[=].element[=].display = "Other care questions Trauma surgery"
* group[=].element[=].target[+].code = #10086
* group[=].element[=].target[=].display = "Other care questions Trauma surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10087
* group[=].element[=].display = "Vascular surgery"
* group[=].element[=].target[+].code = #10087
* group[=].element[=].target[=].display = "Vascular surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10088
* group[=].element[=].display = "Diabetic foot"
* group[=].element[=].target[+].code = #10088
* group[=].element[=].target[=].display = "Diabetic foot"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10089
* group[=].element[=].display = "Peripheral Arterial Disease (PAD)"
* group[=].element[=].target[+].code = #10089
* group[=].element[=].target[=].display = "Peripheral Arterial Disease (PAD)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10090
* group[=].element[=].display = "Varicose veins"
* group[=].element[=].target[+].code = #10090
* group[=].element[=].target[=].display = "Varicose veins"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10091
* group[=].element[=].display = "Other care questions Vascular surgery"
* group[=].element[=].target[+].code = #10091
* group[=].element[=].target[=].display = "Other care questions Vascular surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10092
* group[=].element[=].display = "Wounds and infections"
* group[=].element[=].target[+].code = #10092
* group[=].element[=].target[=].display = "Wounds and infections"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10093
* group[=].element[=].display = "Other care questions Surgery"
* group[=].element[=].target[+].code = #10093
* group[=].element[=].target[=].display = "Other care questions Surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10094
* group[=].element[=].display = "Dermatology"
* group[=].element[=].target[+].code = #10094
* group[=].element[=].target[=].display = "Dermatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10095
* group[=].element[=].display = "(Pre)malignant skin lesions"
* group[=].element[=].target[+].code = #10095
* group[=].element[=].target[=].display = "(Pre)malignant skin lesions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10096
* group[=].element[=].display = "Acne"
* group[=].element[=].target[+].code = #10096
* group[=].element[=].target[=].display = "Acne"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10097
* group[=].element[=].display = "Allergic skin conditions"
* group[=].element[=].target[+].code = #10097
* group[=].element[=].target[=].display = "Allergic skin conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10098
* group[=].element[=].display = "Dermatological conditions in children"
* group[=].element[=].target[+].code = #10098
* group[=].element[=].target[=].display = "Dermatological conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10099
* group[=].element[=].display = "Eczematous conditions"
* group[=].element[=].target[+].code = #10099
* group[=].element[=].target[=].display = "Eczematous conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10100
* group[=].element[=].display = "Hair and nail disorders"
* group[=].element[=].target[+].code = #10100
* group[=].element[=].target[=].display = "Hair and nail disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10101
* group[=].element[=].display = "Proctology"
* group[=].element[=].target[+].code = #10101
* group[=].element[=].target[=].display = "Proctology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10102
* group[=].element[=].display = "Psoriasis"
* group[=].element[=].target[+].code = #10102
* group[=].element[=].target[=].display = "Psoriasis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10103
* group[=].element[=].display = "STI"
* group[=].element[=].target[+].code = #10103
* group[=].element[=].target[=].display = "STI"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10104
* group[=].element[=].display = "Leg ulcer"
* group[=].element[=].target[+].code = #10104
* group[=].element[=].target[=].display = "Leg ulcer"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10105
* group[=].element[=].display = "Varicose veins"
* group[=].element[=].target[+].code = #10105
* group[=].element[=].target[=].display = "Varicose veins"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10106
* group[=].element[=].display = "Vulvar problems"
* group[=].element[=].target[+].code = #10106
* group[=].element[=].target[=].display = "Vulvar problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10107
* group[=].element[=].display = "Wound problems"
* group[=].element[=].target[+].code = #10107
* group[=].element[=].target[=].display = "Wound problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10108
* group[=].element[=].display = "Warts"
* group[=].element[=].target[+].code = #10108
* group[=].element[=].target[=].display = "Warts"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10109
* group[=].element[=].display = "Other care questions Dermatology"
* group[=].element[=].target[+].code = #10109
* group[=].element[=].target[=].display = "Other care questions Dermatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10110
* group[=].element[=].display = "Geriatrics"
* group[=].element[=].target[+].code = #10110
* group[=].element[=].target[=].display = "Geriatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10111
* group[=].element[=].display = "Delirium"
* group[=].element[=].target[+].code = #10111
* group[=].element[=].target[=].display = "Delirium"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10112
* group[=].element[=].display = "Functional decline"
* group[=].element[=].target[+].code = #10112
* group[=].element[=].target[=].display = "Functional decline"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10113
* group[=].element[=].display = "Behavioural disorders"
* group[=].element[=].target[+].code = #10113
* group[=].element[=].target[=].display = "Behavioural disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10114
* group[=].element[=].display = "Memory disorder / dementia"
* group[=].element[=].target[+].code = #10114
* group[=].element[=].target[=].display = "Memory disorder / dementia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10115
* group[=].element[=].display = "Gait disorders / falls / blackouts / dizziness"
* group[=].element[=].target[+].code = #10115
* group[=].element[=].target[=].display = "Gait disorders / falls / blackouts / dizziness"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10116
* group[=].element[=].display = "Multiple organ disorders"
* group[=].element[=].target[+].code = #10116
* group[=].element[=].target[=].display = "Multiple organ disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10117
* group[=].element[=].display = "Mood symptoms"
* group[=].element[=].target[+].code = #10117
* group[=].element[=].target[=].display = "Mood symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10118
* group[=].element[=].display = "Other care questions Geriatrics"
* group[=].element[=].target[+].code = #10118
* group[=].element[=].target[=].display = "Other care questions Geriatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10119
* group[=].element[=].display = "Gynaecology and obstetrics"
* group[=].element[=].target[+].code = #10119
* group[=].element[=].target[=].display = "Gynaecology and obstetrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10120
* group[=].element[=].display = "Gynaecology"
* group[=].element[=].target[+].code = #10120
* group[=].element[=].target[=].display = "Gynaecology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10121
* group[=].element[=].display = "Abnormal cervical smear"
* group[=].element[=].target[+].code = #10121
* group[=].element[=].target[=].display = "Abnormal cervical smear"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10122
* group[=].element[=].display = "Contraception"
* group[=].element[=].target[+].code = #10122
* group[=].element[=].target[=].display = "Contraception"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10123
* group[=].element[=].display = "Cycle disorder / abnormal vaginal bleeding (post)menopausal"
* group[=].element[=].target[+].code = #10123
* group[=].element[=].target[=].display = "Cycle disorder / abnormal vaginal bleeding (post)menopausal"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10124
* group[=].element[=].display = "Cycle disorder / abnormal vaginal bleeding premenopausal"
* group[=].element[=].target[+].code = #10124
* group[=].element[=].target[=].display = "Cycle disorder / abnormal vaginal bleeding premenopausal"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10125
* group[=].element[=].display = "Vaginal discharge"
* group[=].element[=].target[+].code = #10125
* group[=].element[=].target[=].display = "Vaginal discharge"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10126
* group[=].element[=].display = "Incontinence / prolapse"
* group[=].element[=].target[+].code = #10126
* group[=].element[=].target[=].display = "Incontinence / prolapse"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10127
* group[=].element[=].display = "Infertility / subfertility / desire for children"
* group[=].element[=].target[+].code = #10127
* group[=].element[=].target[=].display = "Infertility / subfertility / desire for children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10128
* group[=].element[=].display = "Lower abdominal pain"
* group[=].element[=].target[+].code = #10128
* group[=].element[=].target[=].display = "Lower abdominal pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10129
* group[=].element[=].display = "Menopausal symptoms"
* group[=].element[=].target[+].code = #10129
* group[=].element[=].target[=].display = "Menopausal symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10130
* group[=].element[=].display = "Palpable abnormality of uterus / adnexa"
* group[=].element[=].target[+].code = #10130
* group[=].element[=].target[=].display = "Palpable abnormality of uterus / adnexa"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10131
* group[=].element[=].display = "PID"
* group[=].element[=].target[+].code = #10131
* group[=].element[=].target[=].display = "PID"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10132
* group[=].element[=].display = "PMS (premenstrual syndrome)"
* group[=].element[=].target[+].code = #10132
* group[=].element[=].target[=].display = "PMS (premenstrual syndrome)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10133
* group[=].element[=].display = "Preconception advice"
* group[=].element[=].target[+].code = #10133
* group[=].element[=].target[=].display = "Preconception advice"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10134
* group[=].element[=].display = "Prenatal diagnostics"
* group[=].element[=].target[+].code = #10134
* group[=].element[=].target[=].display = "Prenatal diagnostics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10135
* group[=].element[=].display = "Sexual dysfunction"
* group[=].element[=].target[+].code = #10135
* group[=].element[=].target[=].display = "Sexual dysfunction"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10136
* group[=].element[=].display = "STI"
* group[=].element[=].target[+].code = #10136
* group[=].element[=].target[=].display = "STI"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10137
* group[=].element[=].display = "Female sterilisation"
* group[=].element[=].target[+].code = #10137
* group[=].element[=].target[=].display = "Female sterilisation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10138
* group[=].element[=].display = "Vulvar problems"
* group[=].element[=].target[+].code = #10138
* group[=].element[=].target[=].display = "Vulvar problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10139
* group[=].element[=].display = "Other care questions Gynaecology"
* group[=].element[=].target[+].code = #10139
* group[=].element[=].target[=].display = "Other care questions Gynaecology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10140
* group[=].element[=].display = "Obstetrics"
* group[=].element[=].target[+].code = #10140
* group[=].element[=].target[=].display = "Obstetrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10141
* group[=].element[=].display = "(Threatened) miscarriage"
* group[=].element[=].target[+].code = #10141
* group[=].element[=].target[=].display = "(Threatened) miscarriage"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10142
* group[=].element[=].display = "(Threatened) post-term pregnancy"
* group[=].element[=].target[+].code = #10142
* group[=].element[=].target[=].display = "(Threatened) post-term pregnancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10143
* group[=].element[=].display = "Complicated medical history / medical indication"
* group[=].element[=].target[+].code = #10143
* group[=].element[=].target[=].display = "Complicated medical history / medical indication"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10144
* group[=].element[=].display = "Complicated obstetric history"
* group[=].element[=].target[+].code = #10144
* group[=].element[=].target[=].display = "Complicated obstetric history"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10145
* group[=].element[=].display = "Bleeding"
* group[=].element[=].target[+].code = #10145
* group[=].element[=].target[=].display = "Bleeding"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10146
* group[=].element[=].display = "Discongruent growth"
* group[=].element[=].target[+].code = #10146
* group[=].element[=].target[=].display = "Discongruent growth"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10147
* group[=].element[=].display = "Threatened preterm birth"
* group[=].element[=].target[+].code = #10147
* group[=].element[=].target[=].display = "Threatened preterm birth"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10148
* group[=].element[=].display = "Hyperemesis"
* group[=].element[=].target[+].code = #10148
* group[=].element[=].target[=].display = "Hyperemesis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10149
* group[=].element[=].display = "Malpresentation"
* group[=].element[=].target[+].code = #10149
* group[=].element[=].target[=].display = "Malpresentation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10150
* group[=].element[=].display = "Multiple pregnancy"
* group[=].element[=].target[+].code = #10150
* group[=].element[=].target[=].display = "Multiple pregnancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10151
* group[=].element[=].display = "Reduced fetal movements"
* group[=].element[=].target[+].code = #10151
* group[=].element[=].target[=].display = "Reduced fetal movements"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10152
* group[=].element[=].display = "Problems during delivery"
* group[=].element[=].target[+].code = #10152
* group[=].element[=].target[=].display = "Problems during delivery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10153
* group[=].element[=].display = "Termination of pregnancy"
* group[=].element[=].target[+].code = #10153
* group[=].element[=].target[=].display = "Termination of pregnancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10154
* group[=].element[=].display = "Other care questions Obstetrics"
* group[=].element[=].target[+].code = #10154
* group[=].element[=].target[=].display = "Other care questions Obstetrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10155
* group[=].element[=].display = "Internal medicine"
* group[=].element[=].target[+].code = #10155
* group[=].element[=].target[=].display = "Internal medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10156
* group[=].element[=].display = "Abdominal complaints"
* group[=].element[=].target[+].code = #10156
* group[=].element[=].target[=].display = "Abdominal complaints"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10157
* group[=].element[=].display = "Chronic fatigue of unknown origin"
* group[=].element[=].target[+].code = #10157
* group[=].element[=].target[=].display = "Chronic fatigue of unknown origin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10158
* group[=].element[=].display = "Endocrine conditions"
* group[=].element[=].target[+].code = #10158
* group[=].element[=].target[=].display = "Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10159
* group[=].element[=].display = "Diabetes mellitus"
* group[=].element[=].target[+].code = #10159
* group[=].element[=].target[=].display = "Diabetes mellitus"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10160
* group[=].element[=].display = "Osteoporosis"
* group[=].element[=].target[+].code = #10160
* group[=].element[=].target[=].display = "Osteoporosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10161
* group[=].element[=].display = "Thyroid disorders"
* group[=].element[=].target[+].code = #10161
* group[=].element[=].target[=].display = "Thyroid disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10162
* group[=].element[=].display = "Other care questions Endocrine conditions"
* group[=].element[=].target[+].code = #10162
* group[=].element[=].target[=].display = "Other care questions Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10163
* group[=].element[=].display = "Weight loss of unknown origin"
* group[=].element[=].target[+].code = #10163
* group[=].element[=].target[=].display = "Weight loss of unknown origin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10164
* group[=].element[=].display = "Haematological conditions"
* group[=].element[=].target[+].code = #10164
* group[=].element[=].target[=].display = "Haematological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10165
* group[=].element[=].display = "Anaemia (excl. iron deficiency anaemia)"
* group[=].element[=].target[+].code = #10165
* group[=].element[=].target[=].display = "Anaemia (excl. iron deficiency anaemia)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10166
* group[=].element[=].display = "Coagulation disorders"
* group[=].element[=].target[+].code = #10166
* group[=].element[=].target[=].display = "Coagulation disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10167
* group[=].element[=].display = "Suspected haematological malignancy"
* group[=].element[=].target[+].code = #10167
* group[=].element[=].target[=].display = "Suspected haematological malignancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10168
* group[=].element[=].display = "Elevated sedimentation rate"
* group[=].element[=].target[+].code = #10168
* group[=].element[=].target[=].display = "Elevated sedimentation rate"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10169
* group[=].element[=].display = "Other care questions Haematological conditions"
* group[=].element[=].target[+].code = #10169
* group[=].element[=].target[=].display = "Other care questions Haematological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10170
* group[=].element[=].display = "Iron deficiency anaemia"
* group[=].element[=].target[+].code = #10170
* group[=].element[=].target[=].display = "Iron deficiency anaemia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10171
* group[=].element[=].display = "Infectious diseases"
* group[=].element[=].target[+].code = #10171
* group[=].element[=].target[=].display = "Infectious diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10172
* group[=].element[=].display = "Fever of unknown origin"
* group[=].element[=].target[+].code = #10172
* group[=].element[=].target[=].display = "Fever of unknown origin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10173
* group[=].element[=].display = "Nephrological conditions"
* group[=].element[=].target[+].code = #10173
* group[=].element[=].target[=].display = "Nephrological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10174
* group[=].element[=].display = "Obesity"
* group[=].element[=].target[+].code = #10174
* group[=].element[=].target[=].display = "Obesity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10175
* group[=].element[=].display = "Vascular conditions"
* group[=].element[=].target[+].code = #10175
* group[=].element[=].target[=].display = "Vascular conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10176
* group[=].element[=].display = "Hypertension"
* group[=].element[=].target[+].code = #10176
* group[=].element[=].target[=].display = "Hypertension"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10177
* group[=].element[=].display = "Thrombosis"
* group[=].element[=].target[+].code = #10177
* group[=].element[=].target[=].display = "Thrombosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10178
* group[=].element[=].display = "Vascular care"
* group[=].element[=].target[+].code = #10178
* group[=].element[=].target[=].display = "Vascular care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10179
* group[=].element[=].display = "Lipid metabolism disorders"
* group[=].element[=].target[+].code = #10179
* group[=].element[=].target[=].display = "Lipid metabolism disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10180
* group[=].element[=].display = "Other care questions Vascular conditions"
* group[=].element[=].target[+].code = #10180
* group[=].element[=].target[=].display = "Other care questions Vascular conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10181
* group[=].element[=].display = "Other care questions Internal medicine"
* group[=].element[=].target[+].code = #10181
* group[=].element[=].target[=].display = "Other care questions Internal medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10182
* group[=].element[=].display = "Paediatrics"
* group[=].element[=].target[+].code = #10182
* group[=].element[=].target[=].display = "Paediatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10183
* group[=].element[=].display = "(Suspected) allergy"
* group[=].element[=].target[+].code = #10183
* group[=].element[=].target[=].display = "(Suspected) allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10184
* group[=].element[=].display = "ADHD"
* group[=].element[=].target[+].code = #10184
* group[=].element[=].target[=].display = "ADHD"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10185
* group[=].element[=].display = "Chronic fatigue / general malaise"
* group[=].element[=].target[+].code = #10185
* group[=].element[=].target[=].display = "Chronic fatigue / general malaise"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10186
* group[=].element[=].display = "Endocrine conditions"
* group[=].element[=].target[+].code = #10186
* group[=].element[=].target[=].display = "Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10187
* group[=].element[=].display = "Growth disorder"
* group[=].element[=].target[+].code = #10187
* group[=].element[=].target[=].display = "Growth disorder"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10188
* group[=].element[=].display = "Puberty"
* group[=].element[=].target[+].code = #10188
* group[=].element[=].target[=].display = "Puberty"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10189
* group[=].element[=].display = "Thyroid disorder"
* group[=].element[=].target[+].code = #10189
* group[=].element[=].target[=].display = "Thyroid disorder"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10190
* group[=].element[=].display = "Other care questions Paediatrics Endocrine conditions"
* group[=].element[=].target[+].code = #10190
* group[=].element[=].target[=].display = "Other care questions Paediatrics Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10191
* group[=].element[=].display = "Gastroenterological conditions"
* group[=].element[=].target[+].code = #10191
* group[=].element[=].target[=].display = "Gastroenterological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10192
* group[=].element[=].display = "Chronic abdominal pain / constipation"
* group[=].element[=].target[+].code = #10192
* group[=].element[=].target[=].display = "Chronic abdominal pain / constipation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10193
* group[=].element[=].display = "Diarrhoea"
* group[=].element[=].target[+].code = #10193
* group[=].element[=].target[=].display = "Diarrhoea"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10194
* group[=].element[=].display = "Feeding problems / food allergy"
* group[=].element[=].target[+].code = #10194
* group[=].element[=].target[=].display = "Feeding problems / food allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10195
* group[=].element[=].display = "Other care questions Paediatrics Gastroenterological conditions"
* group[=].element[=].target[+].code = #10195
* group[=].element[=].target[=].display = "Other care questions Paediatrics Gastroenterological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10196
* group[=].element[=].display = "Neurological conditions"
* group[=].element[=].target[+].code = #10196
* group[=].element[=].target[=].display = "Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10197
* group[=].element[=].display = "Headache"
* group[=].element[=].target[+].code = #10197
* group[=].element[=].target[=].display = "Headache"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10198
* group[=].element[=].display = "Other care questions Paediatrics Neurological conditions"
* group[=].element[=].target[+].code = #10198
* group[=].element[=].target[=].display = "Other care questions Paediatrics Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10199
* group[=].element[=].display = "Overweight / obesity"
* group[=].element[=].target[+].code = #10199
* group[=].element[=].target[=].display = "Overweight / obesity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10200
* group[=].element[=].display = "Respiratory conditions"
* group[=].element[=].target[+].code = #10200
* group[=].element[=].target[=].display = "Respiratory conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10201
* group[=].element[=].display = "Upper airway problems"
* group[=].element[=].target[+].code = #10201
* group[=].element[=].target[=].display = "Upper airway problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10202
* group[=].element[=].display = "Recurrent respiratory tract infections"
* group[=].element[=].target[+].code = #10202
* group[=].element[=].target[=].display = "Recurrent respiratory tract infections"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10203
* group[=].element[=].display = "Suspected asthma"
* group[=].element[=].target[+].code = #10203
* group[=].element[=].target[=].display = "Suspected asthma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10204
* group[=].element[=].display = "Other care questions Paediatrics Respiratory conditions"
* group[=].element[=].target[+].code = #10204
* group[=].element[=].target[=].display = "Other care questions Paediatrics Respiratory conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10205
* group[=].element[=].display = "Murmur / valvular defects"
* group[=].element[=].target[+].code = #10205
* group[=].element[=].target[=].display = "Murmur / valvular defects"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10206
* group[=].element[=].display = "Urological conditions"
* group[=].element[=].target[+].code = #10206
* group[=].element[=].target[=].display = "Urological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10207
* group[=].element[=].display = "Conditions of scrotum / testis / penis"
* group[=].element[=].target[+].code = #10207
* group[=].element[=].target[=].display = "Conditions of scrotum / testis / penis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10208
* group[=].element[=].display = "Incontinence"
* group[=].element[=].target[+].code = #10208
* group[=].element[=].target[=].display = "Incontinence"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10209
* group[=].element[=].display = "Urinary tract infection"
* group[=].element[=].target[+].code = #10209
* group[=].element[=].target[=].display = "Urinary tract infection"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10210
* group[=].element[=].display = "Other care questions Paediatrics Urological conditions"
* group[=].element[=].target[+].code = #10210
* group[=].element[=].target[=].display = "Other care questions Paediatrics Urological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10211
* group[=].element[=].display = "Other care questions Paediatrics"
* group[=].element[=].target[+].code = #10211
* group[=].element[=].target[=].display = "Other care questions Paediatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10212
* group[=].element[=].display = "Clinical genetics"
* group[=].element[=].target[+].code = #10212
* group[=].element[=].target[=].display = "Clinical genetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10213
* group[=].element[=].display = "Congenital abnormalities and/or intellectual disability"
* group[=].element[=].target[+].code = #10213
* group[=].element[=].target[=].display = "Congenital abnormalities and/or intellectual disability"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10214
* group[=].element[=].display = "Cardiogenetics"
* group[=].element[=].target[+].code = #10214
* group[=].element[=].target[=].display = "Cardiogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10215
* group[=].element[=].display = "Neurogenetics"
* group[=].element[=].target[+].code = #10215
* group[=].element[=].target[=].display = "Neurogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10216
* group[=].element[=].display = "Oncogenetics"
* group[=].element[=].target[+].code = #10216
* group[=].element[=].target[=].display = "Oncogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10217
* group[=].element[=].display = "Prenatal diagnostics and preconception advice"
* group[=].element[=].target[+].code = #10217
* group[=].element[=].target[=].display = "Prenatal diagnostics and preconception advice"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10218
* group[=].element[=].display = "Skeletal and connective tissue disorders"
* group[=].element[=].target[+].code = #10218
* group[=].element[=].target[=].display = "Skeletal and connective tissue disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10219
* group[=].element[=].display = "Other care questions Clinical genetics"
* group[=].element[=].target[+].code = #10219
* group[=].element[=].target[=].display = "Other care questions Clinical genetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10220
* group[=].element[=].display = "Otorhinolaryngology"
* group[=].element[=].target[+].code = #10220
* group[=].element[=].target[=].display = "Otorhinolaryngology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10221
* group[=].element[=].display = "Allergy / hyperreactivity of upper airways"
* group[=].element[=].target[+].code = #10221
* group[=].element[=].target[=].display = "Allergy / hyperreactivity of upper airways"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10222
* group[=].element[=].display = "Dizziness"
* group[=].element[=].target[+].code = #10222
* group[=].element[=].target[=].display = "Dizziness"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10223
* group[=].element[=].display = "Epistaxis"
* group[=].element[=].target[+].code = #10223
* group[=].element[=].target[=].display = "Epistaxis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10224
* group[=].element[=].display = "Infections / inflammations"
* group[=].element[=].target[+].code = #10224
* group[=].element[=].target[=].display = "Infections / inflammations"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10225
* group[=].element[=].display = "ENT conditions in children"
* group[=].element[=].target[+].code = #10225
* group[=].element[=].target[=].display = "ENT conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10226
* group[=].element[=].display = "Tinnitus"
* group[=].element[=].target[+].code = #10226
* group[=].element[=].target[=].display = "Tinnitus"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10227
* group[=].element[=].display = "Nasal passage disorders"
* group[=].element[=].target[+].code = #10227
* group[=].element[=].target[=].display = "Nasal passage disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10228
* group[=].element[=].display = "Smell / taste disorders"
* group[=].element[=].target[+].code = #10228
* group[=].element[=].target[=].display = "Smell / taste disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10229
* group[=].element[=].display = "Swallowing / globus complaints"
* group[=].element[=].target[+].code = #10229
* group[=].element[=].target[=].display = "Swallowing / globus complaints"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10230
* group[=].element[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[+].code = #10230
* group[=].element[=].target[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10231
* group[=].element[=].display = "Salivary gland disorders"
* group[=].element[=].target[+].code = #10231
* group[=].element[=].target[=].display = "Salivary gland disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10232
* group[=].element[=].display = "Voice complaints and/or language development disorders"
* group[=].element[=].target[+].code = #10232
* group[=].element[=].target[=].display = "Voice complaints and/or language development disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10233
* group[=].element[=].display = "Trauma"
* group[=].element[=].target[+].code = #10233
* group[=].element[=].target[=].display = "Trauma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10234
* group[=].element[=].display = "Suspected malignancy"
* group[=].element[=].target[+].code = #10234
* group[=].element[=].target[=].display = "Suspected malignancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10235
* group[=].element[=].display = "Reduced hearing function"
* group[=].element[=].target[+].code = #10235
* group[=].element[=].target[=].display = "Reduced hearing function"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10236
* group[=].element[=].display = "Swellings head and neck"
* group[=].element[=].target[+].code = #10236
* group[=].element[=].target[=].display = "Swellings head and neck"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10237
* group[=].element[=].display = "Other care questions Otorhinolaryngology"
* group[=].element[=].target[+].code = #10237
* group[=].element[=].target[=].display = "Other care questions Otorhinolaryngology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10238
* group[=].element[=].display = "Respiratory medicine"
* group[=].element[=].target[+].code = #10238
* group[=].element[=].target[=].display = "Respiratory medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10239
* group[=].element[=].display = "Asthma"
* group[=].element[=].target[+].code = #10239
* group[=].element[=].target[=].display = "Asthma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10240
* group[=].element[=].display = "COPD"
* group[=].element[=].target[+].code = #10240
* group[=].element[=].target[=].display = "COPD"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10241
* group[=].element[=].display = "Dyspnoea of unknown origin"
* group[=].element[=].target[+].code = #10241
* group[=].element[=].target[=].display = "Dyspnoea of unknown origin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10242
* group[=].element[=].display = "Cough of unknown origin"
* group[=].element[=].target[+].code = #10242
* group[=].element[=].target[=].display = "Cough of unknown origin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10243
* group[=].element[=].display = "Lower respiratory tract infection"
* group[=].element[=].target[+].code = #10243
* group[=].element[=].target[=].display = "Lower respiratory tract infection"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10244
* group[=].element[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[+].code = #10244
* group[=].element[=].target[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10245
* group[=].element[=].display = "Smoking cessation"
* group[=].element[=].target[+].code = #10245
* group[=].element[=].target[=].display = "Smoking cessation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10246
* group[=].element[=].display = "Suspected malignancy / haemoptysis"
* group[=].element[=].target[+].code = #10246
* group[=].element[=].target[=].display = "Suspected malignancy / haemoptysis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10247
* group[=].element[=].display = "Other care questions Respiratory medicine"
* group[=].element[=].target[+].code = #10247
* group[=].element[=].target[=].display = "Other care questions Respiratory medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10248
* group[=].element[=].display = "Gastroenterology and hepatology"
* group[=].element[=].target[+].code = #10248
* group[=].element[=].target[=].display = "Gastroenterology and hepatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10249
* group[=].element[=].display = "(Suspected) hereditary bowel diseases"
* group[=].element[=].target[+].code = #10249
* group[=].element[=].target[=].display = "(Suspected) hereditary bowel diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10250
* group[=].element[=].display = "Anorexia / weight loss"
* group[=].element[=].target[+].code = #10250
* group[=].element[=].target[=].display = "Anorexia / weight loss"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10251
* group[=].element[=].display = "Abdominal pain"
* group[=].element[=].target[+].code = #10251
* group[=].element[=].target[=].display = "Abdominal pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10252
* group[=].element[=].display = "Cholestasis"
* group[=].element[=].target[+].code = #10252
* group[=].element[=].target[=].display = "Cholestasis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10253
* group[=].element[=].display = "Chronic diarrhoea"
* group[=].element[=].target[+].code = #10253
* group[=].element[=].target[=].display = "Chronic diarrhoea"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10254
* group[=].element[=].display = "Dysphagia"
* group[=].element[=].target[+].code = #10254
* group[=].element[=].target[=].display = "Dysphagia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10255
* group[=].element[=].display = "Focal liver lesion on ultrasound"
* group[=].element[=].target[+].code = #10255
* group[=].element[=].target[=].display = "Focal liver lesion on ultrasound"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10256
* group[=].element[=].display = "Iron deficiency anaemia"
* group[=].element[=].target[+].code = #10256
* group[=].element[=].target[=].display = "Iron deficiency anaemia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10257
* group[=].element[=].display = "Faecal incontinence"
* group[=].element[=].target[+].code = #10257
* group[=].element[=].target[=].display = "Faecal incontinence"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10258
* group[=].element[=].display = "Liver function disorders"
* group[=].element[=].target[+].code = #10258
* group[=].element[=].target[=].display = "Liver function disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10259
* group[=].element[=].display = "Rectal bleeding"
* group[=].element[=].target[+].code = #10259
* group[=].element[=].target[=].display = "Rectal bleeding"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10260
* group[=].element[=].display = "Reflux / dyspepsia / upper abdominal pain"
* group[=].element[=].target[+].code = #10260
* group[=].element[=].target[=].display = "Reflux / dyspepsia / upper abdominal pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10261
* group[=].element[=].display = "Other care questions Gastroenterology and hepatology"
* group[=].element[=].target[+].code = #10261
* group[=].element[=].target[=].display = "Other care questions Gastroenterology and hepatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10262
* group[=].element[=].display = "Oral, maxillofacial and facial surgery"
* group[=].element[=].target[+].code = #10262
* group[=].element[=].target[=].display = "Oral, maxillofacial and facial surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10263
* group[=].element[=].display = "Disorders of oral mucosa / head and neck skin"
* group[=].element[=].target[+].code = #10263
* group[=].element[=].target[=].display = "Disorders of oral mucosa / head and neck skin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10264
* group[=].element[=].display = "Dental (prosthesis) problems"
* group[=].element[=].target[+].code = #10264
* group[=].element[=].target[=].display = "Dental (prosthesis) problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10265
* group[=].element[=].display = "Temporomandibular joint disorders"
* group[=].element[=].target[+].code = #10265
* group[=].element[=].target[=].display = "Temporomandibular joint disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10266
* group[=].element[=].display = "Oral and maxillofacial conditions in children"
* group[=].element[=].target[+].code = #10266
* group[=].element[=].target[=].display = "Oral and maxillofacial conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10267
* group[=].element[=].display = "Inflammations of mouth / head and neck"
* group[=].element[=].target[+].code = #10267
* group[=].element[=].target[=].display = "Inflammations of mouth / head and neck"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10268
* group[=].element[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[+].code = #10268
* group[=].element[=].target[=].display = "Snoring complaints / sleep apnoea (OSAS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10269
* group[=].element[=].display = "Salivary gland disorders"
* group[=].element[=].target[+].code = #10269
* group[=].element[=].target[=].display = "Salivary gland disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10270
* group[=].element[=].display = "Facial trauma pathology"
* group[=].element[=].target[+].code = #10270
* group[=].element[=].target[=].display = "Facial trauma pathology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10271
* group[=].element[=].display = "Facial shape abnormalities"
* group[=].element[=].target[+].code = #10271
* group[=].element[=].target[=].display = "Facial shape abnormalities"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10272
* group[=].element[=].display = "Skeletal"
* group[=].element[=].target[+].code = #10272
* group[=].element[=].target[=].display = "Skeletal"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10273
* group[=].element[=].display = "Soft tissue"
* group[=].element[=].target[+].code = #10273
* group[=].element[=].target[=].display = "Soft tissue"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10274
* group[=].element[=].display = "Swellings head and neck"
* group[=].element[=].target[+].code = #10274
* group[=].element[=].target[=].display = "Swellings head and neck"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10275
* group[=].element[=].display = "Other care questions Oral, maxillofacial and facial surgery"
* group[=].element[=].target[+].code = #10275
* group[=].element[=].target[=].display = "Other care questions Oral, maxillofacial and facial surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10276
* group[=].element[=].display = "Neurology - neurosurgery"
* group[=].element[=].target[+].code = #10276
* group[=].element[=].target[=].display = "Neurology - neurosurgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10277
* group[=].element[=].display = "Movement disorder (incl. parkinsonism)"
* group[=].element[=].target[+].code = #10277
* group[=].element[=].target[=].display = "Movement disorder (incl. parkinsonism)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10278
* group[=].element[=].display = "Carpal tunnel syndrome"
* group[=].element[=].target[+].code = #10278
* group[=].element[=].target[=].display = "Carpal tunnel syndrome"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10279
* group[=].element[=].display = "Cerebrovascular conditions"
* group[=].element[=].target[+].code = #10279
* group[=].element[=].target[=].display = "Cerebrovascular conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10280
* group[=].element[=].display = "Dizziness"
* group[=].element[=].target[+].code = #10280
* group[=].element[=].target[=].display = "Dizziness"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10281
* group[=].element[=].display = "Epilepsy"
* group[=].element[=].target[+].code = #10281
* group[=].element[=].target[=].display = "Epilepsy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10282
* group[=].element[=].display = "Fainting"
* group[=].element[=].target[+].code = #10282
* group[=].element[=].target[=].display = "Fainting"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10283
* group[=].element[=].display = "Memory disorder / dementia"
* group[=].element[=].target[+].code = #10283
* group[=].element[=].target[=].display = "Memory disorder / dementia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10284
* group[=].element[=].display = "Headache"
* group[=].element[=].target[+].code = #10284
* group[=].element[=].target[=].display = "Headache"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10285
* group[=].element[=].display = "Lower back complaints (excl. LRS)"
* group[=].element[=].target[+].code = #10285
* group[=].element[=].target[=].display = "Lower back complaints (excl. LRS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10286
* group[=].element[=].display = "Peripheral pain syndromes excl. CTS"
* group[=].element[=].target[+].code = #10286
* group[=].element[=].target[=].display = "Peripheral pain syndromes excl. CTS"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10287
* group[=].element[=].display = "Radicular syndrome"
* group[=].element[=].target[+].code = #10287
* group[=].element[=].target[=].display = "Radicular syndrome"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10288
* group[=].element[=].display = "Sensory disorder (polyneuropathy)"
* group[=].element[=].target[+].code = #10288
* group[=].element[=].target[=].display = "Sensory disorder (polyneuropathy)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10289
* group[=].element[=].display = "Sleep disorders"
* group[=].element[=].target[+].code = #10289
* group[=].element[=].target[=].display = "Sleep disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10290
* group[=].element[=].display = "Suspected malignancy"
* group[=].element[=].target[+].code = #10290
* group[=].element[=].target[=].display = "Suspected malignancy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10291
* group[=].element[=].display = "Other care questions Neurology - neurosurgery"
* group[=].element[=].target[+].code = #10291
* group[=].element[=].target[=].display = "Other care questions Neurology - neurosurgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10292
* group[=].element[=].display = "Ophthalmology"
* group[=].element[=].target[+].code = #10292
* group[=].element[=].target[=].display = "Ophthalmology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10293
* group[=].element[=].display = "Cataract"
* group[=].element[=].target[+].code = #10293
* group[=].element[=].target[=].display = "Cataract"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10294
* group[=].element[=].display = "Contact lens problems"
* group[=].element[=].target[+].code = #10294
* group[=].element[=].target[=].display = "Contact lens problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10295
* group[=].element[=].display = "Diabetes-related"
* group[=].element[=].target[+].code = #10295
* group[=].element[=].target[=].display = "Diabetes-related"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10296
* group[=].element[=].display = "Glaucoma"
* group[=].element[=].target[+].code = #10296
* group[=].element[=].target[=].display = "Glaucoma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10297
* group[=].element[=].display = "Minor procedure ophthalmology"
* group[=].element[=].target[+].code = #10297
* group[=].element[=].target[=].display = "Minor procedure ophthalmology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10298
* group[=].element[=].display = "Ophthalmic conditions in children"
* group[=].element[=].target[+].code = #10298
* group[=].element[=].target[=].display = "Ophthalmic conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10299
* group[=].element[=].display = "Eyelid disorders / trauma to eye(lids)"
* group[=].element[=].target[+].code = #10299
* group[=].element[=].target[=].display = "Eyelid disorders / trauma to eye(lids)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10300
* group[=].element[=].display = "Red eye / red eyes"
* group[=].element[=].target[+].code = #10300
* group[=].element[=].target[=].display = "Red eye / red eyes"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10301
* group[=].element[=].display = "Strabismus and/or amblyopia"
* group[=].element[=].target[+].code = #10301
* group[=].element[=].target[=].display = "Strabismus and/or amblyopia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10302
* group[=].element[=].display = "Reduced vision / refractive errors"
* group[=].element[=].target[+].code = #10302
* group[=].element[=].target[=].display = "Reduced vision / refractive errors"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10303
* group[=].element[=].display = "Floaters / flashes"
* group[=].element[=].target[+].code = #10303
* group[=].element[=].target[=].display = "Floaters / flashes"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10304
* group[=].element[=].display = "Other care questions Ophthalmology"
* group[=].element[=].target[+].code = #10304
* group[=].element[=].target[=].display = "Other care questions Ophthalmology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10305
* group[=].element[=].display = "Orthopaedics"
* group[=].element[=].target[+].code = #10305
* group[=].element[=].target[=].display = "Orthopaedics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10306
* group[=].element[=].display = "Joint conditions"
* group[=].element[=].target[+].code = #10306
* group[=].element[=].target[=].display = "Joint conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10307
* group[=].element[=].display = "Pelvis / hip / thigh"
* group[=].element[=].target[+].code = #10307
* group[=].element[=].target[=].display = "Pelvis / hip / thigh"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10308
* group[=].element[=].display = "Elbow"
* group[=].element[=].target[+].code = #10308
* group[=].element[=].target[=].display = "Elbow"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10309
* group[=].element[=].display = "Ankle / foot"
* group[=].element[=].target[+].code = #10309
* group[=].element[=].target[=].display = "Ankle / foot"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10310
* group[=].element[=].display = "Knee"
* group[=].element[=].target[+].code = #10310
* group[=].element[=].target[=].display = "Knee"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10311
* group[=].element[=].display = "Lower back / sacrum"
* group[=].element[=].target[+].code = #10311
* group[=].element[=].target[=].display = "Lower back / sacrum"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10312
* group[=].element[=].display = "Neck"
* group[=].element[=].target[+].code = #10312
* group[=].element[=].target[=].display = "Neck"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10313
* group[=].element[=].display = "Wrist / hand"
* group[=].element[=].target[+].code = #10313
* group[=].element[=].target[=].display = "Wrist / hand"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10314
* group[=].element[=].display = "Shoulder"
* group[=].element[=].target[+].code = #10314
* group[=].element[=].target[=].display = "Shoulder"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10315
* group[=].element[=].display = "Thoracic spine"
* group[=].element[=].target[+].code = #10315
* group[=].element[=].target[=].display = "Thoracic spine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10316
* group[=].element[=].display = "Other care questions Joint conditions"
* group[=].element[=].target[+].code = #10316
* group[=].element[=].target[=].display = "Other care questions Joint conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10317
* group[=].element[=].display = "Minor procedure orthopaedics"
* group[=].element[=].target[+].code = #10317
* group[=].element[=].target[=].display = "Minor procedure orthopaedics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10318
* group[=].element[=].display = "Orthopaedic conditions in children"
* group[=].element[=].target[+].code = #10318
* group[=].element[=].target[=].display = "Orthopaedic conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10319
* group[=].element[=].display = "Limping child"
* group[=].element[=].target[+].code = #10319
* group[=].element[=].target[=].display = "Limping child"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10320
* group[=].element[=].display = "Scoliosis"
* group[=].element[=].target[+].code = #10320
* group[=].element[=].target[=].display = "Scoliosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10321
* group[=].element[=].display = "Suspected hip dysplasia"
* group[=].element[=].target[+].code = #10321
* group[=].element[=].target[=].display = "Suspected hip dysplasia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10322
* group[=].element[=].display = "Other care questions Orthopaedic conditions in children"
* group[=].element[=].target[+].code = #10322
* group[=].element[=].target[=].display = "Other care questions Orthopaedic conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10323
* group[=].element[=].display = "Traumatology"
* group[=].element[=].target[+].code = #10323
* group[=].element[=].target[=].display = "Traumatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10324
* group[=].element[=].display = "Other care questions Orthopaedics"
* group[=].element[=].target[+].code = #10324
* group[=].element[=].target[=].display = "Other care questions Orthopaedics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10325
* group[=].element[=].display = "Plastic surgery"
* group[=].element[=].target[+].code = #10325
* group[=].element[=].target[=].display = "Plastic surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10326
* group[=].element[=].display = "Face"
* group[=].element[=].target[+].code = #10326
* group[=].element[=].target[=].display = "Face"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10327
* group[=].element[=].display = "Eyelids"
* group[=].element[=].target[+].code = #10327
* group[=].element[=].target[=].display = "Eyelids"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10328
* group[=].element[=].display = "Ears"
* group[=].element[=].target[+].code = #10328
* group[=].element[=].target[=].display = "Ears"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10329
* group[=].element[=].display = "Other care questions Plastic surgery face"
* group[=].element[=].target[+].code = #10329
* group[=].element[=].target[=].display = "Other care questions Plastic surgery face"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10330
* group[=].element[=].display = "Abdomen"
* group[=].element[=].target[+].code = #10330
* group[=].element[=].target[=].display = "Abdomen"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10331
* group[=].element[=].display = "Hand / wrist"
* group[=].element[=].target[+].code = #10331
* group[=].element[=].target[=].display = "Hand / wrist"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10332
* group[=].element[=].display = "(Post-)trauma"
* group[=].element[=].target[+].code = #10332
* group[=].element[=].target[=].display = "(Post-)trauma"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10333
* group[=].element[=].display = "Carpal Tunnel Syndrome (CTS)"
* group[=].element[=].target[+].code = #10333
* group[=].element[=].target[=].display = "Carpal Tunnel Syndrome (CTS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10334
* group[=].element[=].display = "Dupuytren"
* group[=].element[=].target[+].code = #10334
* group[=].element[=].target[=].display = "Dupuytren"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10335
* group[=].element[=].display = "Ganglion"
* group[=].element[=].target[+].code = #10335
* group[=].element[=].target[=].display = "Ganglion"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10336
* group[=].element[=].display = "Joints and ligaments"
* group[=].element[=].target[+].code = #10336
* group[=].element[=].target[=].display = "Joints and ligaments"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10337
* group[=].element[=].display = "Trigger finger (TVS)"
* group[=].element[=].target[+].code = #10337
* group[=].element[=].target[=].display = "Trigger finger (TVS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10338
* group[=].element[=].display = "Other care questions Plastic surgery hand / wrist"
* group[=].element[=].target[+].code = #10338
* group[=].element[=].target[=].display = "Other care questions Plastic surgery hand / wrist"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10339
* group[=].element[=].display = "Skin"
* group[=].element[=].target[+].code = #10339
* group[=].element[=].target[=].display = "Skin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10340
* group[=].element[=].display = "Skin lesions (benign / malignant)"
* group[=].element[=].target[+].code = #10340
* group[=].element[=].target[=].display = "Skin lesions (benign / malignant)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10341
* group[=].element[=].display = "Scars"
* group[=].element[=].target[+].code = #10341
* group[=].element[=].target[=].display = "Scars"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10342
* group[=].element[=].display = "Excess skin"
* group[=].element[=].target[+].code = #10342
* group[=].element[=].target[=].display = "Excess skin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10343
* group[=].element[=].display = "Wound"
* group[=].element[=].target[+].code = #10343
* group[=].element[=].target[=].display = "Wound"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10344
* group[=].element[=].display = "Other care questions Plastic surgery skin"
* group[=].element[=].target[+].code = #10344
* group[=].element[=].target[=].display = "Other care questions Plastic surgery skin"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10345
* group[=].element[=].display = "Breasts"
* group[=].element[=].target[+].code = #10345
* group[=].element[=].target[=].display = "Breasts"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10346
* group[=].element[=].display = "Breast augmentation / reduction"
* group[=].element[=].target[+].code = #10346
* group[=].element[=].target[=].display = "Breast augmentation / reduction"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10347
* group[=].element[=].display = "Prosthesis problems"
* group[=].element[=].target[+].code = #10347
* group[=].element[=].target[=].display = "Prosthesis problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10348
* group[=].element[=].display = "Other care questions Plastic surgery breasts"
* group[=].element[=].target[+].code = #10348
* group[=].element[=].target[=].display = "Other care questions Plastic surgery breasts"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10349
* group[=].element[=].display = "Other care questions Plastic surgery"
* group[=].element[=].target[+].code = #10349
* group[=].element[=].target[=].display = "Other care questions Plastic surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10350
* group[=].element[=].display = "Radiotherapy"
* group[=].element[=].target[+].code = #10350
* group[=].element[=].target[=].display = "Radiotherapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10351
* group[=].element[=].display = "Rheumatology"
* group[=].element[=].target[+].code = #10351
* group[=].element[=].target[=].display = "Rheumatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10352
* group[=].element[=].display = "Arthritides"
* group[=].element[=].target[+].code = #10352
* group[=].element[=].target[=].display = "Arthritides"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10353
* group[=].element[=].display = "Degenerative conditions"
* group[=].element[=].target[+].code = #10353
* group[=].element[=].target[=].display = "Degenerative conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10354
* group[=].element[=].display = "Inflammatory back conditions"
* group[=].element[=].target[+].code = #10354
* group[=].element[=].target[=].display = "Inflammatory back conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10355
* group[=].element[=].display = "Osteoporosis / bone diseases"
* group[=].element[=].target[+].code = #10355
* group[=].element[=].target[=].display = "Osteoporosis / bone diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10356
* group[=].element[=].display = "Rheumatological conditions in children"
* group[=].element[=].target[+].code = #10356
* group[=].element[=].target[=].display = "Rheumatological conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10357
* group[=].element[=].display = "Systemic conditions"
* group[=].element[=].target[+].code = #10357
* group[=].element[=].target[=].display = "Systemic conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10358
* group[=].element[=].display = "Soft tissue conditions"
* group[=].element[=].target[+].code = #10358
* group[=].element[=].target[=].display = "Soft tissue conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10359
* group[=].element[=].display = "Other care questions Rheumatology"
* group[=].element[=].target[+].code = #10359
* group[=].element[=].target[=].display = "Other care questions Rheumatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10360
* group[=].element[=].display = "Rehabilitation medicine"
* group[=].element[=].target[+].code = #10360
* group[=].element[=].target[=].display = "Rehabilitation medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10361
* group[=].element[=].display = "Musculoskeletal system"
* group[=].element[=].target[+].code = #10361
* group[=].element[=].target[=].display = "Musculoskeletal system"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10362
* group[=].element[=].display = "Upper extremities"
* group[=].element[=].target[+].code = #10362
* group[=].element[=].target[=].display = "Upper extremities"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10363
* group[=].element[=].display = "Lower extremities"
* group[=].element[=].target[+].code = #10363
* group[=].element[=].target[=].display = "Lower extremities"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10364
* group[=].element[=].display = "Spine / trunk"
* group[=].element[=].target[+].code = #10364
* group[=].element[=].target[=].display = "Spine / trunk"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10365
* group[=].element[=].display = "Other care questions Musculoskeletal system"
* group[=].element[=].target[+].code = #10365
* group[=].element[=].target[=].display = "Other care questions Musculoskeletal system"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10366
* group[=].element[=].display = "Chronic pain"
* group[=].element[=].target[+].code = #10366
* group[=].element[=].target[=].display = "Chronic pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10367
* group[=].element[=].display = "Paediatric rehabilitation"
* group[=].element[=].target[+].code = #10367
* group[=].element[=].target[=].display = "Paediatric rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10368
* group[=].element[=].display = "Neurological conditions"
* group[=].element[=].target[+].code = #10368
* group[=].element[=].target[=].display = "Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10369
* group[=].element[=].display = "Brain"
* group[=].element[=].target[+].code = #10369
* group[=].element[=].target[=].display = "Brain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10370
* group[=].element[=].display = "Peripheral nerves"
* group[=].element[=].target[+].code = #10370
* group[=].element[=].target[=].display = "Peripheral nerves"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10371
* group[=].element[=].display = "Spinal cord"
* group[=].element[=].target[+].code = #10371
* group[=].element[=].target[=].display = "Spinal cord"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10372
* group[=].element[=].display = "Other care questions Neurological conditions"
* group[=].element[=].target[+].code = #10372
* group[=].element[=].target[=].display = "Other care questions Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10373
* group[=].element[=].display = "Other care questions Rehabilitation medicine"
* group[=].element[=].target[+].code = #10373
* group[=].element[=].target[=].display = "Other care questions Rehabilitation medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10374
* group[=].element[=].display = "Geriatric medicine speciality"
* group[=].element[=].target[+].code = #10374
* group[=].element[=].target[=].display = "Geriatric medicine speciality"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10375
* group[=].element[=].display = "Geriatric medicine speciality"
* group[=].element[=].target[+].code = #10374
* group[=].element[=].target[=].display = "Geriatric medicine speciality"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10376
* group[=].element[=].display = "Sports medicine"
* group[=].element[=].target[+].code = #10376
* group[=].element[=].target[=].display = "Sports medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10377
* group[=].element[=].display = "Conditions of the musculoskeletal system"
* group[=].element[=].target[+].code = #10377
* group[=].element[=].target[=].display = "Conditions of the musculoskeletal system"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10378
* group[=].element[=].display = "Preventive sports medical examination"
* group[=].element[=].target[+].code = #10378
* group[=].element[=].target[=].display = "Preventive sports medical examination"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10379
* group[=].element[=].display = "Rehabilitation of sports injuries"
* group[=].element[=].target[+].code = #10379
* group[=].element[=].target[=].display = "Rehabilitation of sports injuries"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10380
* group[=].element[=].display = "Sports medical guidance"
* group[=].element[=].target[+].code = #10380
* group[=].element[=].target[=].display = "Sports medical guidance"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10381
* group[=].element[=].display = "Reduced exercise tolerance"
* group[=].element[=].target[+].code = #10381
* group[=].element[=].target[=].display = "Reduced exercise tolerance"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10382
* group[=].element[=].display = "Cardiac"
* group[=].element[=].target[+].code = #10382
* group[=].element[=].target[=].display = "Cardiac"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10383
* group[=].element[=].display = "Pulmonary"
* group[=].element[=].target[+].code = #10383
* group[=].element[=].target[=].display = "Pulmonary"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10384
* group[=].element[=].display = "Other care questions Sports medicine reduced exercise tolerance"
* group[=].element[=].target[+].code = #10384
* group[=].element[=].target[=].display = "Other care questions Sports medicine reduced exercise tolerance"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10385
* group[=].element[=].display = "Other care questions Sports medicine"
* group[=].element[=].target[+].code = #10385
* group[=].element[=].target[=].display = "Other care questions Sports medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10386
* group[=].element[=].display = "Urology"
* group[=].element[=].target[+].code = #10386
* group[=].element[=].target[=].display = "Urology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10387
* group[=].element[=].display = "Conditions of scrotum / testis"
* group[=].element[=].target[+].code = #10387
* group[=].element[=].target[=].display = "Conditions of scrotum / testis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10388
* group[=].element[=].display = "Haematuria"
* group[=].element[=].target[+].code = #10388
* group[=].element[=].target[=].display = "Haematuria"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10389
* group[=].element[=].display = "Incontinence / prolapse"
* group[=].element[=].target[+].code = #10389
* group[=].element[=].target[=].display = "Incontinence / prolapse"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10390
* group[=].element[=].display = "Male infertility"
* group[=].element[=].target[+].code = #10390
* group[=].element[=].target[=].display = "Male infertility"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10391
* group[=].element[=].display = "Colic / urolithiasis"
* group[=].element[=].target[+].code = #10391
* group[=].element[=].target[=].display = "Colic / urolithiasis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10392
* group[=].element[=].display = "Lower Urinary Tract Symptoms (LUTS)"
* group[=].element[=].target[+].code = #10392
* group[=].element[=].target[=].display = "Lower Urinary Tract Symptoms (LUTS)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10393
* group[=].element[=].display = "Male sexual dysfunction / impotence"
* group[=].element[=].target[+].code = #10393
* group[=].element[=].target[=].display = "Male sexual dysfunction / impotence"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10394
* group[=].element[=].display = "Male sterilisation"
* group[=].element[=].target[+].code = #10394
* group[=].element[=].target[=].display = "Male sterilisation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10395
* group[=].element[=].display = "Urinary tract infection"
* group[=].element[=].target[+].code = #10395
* group[=].element[=].target[=].display = "Urinary tract infection"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10396
* group[=].element[=].display = "Male"
* group[=].element[=].target[+].code = #10396
* group[=].element[=].target[=].display = "Male"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10397
* group[=].element[=].display = "Female"
* group[=].element[=].target[+].code = #10397
* group[=].element[=].target[=].display = "Female"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10398
* group[=].element[=].display = "Urological conditions in children"
* group[=].element[=].target[+].code = #10398
* group[=].element[=].target[=].display = "Urological conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10399
* group[=].element[=].display = "Elevated PSA"
* group[=].element[=].target[+].code = #10399
* group[=].element[=].target[=].display = "Elevated PSA"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10400
* group[=].element[=].display = "Care question penis"
* group[=].element[=].target[+].code = #10400
* group[=].element[=].target[=].display = "Care question penis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10401
* group[=].element[=].display = "Other care questions Urology"
* group[=].element[=].target[+].code = #10401
* group[=].element[=].target[=].display = "Other care questions Urology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10402
* group[=].element[=].display = "Residential care & housing"
* group[=].element[=].target[+].code = #10402
* group[=].element[=].target[=].display = "Residential care & housing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10403
* group[=].element[=].display = "Day treatment"
* group[=].element[=].target[+].code = #10403
* group[=].element[=].target[=].display = "Day treatment"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10404
* group[=].element[=].display = "Short-term stay"
* group[=].element[=].target[+].code = #10404
* group[=].element[=].target[=].display = "Short-term stay"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10405
* group[=].element[=].display = "Long-term stay"
* group[=].element[=].target[+].code = #10405
* group[=].element[=].target[=].display = "Long-term stay"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10406
* group[=].element[=].display = "Other care questions Residential care & housing"
* group[=].element[=].target[+].code = #10406
* group[=].element[=].target[=].display = "Other care questions Residential care & housing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10407
* group[=].element[=].display = "Nursing, personal care & home care"
* group[=].element[=].target[+].code = #10407
* group[=].element[=].target[=].display = "Nursing, personal care & home care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10408
* group[=].element[=].display = "Complex health problems"
* group[=].element[=].target[+].code = #10408
* group[=].element[=].target[=].display = "Complex health problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10409
* group[=].element[=].display = "Palliative care"
* group[=].element[=].target[+].code = #10493
* group[=].element[=].target[=].display = "10VV: Protected stay with intensive palliative terminal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10410
* group[=].element[=].display = "Personal care"
* group[=].element[=].target[+].code = #10410
* group[=].element[=].target[=].display = "Personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10411
* group[=].element[=].display = "Specialist nursing"
* group[=].element[=].target[+].code = #10411
* group[=].element[=].target[=].display = "Specialist nursing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10412
* group[=].element[=].display = "Nursing"
* group[=].element[=].target[+].code = #10412
* group[=].element[=].target[=].display = "Nursing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10413
* group[=].element[=].display = "Other care questions Nursing & personal care"
* group[=].element[=].target[+].code = #10413
* group[=].element[=].target[=].display = "Other care questions Nursing & personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10414
* group[=].element[=].display = "Well-being"
* group[=].element[=].target[+].code = #10414
* group[=].element[=].target[=].display = "Well-being"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10415
* group[=].element[=].display = "Asthma / COPD"
* group[=].element[=].target[+].code = #10415
* group[=].element[=].target[=].display = "Asthma / COPD"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10416
* group[=].element[=].display = "Dementia"
* group[=].element[=].target[+].code = #10416
* group[=].element[=].target[=].display = "Dementia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10417
* group[=].element[=].display = "Diabetes mellitus"
* group[=].element[=].target[+].code = #10417
* group[=].element[=].target[=].display = "Diabetes mellitus"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10418
* group[=].element[=].display = "Dizziness"
* group[=].element[=].target[+].code = #10418
* group[=].element[=].target[=].display = "Dizziness"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10419
* group[=].element[=].display = "Cardiovascular diseases / CVRM"
* group[=].element[=].target[+].code = #10419
* group[=].element[=].target[=].display = "Cardiovascular diseases / CVRM"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10420
* group[=].element[=].display = "Incontinence"
* group[=].element[=].target[+].code = #10420
* group[=].element[=].target[=].display = "Incontinence"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10421
* group[=].element[=].display = "Cancer"
* group[=].element[=].target[+].code = #10421
* group[=].element[=].target[=].display = "Cancer"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10422
* group[=].element[=].display = "Age-related, general"
* group[=].element[=].target[+].code = #10422
* group[=].element[=].target[=].display = "Age-related, general"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #10423
* group[=].element[=].display = "Other care questions Well-being"
* group[=].element[=].target[+].code = #10423
* group[=].element[=].target[=].display = "Other care questions Well-being"
* group[=].element[=].target[=].equivalence = #equivalent
