Instance: TransmuraleVerwijsordersToServicetypes
InstanceOf: ConceptMap
Usage: #definition
* id = "transmurale-verwijsorders-to-servicetypes"
* url = "https://fhir.generiekefuncties.nl/ConceptMap/transmurale-verwijsorders-to-servicetypes"
* name = "TransmuraleVerwijsordersToServicetypes"
* title = "Transmurale verwijsorders to Servicetypes"
* description = """Concept map from the NL GF Transmurale verwijsorders code system to the NL GF Servicetypes code system. Every type of transmural referral order is equivalent to exactly one Servicetypes code. Types of care that the Servicetypes code system did not contain were added to it, as a child of the broader Servicetypes code they belong to (for example Neurology and Neurosurgery under Neurology - neurosurgery, and the radiotherapy tumour groups under Radiotherapy), or as new codes for disciplines without a Servicetypes code (for example Radiology, Emergency department and allied health care). Palliative care is equivalent to the Servicetypes code for care intensity package 10VV, which replaces the general palliative care code."""
* status = #draft
* group[+].source = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-transmurale-verwijsorders-cs"
* group[=].target = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-servicetype-cs"

* group[=].element[+].code = #20000
* group[=].element[=].display = "3D lab"
* group[=].element[=].target[+].code = #10515
* group[=].element[=].target[=].display = "3D lab"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20001
* group[=].element[=].display = "Allergology"
* group[=].element[=].target[+].code = #10045
* group[=].element[=].target[=].display = "Allergology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20002
* group[=].element[=].display = "Anaesthesiology"
* group[=].element[=].target[+].code = #10521
* group[=].element[=].target[=].display = "Anaesthesiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20003
* group[=].element[=].display = "Malignant hyperthermia"
* group[=].element[=].target[+].code = #10522
* group[=].element[=].target[=].display = "Malignant hyperthermia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20004
* group[=].element[=].display = "Pain medicine"
* group[=].element[=].target[+].code = #10523
* group[=].element[=].target[=].display = "Pain medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20005
* group[=].element[=].display = "Paediatric pain medicine"
* group[=].element[=].target[+].code = #10524
* group[=].element[=].target[=].display = "Paediatric pain medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20006
* group[=].element[=].display = "Preoperative screening"
* group[=].element[=].target[+].code = #10525
* group[=].element[=].target[=].display = "Preoperative screening"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20007
* group[=].element[=].display = "Audiology"
* group[=].element[=].target[+].code = #10569
* group[=].element[=].target[=].display = "Audiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20008
* group[=].element[=].display = "Special care dentistry"
* group[=].element[=].target[+].code = #10506
* group[=].element[=].target[=].display = "Special care dentistry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20009
* group[=].element[=].display = "Burn care"
* group[=].element[=].target[+].code = #10612
* group[=].element[=].target[=].display = "Burn care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20010
* group[=].element[=].display = "Cardiology"
* group[=].element[=].target[+].code = #10059
* group[=].element[=].target[=].display = "Cardiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20011
* group[=].element[=].display = "Congenital heart disease"
* group[=].element[=].target[+].code = #10526
* group[=].element[=].target[=].display = "Congenital heart disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20012
* group[=].element[=].display = "Cardiomyopathy"
* group[=].element[=].target[+].code = #10527
* group[=].element[=].target[=].display = "Cardiomyopathy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20013
* group[=].element[=].display = "Cardiac emergency care"
* group[=].element[=].target[+].code = #10528
* group[=].element[=].target[=].display = "Cardiac emergency care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20014
* group[=].element[=].display = "Heart failure"
* group[=].element[=].target[+].code = #10061
* group[=].element[=].target[=].display = "Heart failure"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20015
* group[=].element[=].display = "Cardiac rehabilitation"
* group[=].element[=].target[+].code = #10529
* group[=].element[=].target[=].display = "Cardiac rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20016
* group[=].element[=].display = "Heart rhythm disorders and electrophysiology"
* group[=].element[=].target[+].code = #10062
* group[=].element[=].target[=].display = "Cardiac arrhythmias"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20017
* group[=].element[=].display = "Heart team"
* group[=].element[=].target[+].code = #10530
* group[=].element[=].target[=].display = "Heart team"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20018
* group[=].element[=].display = "Heart transplantation"
* group[=].element[=].target[+].code = #10531
* group[=].element[=].target[=].display = "Heart transplantation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20019
* group[=].element[=].display = "Interventional cardiology"
* group[=].element[=].target[+].code = #10532
* group[=].element[=].target[=].display = "Interventional cardiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20020
* group[=].element[=].display = "Cardiothoracic surgery"
* group[=].element[=].target[+].code = #10494
* group[=].element[=].target[=].display = "Cardiothoracic surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20021
* group[=].element[=].display = "Lung surgery"
* group[=].element[=].target[+].code = #10638
* group[=].element[=].target[=].display = "Lung surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20022
* group[=].element[=].display = "Surgery"
* group[=].element[=].target[+].code = #10066
* group[=].element[=].target[=].display = "Surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20023
* group[=].element[=].display = "Breast care"
* group[=].element[=].target[+].code = #10080
* group[=].element[=].target[=].display = "Breast pathology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20024
* group[=].element[=].display = "Gastrointestinal surgery"
* group[=].element[=].target[+].code = #10068
* group[=].element[=].target[=].display = "Abdominal surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20025
* group[=].element[=].display = "Bariatric surgery"
* group[=].element[=].target[+].code = #10071
* group[=].element[=].target[=].display = "Obesity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20026
* group[=].element[=].display = "Hepato-pancreato-biliary surgery"
* group[=].element[=].target[+].code = #10533
* group[=].element[=].target[=].display = "Hepato-pancreato-biliary surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20027
* group[=].element[=].display = "Proctology"
* group[=].element[=].target[+].code = #10072
* group[=].element[=].target[=].display = "Proctological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20028
* group[=].element[=].display = "Oesophageal and gastric surgery"
* group[=].element[=].target[+].code = #10534
* group[=].element[=].target[=].display = "Oesophageal and gastric surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20029
* group[=].element[=].display = "Stoma care"
* group[=].element[=].target[+].code = #10535
* group[=].element[=].target[=].display = "Stoma care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20030
* group[=].element[=].display = "Paediatric surgery"
* group[=].element[=].target[+].code = #10538
* group[=].element[=].target[=].display = "Paediatric surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20031
* group[=].element[=].display = "Surgical oncology"
* group[=].element[=].target[+].code = #10539
* group[=].element[=].target[=].display = "Surgical oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20032
* group[=].element[=].display = "Transplant surgery"
* group[=].element[=].target[+].code = #10540
* group[=].element[=].target[=].display = "Transplant surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20033
* group[=].element[=].display = "Trauma surgery"
* group[=].element[=].target[+].code = #10081
* group[=].element[=].target[=].display = "Trauma surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20034
* group[=].element[=].display = "Vascular surgery"
* group[=].element[=].target[+].code = #10087
* group[=].element[=].target[=].display = "Vascular surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20035
* group[=].element[=].display = "Vascular laboratory"
* group[=].element[=].target[+].code = #10536
* group[=].element[=].target[=].display = "Vascular laboratory"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20036
* group[=].element[=].display = "Wound care"
* group[=].element[=].target[+].code = #10537
* group[=].element[=].target[=].display = "Wound care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20037
* group[=].element[=].display = "Dermatology"
* group[=].element[=].target[+].code = #10094
* group[=].element[=].target[=].display = "Dermatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20038
* group[=].element[=].display = "Dermato-oncology"
* group[=].element[=].target[+].code = #10095
* group[=].element[=].target[=].display = "(Pre)malignant skin lesions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20039
* group[=].element[=].display = "Paediatric dermatology"
* group[=].element[=].target[+].code = #10098
* group[=].element[=].target[=].display = "Dermatological conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20040
* group[=].element[=].display = "Mohs surgery"
* group[=].element[=].target[+].code = #10541
* group[=].element[=].target[=].display = "Mohs surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20041
* group[=].element[=].display = "Mental health care"
* group[=].element[=].target[+].code = #10003
* group[=].element[=].target[=].display = "Mental health care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20042
* group[=].element[=].display = "Medical psychology"
* group[=].element[=].target[+].code = #10518
* group[=].element[=].target[=].display = "Medical psychology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20043
* group[=].element[=].display = "Psychiatry"
* group[=].element[=].target[+].code = #10519
* group[=].element[=].target[=].display = "Psychiatry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20044
* group[=].element[=].display = "Child and adolescent psychiatry"
* group[=].element[=].target[+].code = #10520
* group[=].element[=].target[=].display = "Child and adolescent psychiatry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20045
* group[=].element[=].display = "Psychotrauma care"
* group[=].element[=].target[+].code = #10013
* group[=].element[=].target[=].display = "Psychotrauma-related symptoms"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20046
* group[=].element[=].display = "Sexology"
* group[=].element[=].target[+].code = #10015
* group[=].element[=].target[=].display = "Sexological problems"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20047
* group[=].element[=].display = "Gender care"
* group[=].element[=].target[+].code = #10495
* group[=].element[=].target[=].display = "Gender care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20048
* group[=].element[=].display = "Geriatrics"
* group[=].element[=].target[+].code = #10110
* group[=].element[=].target[=].display = "Geriatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20049
* group[=].element[=].display = "Obstetrics and gynaecology"
* group[=].element[=].target[+].code = #10119
* group[=].element[=].target[=].display = "Gynaecology and obstetrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20050
* group[=].element[=].display = "Gynaecology"
* group[=].element[=].target[+].code = #10120
* group[=].element[=].target[=].display = "Gynaecology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20051
* group[=].element[=].display = "Pelvic floor care"
* group[=].element[=].target[+].code = #10542
* group[=].element[=].target[=].display = "Pelvic floor care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20052
* group[=].element[=].display = "Endometriosis care"
* group[=].element[=].target[+].code = #10543
* group[=].element[=].target[=].display = "Endometriosis care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20053
* group[=].element[=].display = "Gynaecological oncology"
* group[=].element[=].target[+].code = #10544
* group[=].element[=].target[=].display = "Gynaecological oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20054
* group[=].element[=].display = "Paediatric gynaecology"
* group[=].element[=].target[+].code = #10545
* group[=].element[=].target[=].display = "Paediatric gynaecology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20055
* group[=].element[=].display = "Reproductive medicine"
* group[=].element[=].target[+].code = #10127
* group[=].element[=].target[=].display = "Infertility / subfertility / desire for children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20056
* group[=].element[=].display = "Obstetrics"
* group[=].element[=].target[+].code = #10140
* group[=].element[=].target[=].display = "Obstetrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20057
* group[=].element[=].display = "Fetal medicine"
* group[=].element[=].target[+].code = #10546
* group[=].element[=].target[=].display = "Fetal medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20058
* group[=].element[=].display = "POP clinic (psychiatry, obstetrics and paediatrics)"
* group[=].element[=].target[+].code = #10547
* group[=].element[=].target[=].display = "POP clinic (psychiatry, obstetrics and paediatrics)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20059
* group[=].element[=].display = "Prenatal diagnosis"
* group[=].element[=].target[+].code = #10134
* group[=].element[=].target[=].display = "Prenatal diagnostics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20060
* group[=].element[=].display = "Hyperbaric medicine"
* group[=].element[=].target[+].code = #10496
* group[=].element[=].target[=].display = "Hyperbaric medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20061
* group[=].element[=].display = "Intensive care"
* group[=].element[=].target[+].code = #10497
* group[=].element[=].target[=].display = "Intensive care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20062
* group[=].element[=].display = "Internal medicine"
* group[=].element[=].target[+].code = #10155
* group[=].element[=].target[=].display = "Internal medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20063
* group[=].element[=].display = "Diabetology"
* group[=].element[=].target[+].code = #10159
* group[=].element[=].target[=].display = "Diabetes mellitus"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20064
* group[=].element[=].display = "Endocrinology"
* group[=].element[=].target[+].code = #10158
* group[=].element[=].target[=].display = "Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20065
* group[=].element[=].display = "Endocrine oncology"
* group[=].element[=].target[+].code = #10548
* group[=].element[=].target[=].display = "Endocrine oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20066
* group[=].element[=].display = "Haematology"
* group[=].element[=].target[+].code = #10164
* group[=].element[=].target[=].display = "Haematological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20067
* group[=].element[=].display = "Benign haematology"
* group[=].element[=].target[+].code = #10549
* group[=].element[=].target[=].display = "Benign haematology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20068
* group[=].element[=].display = "Stem cell transplantation"
* group[=].element[=].target[+].code = #10550
* group[=].element[=].target[=].display = "Stem cell transplantation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20069
* group[=].element[=].display = "Coagulation disorders"
* group[=].element[=].target[+].code = #10166
* group[=].element[=].target[=].display = "Coagulation disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20070
* group[=].element[=].display = "Anticoagulation clinic"
* group[=].element[=].target[+].code = #10551
* group[=].element[=].target[=].display = "Anticoagulation clinic"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20071
* group[=].element[=].display = "Infectious diseases"
* group[=].element[=].target[+].code = #10171
* group[=].element[=].target[=].display = "Infectious diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20072
* group[=].element[=].display = "Lyme disease"
* group[=].element[=].target[+].code = #10552
* group[=].element[=].target[=].display = "Lyme disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20073
* group[=].element[=].display = "Tropical medicine"
* group[=].element[=].target[+].code = #10553
* group[=].element[=].target[=].display = "Tropical medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20074
* group[=].element[=].display = "Clinical immunology"
* group[=].element[=].target[+].code = #10556
* group[=].element[=].target[=].display = "Clinical immunology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20075
* group[=].element[=].display = "Medical oncology"
* group[=].element[=].target[+].code = #10557
* group[=].element[=].target[=].display = "Medical oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20076
* group[=].element[=].display = "Nephrology"
* group[=].element[=].target[+].code = #10173
* group[=].element[=].target[=].display = "Nephrological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20077
* group[=].element[=].display = "Dialysis"
* group[=].element[=].target[+].code = #10554
* group[=].element[=].target[=].display = "Dialysis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20078
* group[=].element[=].display = "Kidney transplantation"
* group[=].element[=].target[+].code = #10555
* group[=].element[=].target[=].display = "Kidney transplantation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20079
* group[=].element[=].display = "Vascular medicine"
* group[=].element[=].target[+].code = #10175
* group[=].element[=].target[=].display = "Vascular conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20080
* group[=].element[=].display = "Otorhinolaryngology"
* group[=].element[=].target[+].code = #10220
* group[=].element[=].target[=].display = "Otorhinolaryngology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20081
* group[=].element[=].display = "Dizziness"
* group[=].element[=].target[+].code = #10222
* group[=].element[=].target[=].display = "Dizziness"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20082
* group[=].element[=].display = "Head and neck oncology"
* group[=].element[=].target[+].code = #10570
* group[=].element[=].target[=].display = "Head and neck oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20083
* group[=].element[=].display = "Paediatric otorhinolaryngology"
* group[=].element[=].target[+].code = #10225
* group[=].element[=].target[=].display = "ENT conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20084
* group[=].element[=].display = "Paediatrics"
* group[=].element[=].target[+].code = #10182
* group[=].element[=].target[=].display = "Paediatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20085
* group[=].element[=].display = "Paediatric gastroenterology and hepatology"
* group[=].element[=].target[+].code = #10191
* group[=].element[=].target[=].display = "Gastroenterological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20086
* group[=].element[=].display = "Paediatric allergology"
* group[=].element[=].target[+].code = #10183
* group[=].element[=].target[=].display = "(Suspected) allergy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20087
* group[=].element[=].display = "Paediatric cardiology"
* group[=].element[=].target[+].code = #10558
* group[=].element[=].target[=].display = "Paediatric cardiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20088
* group[=].element[=].display = "Paediatric endocrinology"
* group[=].element[=].target[+].code = #10186
* group[=].element[=].target[=].display = "Endocrine conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20089
* group[=].element[=].display = "Paediatric haematology"
* group[=].element[=].target[+].code = #10559
* group[=].element[=].target[=].display = "Paediatric haematology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20090
* group[=].element[=].display = "Paediatric immunology, rheumatology and infectious diseases"
* group[=].element[=].target[+].code = #10560
* group[=].element[=].target[=].display = "Paediatric immunology, rheumatology and infectious diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20091
* group[=].element[=].display = "Paediatric respiratory medicine"
* group[=].element[=].target[+].code = #10200
* group[=].element[=].target[=].display = "Respiratory conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20092
* group[=].element[=].display = "Paediatric metabolic diseases"
* group[=].element[=].target[+].code = #10561
* group[=].element[=].target[=].display = "Paediatric metabolic diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20093
* group[=].element[=].display = "Paediatric nephrology"
* group[=].element[=].target[+].code = #10562
* group[=].element[=].target[=].display = "Paediatric nephrology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20094
* group[=].element[=].display = "Paediatric oncology"
* group[=].element[=].target[+].code = #10563
* group[=].element[=].target[=].display = "Paediatric oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20095
* group[=].element[=].display = "Neonatology"
* group[=].element[=].target[+].code = #10564
* group[=].element[=].target[=].display = "Neonatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20096
* group[=].element[=].display = "Social paediatrics"
* group[=].element[=].target[+].code = #10565
* group[=].element[=].target[=].display = "Social paediatrics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20097
* group[=].element[=].display = "Clinical chemistry"
* group[=].element[=].target[+].code = #10498
* group[=].element[=].target[=].display = "Clinical chemistry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20098
* group[=].element[=].display = "Clinical genetics"
* group[=].element[=].target[+].code = #10212
* group[=].element[=].target[=].display = "Clinical genetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20099
* group[=].element[=].display = "Cardiogenetics"
* group[=].element[=].target[+].code = #10214
* group[=].element[=].target[=].display = "Cardiogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20100
* group[=].element[=].display = "Hereditary kidney diseases"
* group[=].element[=].target[+].code = #10567
* group[=].element[=].target[=].display = "Hereditary kidney diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20101
* group[=].element[=].display = "Neurogenetics"
* group[=].element[=].target[+].code = #10215
* group[=].element[=].target[=].display = "Neurogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20102
* group[=].element[=].display = "Oncogenetics"
* group[=].element[=].target[+].code = #10216
* group[=].element[=].target[=].display = "Oncogenetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20103
* group[=].element[=].display = "Developmental delay"
* group[=].element[=].target[+].code = #10568
* group[=].element[=].target[=].display = "Developmental delay"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20104
* group[=].element[=].display = "Prenatal genetics"
* group[=].element[=].target[+].code = #10566
* group[=].element[=].target[=].display = "Prenatal genetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20105
* group[=].element[=].display = "Respiratory medicine"
* group[=].element[=].target[+].code = #10238
* group[=].element[=].target[=].display = "Respiratory medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20106
* group[=].element[=].display = "Asthma and COPD"
* group[=].element[=].target[+].code = #10571
* group[=].element[=].target[=].display = "Asthma and COPD"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20107
* group[=].element[=].display = "Interstitial lung disease"
* group[=].element[=].target[+].code = #10572
* group[=].element[=].target[=].display = "Interstitial lung disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20108
* group[=].element[=].display = "Interventional pulmonology"
* group[=].element[=].target[+].code = #10573
* group[=].element[=].target[=].display = "Interventional pulmonology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20109
* group[=].element[=].display = "Thoracic oncology"
* group[=].element[=].target[+].code = #10574
* group[=].element[=].target[=].display = "Thoracic oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20110
* group[=].element[=].display = "Lung transplantation"
* group[=].element[=].target[+].code = #10575
* group[=].element[=].target[=].display = "Lung transplantation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20111
* group[=].element[=].display = "Pulmonary hypertension"
* group[=].element[=].target[+].code = #10576
* group[=].element[=].target[=].display = "Pulmonary hypertension"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20112
* group[=].element[=].display = "Home mechanical ventilation"
* group[=].element[=].target[+].code = #10577
* group[=].element[=].target[=].display = "Home mechanical ventilation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20113
* group[=].element[=].display = "Tuberculosis"
* group[=].element[=].target[+].code = #10578
* group[=].element[=].target[=].display = "Tuberculosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20114
* group[=].element[=].display = "Gastroenterology and hepatology"
* group[=].element[=].target[+].code = #10248
* group[=].element[=].target[=].display = "Gastroenterology and hepatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20115
* group[=].element[=].display = "Endoscopy"
* group[=].element[=].target[+].code = #10579
* group[=].element[=].target[=].display = "Endoscopy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20116
* group[=].element[=].display = "Gastrointestinal oncology"
* group[=].element[=].target[+].code = #10580
* group[=].element[=].target[=].display = "Gastrointestinal oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20117
* group[=].element[=].display = "Inflammatory bowel disease"
* group[=].element[=].target[+].code = #10581
* group[=].element[=].target[=].display = "Inflammatory bowel disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20118
* group[=].element[=].display = "Liver diseases"
* group[=].element[=].target[+].code = #10582
* group[=].element[=].target[=].display = "Liver diseases"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20119
* group[=].element[=].display = "Liver transplantation"
* group[=].element[=].target[+].code = #10583
* group[=].element[=].target[=].display = "Liver transplantation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20120
* group[=].element[=].display = "Gastrointestinal function testing"
* group[=].element[=].target[+].code = #10584
* group[=].element[=].target[=].display = "Gastrointestinal function testing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20121
* group[=].element[=].display = "Medical coordination centre"
* group[=].element[=].target[+].code = #10517
* group[=].element[=].target[=].display = "Medical coordination centre"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20122
* group[=].element[=].display = "Medical photography"
* group[=].element[=].target[+].code = #10516
* group[=].element[=].target[=].display = "Medical photography"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20123
* group[=].element[=].display = "Medical microbiology"
* group[=].element[=].target[+].code = #10499
* group[=].element[=].target[=].display = "Medical microbiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20124
* group[=].element[=].display = "Oral and maxillofacial surgery"
* group[=].element[=].target[+].code = #10262
* group[=].element[=].target[=].display = "Oral, maxillofacial and facial surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20125
* group[=].element[=].display = "Neurosurgery"
* group[=].element[=].target[+].code = #10586
* group[=].element[=].target[=].display = "Neurosurgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20126
* group[=].element[=].display = "Paediatric neurosurgery"
* group[=].element[=].target[+].code = #10587
* group[=].element[=].target[=].display = "Paediatric neurosurgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20127
* group[=].element[=].display = "Neuro-oncology"
* group[=].element[=].target[+].code = #10588
* group[=].element[=].target[=].display = "Neuro-oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20128
* group[=].element[=].display = "Spinal neurosurgery"
* group[=].element[=].target[+].code = #10589
* group[=].element[=].target[=].display = "Spinal neurosurgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20129
* group[=].element[=].display = "Neurology"
* group[=].element[=].target[+].code = #10590
* group[=].element[=].target[=].display = "Neurology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20130
* group[=].element[=].display = "Epilepsy"
* group[=].element[=].target[+].code = #10281
* group[=].element[=].target[=].display = "Epilepsy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20131
* group[=].element[=].display = "Paediatric neurology"
* group[=].element[=].target[+].code = #10196
* group[=].element[=].target[=].display = "Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20132
* group[=].element[=].display = "Clinical neurophysiology"
* group[=].element[=].target[+].code = #10591
* group[=].element[=].target[=].display = "Clinical neurophysiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20133
* group[=].element[=].display = "Parkinson's disease"
* group[=].element[=].target[+].code = #10585
* group[=].element[=].target[=].display = "Parkinson's disease"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20134
* group[=].element[=].display = "Vascular neurology"
* group[=].element[=].target[+].code = #10279
* group[=].element[=].target[=].display = "Cerebrovascular conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20135
* group[=].element[=].display = "Nuclear medicine"
* group[=].element[=].target[+].code = #10500
* group[=].element[=].target[=].display = "Nuclear medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20136
* group[=].element[=].display = "Ophthalmology"
* group[=].element[=].target[+].code = #10292
* group[=].element[=].target[=].display = "Ophthalmology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20137
* group[=].element[=].display = "Cornea"
* group[=].element[=].target[+].code = #10593
* group[=].element[=].target[=].display = "Cornea"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20138
* group[=].element[=].display = "Glaucoma and cataract"
* group[=].element[=].target[+].code = #10594
* group[=].element[=].target[=].display = "Glaucoma and cataract"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20139
* group[=].element[=].display = "Paediatric ophthalmology"
* group[=].element[=].target[+].code = #10298
* group[=].element[=].target[=].display = "Ophthalmic conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20140
* group[=].element[=].display = "Medical retina"
* group[=].element[=].target[+].code = #10595
* group[=].element[=].target[=].display = "Medical retina"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20141
* group[=].element[=].display = "Myopia"
* group[=].element[=].target[+].code = #10592
* group[=].element[=].target[=].display = "Myopia"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20142
* group[=].element[=].display = "Ocular genetics"
* group[=].element[=].target[+].code = #10596
* group[=].element[=].target[=].display = "Ocular genetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20143
* group[=].element[=].display = "Ocular oncology"
* group[=].element[=].target[+].code = #10597
* group[=].element[=].target[=].display = "Ocular oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20144
* group[=].element[=].display = "Eyelids and lacrimal system"
* group[=].element[=].target[+].code = #10598
* group[=].element[=].target[=].display = "Eyelids and lacrimal system"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20145
* group[=].element[=].display = "Optometry"
* group[=].element[=].target[+].code = #10599
* group[=].element[=].target[=].display = "Optometry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20146
* group[=].element[=].display = "Orbit"
* group[=].element[=].target[+].code = #10600
* group[=].element[=].target[=].display = "Orbit"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20147
* group[=].element[=].display = "Orthoptics"
* group[=].element[=].target[+].code = #10601
* group[=].element[=].target[=].display = "Orthoptics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20148
* group[=].element[=].display = "Strabismus and neuro-ophthalmology"
* group[=].element[=].target[+].code = #10602
* group[=].element[=].target[=].display = "Strabismus and neuro-ophthalmology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20149
* group[=].element[=].display = "Uveitis"
* group[=].element[=].target[+].code = #10603
* group[=].element[=].target[=].display = "Uveitis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20150
* group[=].element[=].display = "Vitreoretinal surgery"
* group[=].element[=].target[+].code = #10604
* group[=].element[=].target[=].display = "Vitreoretinal surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20151
* group[=].element[=].display = "Orthodontics"
* group[=].element[=].target[+].code = #10507
* group[=].element[=].target[=].display = "Orthodontics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20152
* group[=].element[=].display = "Orthopaedics"
* group[=].element[=].target[+].code = #10305
* group[=].element[=].target[=].display = "Orthopaedics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20153
* group[=].element[=].display = "Upper extremity"
* group[=].element[=].target[+].code = #10606
* group[=].element[=].target[=].display = "Upper extremity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20154
* group[=].element[=].display = "Plaster room"
* group[=].element[=].target[+].code = #10609
* group[=].element[=].target[=].display = "Plaster room"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20155
* group[=].element[=].display = "Hip"
* group[=].element[=].target[+].code = #10605
* group[=].element[=].target[=].display = "Hip"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20156
* group[=].element[=].display = "Paediatric orthopaedics"
* group[=].element[=].target[+].code = #10318
* group[=].element[=].target[=].display = "Orthopaedic conditions in children"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20157
* group[=].element[=].display = "Knee"
* group[=].element[=].target[+].code = #10310
* group[=].element[=].target[=].display = "Knee"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20158
* group[=].element[=].display = "Lower extremity"
* group[=].element[=].target[+].code = #10607
* group[=].element[=].target[=].display = "Lower extremity"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20159
* group[=].element[=].display = "Orthopaedic infections"
* group[=].element[=].target[+].code = #10610
* group[=].element[=].target[=].display = "Orthopaedic infections"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20160
* group[=].element[=].display = "Sports orthopaedics"
* group[=].element[=].target[+].code = #10611
* group[=].element[=].target[=].display = "Sports orthopaedics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20161
* group[=].element[=].display = "Foot and ankle"
* group[=].element[=].target[+].code = #10309
* group[=].element[=].target[=].display = "Ankle / foot"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20162
* group[=].element[=].display = "Spine"
* group[=].element[=].target[+].code = #10608
* group[=].element[=].target[=].display = "Spine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20163
* group[=].element[=].display = "Elderly care medicine"
* group[=].element[=].target[+].code = #10374
* group[=].element[=].target[=].display = "Geriatric medicine speciality"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20164
* group[=].element[=].display = "Geriatric rehabilitation"
* group[=].element[=].target[+].code = #10491
* group[=].element[=].target[=].display = "9VV A: Geriatric rehabilitation care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20165
* group[=].element[=].display = "Palliative care"
* group[=].element[=].target[+].code = #10493
* group[=].element[=].target[=].display = "10VV: Protected stay with intensive palliative terminal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20166
* group[=].element[=].display = "Allied health care"
* group[=].element[=].target[+].code = #10508
* group[=].element[=].target[=].display = "Allied health care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20167
* group[=].element[=].display = "Dietetics"
* group[=].element[=].target[+].code = #10509
* group[=].element[=].target[=].display = "Dietetics"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20168
* group[=].element[=].display = "Occupational therapy"
* group[=].element[=].target[+].code = #10510
* group[=].element[=].target[=].display = "Occupational therapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20169
* group[=].element[=].display = "Physiotherapy"
* group[=].element[=].target[+].code = #10511
* group[=].element[=].target[=].display = "Physiotherapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20170
* group[=].element[=].display = "Speech and language therapy"
* group[=].element[=].target[+].code = #10512
* group[=].element[=].target[=].display = "Speech and language therapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20171
* group[=].element[=].display = "Podiatry"
* group[=].element[=].target[+].code = #10513
* group[=].element[=].target[=].display = "Podiatry"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20172
* group[=].element[=].display = "Pathology"
* group[=].element[=].target[+].code = #10501
* group[=].element[=].target[=].display = "Pathology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20173
* group[=].element[=].display = "Plastic surgery"
* group[=].element[=].target[+].code = #10325
* group[=].element[=].target[=].display = "Plastic surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20174
* group[=].element[=].display = "Craniofacial surgery"
* group[=].element[=].target[+].code = #10613
* group[=].element[=].target[=].display = "Craniofacial surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20175
* group[=].element[=].display = "Paediatric plastic surgery"
* group[=].element[=].target[+].code = #10614
* group[=].element[=].target[=].display = "Paediatric plastic surgery"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20176
* group[=].element[=].display = "Radiology"
* group[=].element[=].target[+].code = #10502
* group[=].element[=].target[=].display = "Radiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20177
* group[=].element[=].display = "CT"
* group[=].element[=].target[+].code = #10639
* group[=].element[=].target[=].display = "CT"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20178
* group[=].element[=].display = "Ultrasound"
* group[=].element[=].target[+].code = #10640
* group[=].element[=].target[=].display = "Ultrasound"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20179
* group[=].element[=].display = "Interventional radiology"
* group[=].element[=].target[+].code = #10641
* group[=].element[=].target[=].display = "Interventional radiology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20180
* group[=].element[=].display = "Mammography"
* group[=].element[=].target[+].code = #10642
* group[=].element[=].target[=].display = "Mammography"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20181
* group[=].element[=].display = "MRI"
* group[=].element[=].target[+].code = #10643
* group[=].element[=].target[=].display = "MRI"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20182
* group[=].element[=].display = "Radiotherapy"
* group[=].element[=].target[+].code = #10350
* group[=].element[=].target[=].display = "Radiotherapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20183
* group[=].element[=].display = "Proton therapy"
* group[=].element[=].target[+].code = #10615
* group[=].element[=].target[=].display = "Proton therapy"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20184
* group[=].element[=].display = "Radiotherapy for gastrointestinal tumours"
* group[=].element[=].target[+].code = #10616
* group[=].element[=].target[=].display = "Radiotherapy for gastrointestinal tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20185
* group[=].element[=].display = "Radiotherapy for gynaecological tumours"
* group[=].element[=].target[+].code = #10617
* group[=].element[=].target[=].display = "Radiotherapy for gynaecological tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20186
* group[=].element[=].display = "Radiotherapy for haematological tumours"
* group[=].element[=].target[+].code = #10618
* group[=].element[=].target[=].display = "Radiotherapy for haematological tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20187
* group[=].element[=].display = "Radiotherapy for head and neck tumours"
* group[=].element[=].target[+].code = #10619
* group[=].element[=].target[=].display = "Radiotherapy for head and neck tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20188
* group[=].element[=].display = "Radiotherapy for skin tumours"
* group[=].element[=].target[+].code = #10620
* group[=].element[=].target[=].display = "Radiotherapy for skin tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20189
* group[=].element[=].display = "Radiotherapy for lung tumours"
* group[=].element[=].target[+].code = #10621
* group[=].element[=].target[=].display = "Radiotherapy for lung tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20190
* group[=].element[=].display = "Radiotherapy for breast tumours"
* group[=].element[=].target[+].code = #10622
* group[=].element[=].target[=].display = "Radiotherapy for breast tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20191
* group[=].element[=].display = "Radiotherapy for neurological tumours"
* group[=].element[=].target[+].code = #10623
* group[=].element[=].target[=].display = "Radiotherapy for neurological tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20192
* group[=].element[=].display = "Radiotherapy for sarcomas"
* group[=].element[=].target[+].code = #10624
* group[=].element[=].target[=].display = "Radiotherapy for sarcomas"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20193
* group[=].element[=].display = "Radiotherapy for urological tumours"
* group[=].element[=].target[+].code = #10625
* group[=].element[=].target[=].display = "Radiotherapy for urological tumours"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20194
* group[=].element[=].display = "Rheumatology"
* group[=].element[=].target[+].code = #10351
* group[=].element[=].target[=].display = "Rheumatology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20195
* group[=].element[=].display = "Rehabilitation medicine"
* group[=].element[=].target[+].code = #10360
* group[=].element[=].target[=].display = "Rehabilitation medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20196
* group[=].element[=].display = "Vocational rehabilitation"
* group[=].element[=].target[+].code = #10630
* group[=].element[=].target[=].display = "Vocational rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20197
* group[=].element[=].display = "Diabetes rehabilitation"
* group[=].element[=].target[+].code = #10631
* group[=].element[=].target[=].display = "Diabetes rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20198
* group[=].element[=].display = "Spinal cord injury rehabilitation"
* group[=].element[=].target[+].code = #10371
* group[=].element[=].target[=].display = "Spinal cord"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20199
* group[=].element[=].display = "Hand rehabilitation"
* group[=].element[=].target[+].code = #10626
* group[=].element[=].target[=].display = "Hand rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20200
* group[=].element[=].display = "Paediatric rehabilitation"
* group[=].element[=].target[+].code = #10367
* group[=].element[=].target[=].display = "Paediatric rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20201
* group[=].element[=].display = "Pulmonary rehabilitation"
* group[=].element[=].target[+].code = #10632
* group[=].element[=].target[=].display = "Pulmonary rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20202
* group[=].element[=].display = "Gait rehabilitation"
* group[=].element[=].target[+].code = #10627
* group[=].element[=].target[=].display = "Gait rehabilitation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20203
* group[=].element[=].display = "Neurological rehabilitation"
* group[=].element[=].target[+].code = #10368
* group[=].element[=].target[=].display = "Neurological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20204
* group[=].element[=].display = "Orthopaedic and amputation rehabilitation"
* group[=].element[=].target[+].code = #10361
* group[=].element[=].target[=].display = "Musculoskeletal system"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20205
* group[=].element[=].display = "Pain rehabilitation"
* group[=].element[=].target[+].code = #10366
* group[=].element[=].target[=].display = "Chronic pain"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20206
* group[=].element[=].display = "Rehabilitation for multiple sclerosis"
* group[=].element[=].target[+].code = #10628
* group[=].element[=].target[=].display = "Rehabilitation for multiple sclerosis"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20207
* group[=].element[=].display = "Rehabilitation for neuromuscular disorders"
* group[=].element[=].target[+].code = #10629
* group[=].element[=].target[=].display = "Rehabilitation for neuromuscular disorders"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20208
* group[=].element[=].display = "Sleep medicine"
* group[=].element[=].target[+].code = #10503
* group[=].element[=].target[=].display = "Sleep medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20209
* group[=].element[=].display = "Emergency department"
* group[=].element[=].target[+].code = #10504
* group[=].element[=].target[=].display = "Emergency department"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20210
* group[=].element[=].display = "Sports medicine"
* group[=].element[=].target[+].code = #10376
* group[=].element[=].target[=].display = "Sports medicine"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20211
* group[=].element[=].display = "Urology"
* group[=].element[=].target[+].code = #10386
* group[=].element[=].target[=].display = "Urology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20212
* group[=].element[=].display = "Andrology"
* group[=].element[=].target[+].code = #10634
* group[=].element[=].target[=].display = "Andrology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20213
* group[=].element[=].display = "Paediatric urology"
* group[=].element[=].target[+].code = #10206
* group[=].element[=].target[=].display = "Urological conditions"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20214
* group[=].element[=].display = "Extracorporeal shock wave lithotripsy (ESWL)"
* group[=].element[=].target[+].code = #10633
* group[=].element[=].target[=].display = "Extracorporeal shock wave lithotripsy (ESWL)"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20215
* group[=].element[=].display = "Urological oncology"
* group[=].element[=].target[+].code = #10635
* group[=].element[=].target[=].display = "Urological oncology"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20216
* group[=].element[=].display = "Bladder cancer care"
* group[=].element[=].target[+].code = #10636
* group[=].element[=].target[=].display = "Bladder cancer care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #20217
* group[=].element[=].display = "Prostate cancer care"
* group[=].element[=].target[+].code = #10637
* group[=].element[=].target[=].display = "Prostate cancer care"
* group[=].element[=].target[=].equivalence = #equivalent
