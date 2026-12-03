Instance: Cod163ToServicetypes
InstanceOf: ConceptMap
Usage: #definition
* id = "cod163-to-servicetypes"
* url = "https://fhir.generiekefuncties.nl/ConceptMap/cod163-to-servicetypes"
* name = "Cod163ToServicetypes"
* title = "COD163 Zorgzwaartepakket to Servicetypes"
* description = """Concept map from the iWlz COD163 care intensity packages (zorgzwaartepakketten) of the Dutch Long-term Care Act (Wlz: Wet langdurige zorg) to the NL GF Servicetypes code system. The mapping is one-to-one: every package is equivalent to exactly one Servicetypes code. In the Servicetypes code system, these codes are grouped under the care question for their Wlz sector: VV (verpleging en verzorging, nursing and personal care), GGZ (geestelijke gezondheidszorg, mental health care) with the B group (voortgezet verblijf, continued stay), the C group (beschermd wonen, protected living) and GGZ Wonen (W, living), VG (verstandelijk gehandicapten, intellectual disability), LVG (licht verstandelijk gehandicapten, mild intellectual disability), SGLVG (sterk gedragsgestoord licht verstandelijk gehandicapten, with severe behavioural problems), LG (lichamelijk gehandicapten, physical disability) and ZG (zintuiglijk gehandicapten, sensory disability: ZGvis visual, ZGaud auditory and communicative).

COD163 code 758 (9VV) is the package from before its split into 9VV A (geriatrische revalidatiezorg, geriatric rehabilitation, now covered by the Health Insurance Act, Zvw) and 9VV B (herstelgerichte behandeling, recovery-oriented treatment); its Servicetypes code groups the codes for 9VV A and 9VV B. The administrative COD163 codes 996 (Wlz indiceerbaar), 997 (PGB: persoonsgebonden budget, start and stop of a personal budget reported to the CAK, Centraal Administratie Kantoor), 998 (ZZPX: undetermined care intensity package) and 999 (ZZP0: partner stay) do not describe a type of care service and are not mapped."""
* status = #draft
* group[+].source = "https://informatiemodel.istandaarden.nl/informatiemodel/iwlz/estafette/2.4/codelijsten/cod163"
* group[=].target = "https://fhir.generiekefuncties.nl/CodeSystem/nl-gf-servicetype-cs"

* group[=].element[+].code = #190
* group[=].element[=].display = "9VV A: Geriatrische revalidatiezorg"
* group[=].element[=].target[+].code = #10491
* group[=].element[=].target[=].display = "9VV A: Geriatric rehabilitation care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #191
* group[=].element[=].display = "9VV B: Herstelgerichte behandeling met verpleging en verzorging"
* group[=].element[=].target[+].code = #10492
* group[=].element[=].target[=].display = "9VV B: Recovery-oriented treatment with nursing and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #750
* group[=].element[=].display = "1VV: Beschut wonen met enige begeleiding"
* group[=].element[=].target[+].code = #10482
* group[=].element[=].target[=].display = "1VV: Sheltered living with some support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #751
* group[=].element[=].display = "2VV: Beschut wonen met begeleiding en verzorging"
* group[=].element[=].target[+].code = #10483
* group[=].element[=].target[=].display = "2VV: Sheltered living with support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #752
* group[=].element[=].display = "3VV: Beschut wonen met begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10484
* group[=].element[=].target[=].display = "3VV: Sheltered living with support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #753
* group[=].element[=].display = "4VV: Beschut wonen met intensieve begeleiding en uitgebreide verzorging"
* group[=].element[=].target[+].code = #10485
* group[=].element[=].target[=].display = "4VV: Sheltered living with intensive support and extensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #754
* group[=].element[=].display = "5VV: Beschermd wonen met intensieve dementiezorg"
* group[=].element[=].target[+].code = #10486
* group[=].element[=].target[=].display = "5VV: Protected living with intensive dementia care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #755
* group[=].element[=].display = "6VV: Beschermd wonen met intensieve verzorging en verpleging"
* group[=].element[=].target[+].code = #10487
* group[=].element[=].target[=].display = "6VV: Protected living with intensive personal care and nursing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #756
* group[=].element[=].display = "7VV: Beschermd wonen met zeer intensieve zorg, vanwege specifieke aandoeningen, met nadruk op begeleiding"
* group[=].element[=].target[+].code = #10488
* group[=].element[=].target[=].display = "7VV: Protected living with very intensive care due to specific conditions, with emphasis on support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #757
* group[=].element[=].display = "8VV: Beschermd wonen met zeer intensieve zorg, vanwege specifieke aandoeningen, met de nadruk op verzorging/verpleging"
* group[=].element[=].target[+].code = #10489
* group[=].element[=].target[=].display = "8VV: Protected living with very intensive care due to specific conditions, with emphasis on personal care/nursing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #758
* group[=].element[=].display = "9VV: Herstelgerichte behandeling met verpleging en verzorging"
* group[=].element[=].target[+].code = #10490
* group[=].element[=].target[=].display = "9VV: Recovery-oriented treatment with nursing and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #759
* group[=].element[=].display = "10VV: Beschermd verblijf met intensieve palliatief-terminale zorg"
* group[=].element[=].target[+].code = #10493
* group[=].element[=].target[=].display = "10VV: Protected stay with intensive palliative terminal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #760
* group[=].element[=].display = "1GGZ C: Beschermd wonen met begeleiding"
* group[=].element[=].target[+].code = #10433
* group[=].element[=].target[=].display = "1GGZ C: Protected living with support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #762
* group[=].element[=].display = "2GGZ C: Gestructureerd beschermd wonen met uitgebreide begeleiding"
* group[=].element[=].target[+].code = #10434
* group[=].element[=].target[=].display = "2GGZ C: Structured protected living with extensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #764
* group[=].element[=].display = "3GGZ C: Beschermd wonen met intensieve begeleiding"
* group[=].element[=].target[+].code = #10435
* group[=].element[=].target[=].display = "3GGZ C: Protected living with intensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #766
* group[=].element[=].display = "4GGZ B: Voortgezet verblijf met intensieve begeleiding en verzorging"
* group[=].element[=].target[+].code = #10428
* group[=].element[=].target[=].display = "4GGZ B: Continued stay with intensive support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #768
* group[=].element[=].display = "5GGZ B: Voortgezet verblijf met intensieve begeleiding en gedragsregulering"
* group[=].element[=].target[+].code = #10429
* group[=].element[=].target[=].display = "5GGZ B: Continued stay with intensive support and behaviour regulation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #770
* group[=].element[=].display = "6GGZ B: Voortgezet verblijf met intensieve begeleiding en intensieve verpleging en verzorging"
* group[=].element[=].target[+].code = #10430
* group[=].element[=].target[=].display = "6GGZ B: Continued stay with intensive support and intensive nursing and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #772
* group[=].element[=].display = "7GGZ B: Beveiligd voortgezet verblijf vanwege extreme gedragsproblematiek met zeer intensieve begeleiding"
* group[=].element[=].target[+].code = #10431
* group[=].element[=].target[=].display = "7GGZ B: Secure continued stay due to extreme behavioural problems with very intensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #780
* group[=].element[=].display = "1LVG: Wonen met enige behandeling en begeleiding"
* group[=].element[=].target[+].code = #10455
* group[=].element[=].target[=].display = "1LVG: Living with some treatment and support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #781
* group[=].element[=].display = "2LVG: Wonen met behandeling en begeleiding"
* group[=].element[=].target[+].code = #10456
* group[=].element[=].target[=].display = "2LVG: Living with treatment and support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #782
* group[=].element[=].display = "3LVG: Wonen met intensieve behandeling en begeleiding, kleine groep"
* group[=].element[=].target[+].code = #10457
* group[=].element[=].target[=].display = "3LVG: Living with intensive treatment and support, small group"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #783
* group[=].element[=].display = "4LVG: Wonen met zeer intensieve behandeling en begeleiding"
* group[=].element[=].target[+].code = #10458
* group[=].element[=].target[=].display = "4LVG: Living with very intensive treatment and support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #784
* group[=].element[=].display = "5LVG: Besloten wonen met zeer intensieve behandeling en begeleiding"
* group[=].element[=].target[+].code = #10459
* group[=].element[=].target[=].display = "5LVG: Closed living with very intensive treatment and support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #790
* group[=].element[=].display = "1SGLVG: Behandeling in een SGLVG-behandelcentrum"
* group[=].element[=].target[+].code = #10460
* group[=].element[=].target[=].display = "1SGLVG: Treatment in an SGLVG treatment centre"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #800
* group[=].element[=].display = "1VG: Wonen met enige begeleiding"
* group[=].element[=].target[+].code = #10446
* group[=].element[=].target[=].display = "1VG: Living with some support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #802
* group[=].element[=].display = "2VG: Wonen met begeleiding"
* group[=].element[=].target[+].code = #10447
* group[=].element[=].target[=].display = "2VG: Living with support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #804
* group[=].element[=].display = "3VG: Wonen met begeleiding en verzorging"
* group[=].element[=].target[+].code = #10448
* group[=].element[=].target[=].display = "3VG: Living with support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #806
* group[=].element[=].display = "4VG: Wonen met begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10449
* group[=].element[=].target[=].display = "4VG: Living with support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #808
* group[=].element[=].display = "5VG: Wonen met intensieve begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10450
* group[=].element[=].target[=].display = "5VG: Living with intensive support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #810
* group[=].element[=].display = "6VG: Wonen met intensieve begeleiding, verzorging en gedragsregulering"
* group[=].element[=].target[+].code = #10451
* group[=].element[=].target[=].display = "6VG: Living with intensive support, personal care and behaviour regulation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #812
* group[=].element[=].display = "7VG: (Besloten) wonen met zeer intensieve begeleiding, verzorging en gedragsregulering"
* group[=].element[=].target[+].code = #10452
* group[=].element[=].target[=].display = "7VG: (Closed) living with very intensive support, personal care and behaviour regulation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #814
* group[=].element[=].display = "8VG: Wonen met begeleiding en volledige verzorging en verpleging"
* group[=].element[=].target[+].code = #10453
* group[=].element[=].target[=].display = "8VG: Living with support and full personal care and nursing"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #820
* group[=].element[=].display = "1LG: Wonen met enige begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10462
* group[=].element[=].target[=].display = "1LG: Living with some support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #822
* group[=].element[=].display = "2LG: Wonen met begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10463
* group[=].element[=].target[=].display = "2LG: Living with support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #824
* group[=].element[=].display = "3LG: Wonen met enige begeleiding en verzorging"
* group[=].element[=].target[+].code = #10464
* group[=].element[=].target[=].display = "3LG: Living with some support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #826
* group[=].element[=].display = "4LG: Wonen met begeleiding en verzorging"
* group[=].element[=].target[+].code = #10465
* group[=].element[=].target[=].display = "4LG: Living with support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #828
* group[=].element[=].display = "5LG: Wonen met begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10466
* group[=].element[=].target[=].display = "5LG: Living with support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #830
* group[=].element[=].display = "6LG: Wonen met intensieve begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10467
* group[=].element[=].target[=].display = "6LG: Living with intensive support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #832
* group[=].element[=].display = "7LG: Wonen met zeer intensieve begeleiding en zeer intensieve verzorging"
* group[=].element[=].target[+].code = #10468
* group[=].element[=].target[=].display = "7LG: Living with very intensive support and very intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #840
* group[=].element[=].display = "1ZGvis: Wonen met enige begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10471
* group[=].element[=].target[=].display = "1ZGvis: Living with some support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #842
* group[=].element[=].display = "2ZGvis: Wonen met begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10472
* group[=].element[=].target[=].display = "2ZGvis: Living with support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #844
* group[=].element[=].display = "3ZGvis: Wonen met intensieve begeleiding en verzorging"
* group[=].element[=].target[+].code = #10473
* group[=].element[=].target[=].display = "3ZGvis: Living with intensive support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #846
* group[=].element[=].display = "4ZGvis: Wonen met intensieve begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10474
* group[=].element[=].target[=].display = "4ZGvis: Living with intensive support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #848
* group[=].element[=].display = "5ZGvis: Wonen met zeer intensieve begeleiding en zeer intensieve verzorging"
* group[=].element[=].target[+].code = #10475
* group[=].element[=].target[=].display = "5ZGvis: Living with very intensive support and very intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #850
* group[=].element[=].display = "1ZGaud: Wonen met begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10477
* group[=].element[=].target[=].display = "1ZGaud: Living with support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #852
* group[=].element[=].display = "2ZGaud: Wonen met intensieve begeleiding en verzorging"
* group[=].element[=].target[+].code = #10478
* group[=].element[=].target[=].display = "2ZGaud: Living with intensive support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #854
* group[=].element[=].display = "3ZGaud: Wonen met intensieve begeleiding en intensieve verzorging"
* group[=].element[=].target[+].code = #10479
* group[=].element[=].target[=].display = "3ZGaud: Living with intensive support and intensive personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #856
* group[=].element[=].display = "4ZGaud: Wonen met intensieve begeleiding en enige verzorging"
* group[=].element[=].target[+].code = #10480
* group[=].element[=].target[=].display = "4ZGaud: Living with intensive support and some personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #860
* group[=].element[=].display = "1GGZ B: Voortgezet verblijf met beleiding"
* group[=].element[=].target[+].code = #10425
* group[=].element[=].target[=].display = "1GGZ B: Continued stay with support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #862
* group[=].element[=].display = "2GGZ B: Voortgezet verblijf met structuur en uitgebreide begeleiding"
* group[=].element[=].target[+].code = #10426
* group[=].element[=].target[=].display = "2GGZ B: Continued stay with structure and extensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #864
* group[=].element[=].display = "3GGZ B: Voortgezet verblijf met intensieve begeleiding"
* group[=].element[=].target[+].code = #10427
* group[=].element[=].target[=].display = "3GGZ B: Continued stay with intensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #866
* group[=].element[=].display = "4GGZ C: Gestructureerd beschermd wonen met intensieve begeleiding en verzorging"
* group[=].element[=].target[+].code = #10436
* group[=].element[=].target[=].display = "4GGZ C: Structured protected living with intensive support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #868
* group[=].element[=].display = "5GGZ C: Beschermd wonen met intensieve begeleiding en gedragsregulering"
* group[=].element[=].target[+].code = #10437
* group[=].element[=].target[=].display = "5GGZ C: Protected living with intensive support and behaviour regulation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #870
* group[=].element[=].display = "6GGZ C: Beschermd wonen met intensieve begeleiding en intensieve verpleging en verzorging"
* group[=].element[=].target[+].code = #10438
* group[=].element[=].target[=].display = "6GGZ C: Protected living with intensive support and intensive nursing and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #880
* group[=].element[=].display = "1GGZ W: Wonen met intensieve begeleiding"
* group[=].element[=].target[+].code = #10440
* group[=].element[=].target[=].display = "1GGZ W: Living with intensive support"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #882
* group[=].element[=].display = "2GGZ W: Wonen met intensieve begeleiding en verzorging"
* group[=].element[=].target[+].code = #10441
* group[=].element[=].target[=].display = "2GGZ W: Living with intensive support and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #884
* group[=].element[=].display = "3GGZ W: Wonen met intensieve begeleiding en gedragsregulering"
* group[=].element[=].target[+].code = #10442
* group[=].element[=].target[=].display = "3GGZ W: Living with intensive support and behaviour regulation"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #886
* group[=].element[=].display = "4GGZ W: Wonen met intensieve begeleiding en intensieve verpleging en verzorging"
* group[=].element[=].target[+].code = #10443
* group[=].element[=].target[=].display = "4GGZ W: Living with intensive support and intensive nursing and personal care"
* group[=].element[=].target[=].equivalence = #equivalent

* group[=].element[+].code = #888
* group[=].element[=].display = "5GGZ W: Beveiligd Wonen vanwege extreme gedragsproblematiek met zeer intensieve begeleiding"
* group[=].element[=].target[+].code = #10444
* group[=].element[=].target[=].display = "5GGZ W: Secure living due to extreme behavioural problems with very intensive support"
* group[=].element[=].target[=].equivalence = #equivalent
