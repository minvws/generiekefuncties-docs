**Concept** · 10 december 2026

Dit document inventariseert de communicatiepatronen voor primair en secundair gebruik van gezondheidsgegevens, op het abstractieniveau van de architectuur van het Gezondheidsinformatiestelsel (GISA), en de transacties waaruit die patronen bestaan. Het deelt de transacties in op de kenmerken die voor autorisatie bepalend zijn: het doel en de grondslag, de partij die vraagt, de richting, of de patiënt bij de ontvanger bekend is, hoe de patiënt wordt geïdentificeerd, welke keuze van de burger geldt, en wie vooraf heeft besloten, met welk bewijs. Die indeling is de basis voor GF Autorisatie, en sluit aan op de terminologie van OWASP (ABAC, ReBAC en de API Security Top 10) en STRIDE. Per ontwerpbeslissing staan de vraag, de opties, het besluit, de reden, de toets aan de EHDS en de gevolgen. Juridische en beleidsmatige keuzes zijn geen ontwerpbeslissingen; dit zijn [aannames](#aannames).
{: .ig-lead}

> **Let op:** Dit is een concept. De GISA werkt de communicatiepatronen nog niet volledig uit, en secundair gebruik nog niet ([Bronnen en abstractieniveau](#bronnen-en-abstractieniveau)). De [aannames](#aannames) zijn nog niet juridisch bevestigd. De autorisatieregels per klasse volgen in GF Autorisatie; dit document legt alleen de indeling vast.

# Documenthistorie

| Versie | Status | Datum | Auteur | Wijziging |
|--------|--------|-------|--------|-----------|
| 0.1.0 | Concept | 10 december 2026 | VWS | eerste versie: inventarisatie van communicatiepatronen en transacties voor primair en secundair gebruik, autorisatiekenmerken en -klassen, en acht ontwerpbeslissingen; aansluiting op de OWASP Authorization Cheat Sheet; controles (OWASP API Security Top 10) en dreigingen (STRIDE) per autorisatieklasse |


# Inhoudsopgave

- [Aanleiding](#aanleiding)
- [Uitgangspunten](#uitgangspunten)
- [Aannames](#aannames)
- [Begrippen](#begrippen)
- [Bronnen en abstractieniveau](#bronnen-en-abstractieniveau)
- [Communicatiepatronen](#communicatiepatronen)
  - [Overzicht](#overzicht)
  - [Primair gebruik](#primair-gebruik)
  - [Ondersteunende patronen](#ondersteunende-patronen)
  - [Secundair gebruik](#secundair-gebruik)
- [Autorisatiekenmerken](#autorisatiekenmerken)
- [Autorisatieklassen](#autorisatieklassen)
  - [Controles en dreigingen per klasse](#controles-en-dreigingen-per-klasse)
- [Transacties en hun indeling](#transacties-en-hun-indeling)
- [Ontwerpbeslissingen](#ontwerpbeslissingen)
  - [GF-AUTZ-ADR-1: Op welk niveau worden patronen onderscheiden?](#gf-autz-adr-1-op-welk-niveau-worden-patronen-onderscheiden)
  - [GF-AUTZ-ADR-2: Waarop worden primair en secundair gebruik onderscheiden?](#gf-autz-adr-2-waarop-worden-primair-en-secundair-gebruik-onderscheiden)
  - [GF-AUTZ-ADR-3: Welke kenmerken bepalen de indeling?](#gf-autz-adr-3-welke-kenmerken-bepalen-de-indeling)
  - [GF-AUTZ-ADR-4: Hoe worden transacties gegroepeerd?](#gf-autz-adr-4-hoe-worden-transacties-gegroepeerd)
  - [GF-AUTZ-ADR-5: Welk doel heeft een aanmelding bij een kandidaat?](#gf-autz-adr-5-welk-doel-heeft-een-aanmelding-bij-een-kandidaat)
  - [GF-AUTZ-ADR-6: Welk doel heeft een deeltransactie bij een stelselvoorziening?](#gf-autz-adr-6-welk-doel-heeft-een-deeltransactie-bij-een-stelselvoorziening)
  - [GF-AUTZ-ADR-7: Welk doel heeft een uitwisseling op verzoek van de burger?](#gf-autz-adr-7-welk-doel-heeft-een-uitwisseling-op-verzoek-van-de-burger)
  - [GF-AUTZ-ADR-8: Welk doel heeft uitgifte voor secundair gebruik via de HDAB?](#gf-autz-adr-8-welk-doel-heeft-uitgifte-voor-secundair-gebruik-via-de-hdab)
- [Open punten](#open-punten)
- [Bijlage A: Termen per bron](#bijlage-a-termen-per-bron)
- [Bijlage B: Bronnen](#bijlage-b-bronnen)

# Aanleiding

[GF Authentication](./authentication.html) legt vast namens welke zorgaanbieder een dienstverlener een verzoek doet, en met welk doel (`purpose_of_use`). De eerste toepassingen zijn BgZ en eOverdracht: gericht beschikbaar stellen na een verwijzing of overdracht, alleen met het doel behandeling (`TREAT`). De bron beslist daar op de Task die hij zelf heeft gemaakt ([Authentication for BgZ and eOverdracht](./authentication-bgz-eoverdracht.html#authorization-by-the-resource-server)). Andere uitwisselingen zijn bewust buiten scope gelaten: een bevraging zonder voorafgaande verwijzing, uitwisseling met de burger of een PGO, en secundair gebruik ([notitie, afbakening](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#3-afbakening)).

GF Autorisatie moet die uitwisselingen wel dekken. Daarvoor is eerst een overzicht nodig van alle patronen waarin gegevens worden uitgewisseld, en van de kenmerken waarop de autorisatie verschilt. Push of pull alleen is niet genoeg. Of de bron al heeft besloten, zoals bij een verwijzing; of de patiënt bij de ontvanger al bekend is, wat bij de eerste berichten van een eOverdracht niet zo is; of een vergunning van de HDAB de grondslag is: zulke verschillen bepalen welke regels de bron toepast.

De GISA beschrijft communicatiepatronen als herbruikbare bouwstenen, maar werkt ze nog niet volledig uit, en secundair gebruik nog niet. Dit document vult dat aan, voor autorisatie, met de patronen uit het Landelijk Afsprakenstelsel (de Twiin-ontwikkelsupplementen), NEN 7545, de EU Health Data API, de richtlijnen van TEHDAS2, het afsprakenstelsel van Health-RI, en de generieke functies in deze gids.

# Uitgangspunten

- **De GISA is het referentiekader.** De patronen volgen de twee niveaus van de GISA: basispatronen tussen partijen, en de technische communicatiepatronen tussen IT-systemen ([Bronnen en abstractieniveau](#bronnen-en-abstractieniveau)). Gezondheidsdata wordt eenmalig vastgelegd onder verantwoordelijkheid van de bron, en onder voorwaarden beschikbaar gesteld voor meervoudig gebruik (GIS04). Het GIS ondersteunt een mix van het netwerk-model en het keten-model (A30).
- **De bron beslist.** *"De data-aanbieders moeten controleren of de data-afnemer vanuit hun optiek wel de juiste autorisatie heeft om de gezondheidsdata te mogen ontvangen"* (GISA, H3). *"De PEP bevindt zich altijd bij het dossierhoudende systeem. De PEP kan de beslissing wel delegeren aan een andere component"* (GISA, H7, §7.5.7.3). Een stelselvoorziening die gegevens over bronnen teruggeeft, zoals de NVI, vraagt de bron om een beslissing ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)).
- **Autorisatie op kenmerken en relaties.** Het GIS kiest voor *claim-based access control* (A12): de bron beslist op wat het verzoek meedraagt, zoals de zorgaanbieder, het doel en het mandaat, en op wat hij zelf kent, zoals zijn Task of de vergunning. In de termen van OWASP en NIST is dat *attribute-based access control* (ABAC), aangevuld met de behandelrelatie als *relationship-based access control* (ReBAC) ([Autorisatiekenmerken](#autorisatiekenmerken)).
- **Aansluiten op OWASP.** De indeling volgt de aanbevelingen van de [OWASP Authorization Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html):
  - *Deny by default.* Zonder besluit of bewijs weigert de bron. De NVI behandelt elk antwoord behalve `200 OK` als weigering ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)); zonder bekende keuze van de burger deelt de bron niet ([GF-CDC-ADR-11](./citizen-data-control-adrs.html#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)).
  - *Validate the permissions on every request.* De beslissing voor de NVI vervangt de beslissing bij het verzoek niet, en de bron toetst vóór elke notificatie opnieuw ([CP-PG-6](#cp-pg-6-abonneren-en-notificeren)).
  - *Enforce least privileges.* Een machtiging geldt per doel en rol, en elke transactie draagt alleen wat voor die stap nodig is.
  - *Ensure lookup IDs are not accessible even when guessed.* Een Task-id of een ondoorzichtig patiënt-id geeft geen toegang zonder het besluit dat erbij hoort ([AK-2](#autorisatieklassen)).
  - *Exit safely when authorization checks fail.* Een weigering verraadt niet of er een dossier of een beperking is (EHDS, artikel 8).
  - *Implement appropriate logging.* De bron logt het doel, de afnemer en het besluit ([CP-GF-6](#cp-gf-6-informeren-over-toegang)).
- **De EHDS is de toetssteen.** Elke beslissing is getoetst aan de tekst van de verordening ([Verordening (EU) 2025/327](https://eur-lex.europa.eu/eli/reg/2025/327/oj)). TEHDAS2, Twiin en Health-RI zijn bronnen van patronen en argumenten, geen eisen.
- **Aansluiten op GF Authentication.** Het doel is een code uit de [NL GF Purpose of Use ValueSet](./ValueSet-nl-gf-purpose-of-use-vs.html), en elke code sluit aan op een grondslag ([GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder)). De rol (`user` of `custodian`) zegt aan welke kant de dienstverlener optreedt.
- **Standaarden boven maatwerk.** HL7 v3 ActReason voor het doel, FHIR Task en Subscription voor werkproces en notificaties, en IHE-profielen waar ze bestaan.
- **Dataminimalisatie per stap.** Elke transactie draagt alleen de gegevens die voor die stap nodig zijn (AVG, artikel 5, lid 1, onder c).
- **Onafhankelijk van techniek.** De indeling hangt niet af van het protocol, zoals FHIR REST, IHE MHD of IHE XCA.

# Aannames

Juridische en beleidsmatige keuzes zijn geen ontwerpbeslissingen. De indeling steunt op de volgende uitkomsten; ze zijn nog niet juridisch bevestigd ([Open punten](#open-punten)).

1. **Instemming met een verwijzing of overdracht.** Bij een verwijzing of overdracht ligt de toestemming van de patiënt besloten in zijn instemming met de verwijzing. De bron toetst geen toestemming of beperking opnieuw voordat de ontvanger ophaalt. De grondslag is de verstrekking aan wie rechtstreeks betrokken is bij de behandelingsovereenkomst (WGBO, artikel 7:457, lid 2), zoals in de [notitie over BgZ en eOverdracht](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#4-juridisch-kader).
2. **Aanmelding valt onder de behandeling door de verwijzer.** Vóór de acceptatie of selectie verstrekt de verwijzer een kandidaat alleen de zorgvraag, zonder direct identificerende gegevens. Dat valt onder zijn eigen behandeling: het regelen van vervolgzorg, met instemming van de patiënt met de aanmelding. Pas de geselecteerde ontvanger krijgt de patiënt en het dossier.
3. **Spoed valt buiten zeggenschap.** Bij spoed (`ETREAT`) geldt geen keuze van de burger; de EHDS staat toegang toe als dat nodig is voor een vitaal belang, en die toegang wordt gelogd (artikel 11, lid 5). Dit is aanname 3 van [GF Zeggenschap](./citizen-data-control-adrs.html#aannames).
4. **Bevragen vraagt een behandelrelatie.** Zonder voorafgaande verwijzing is de behandelrelatie tussen de afnemer en de patiënt de grondslag (WGBO, artikel 7:457, lid 2; EHDS, artikel 11, lid 1: *"natural persons under their treatment"*). Hoe de bron die vaststelt, is nog niet bepaald ([notitie, vooruitblik](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#7-vooruitblik-ondersteuning-van-de-usecase-bevraging)).
5. **De burger beperkt zijn eigen toegang niet.** Bij toegang tot en doorgeven van gegevens op verzoek van de burger (`PATRQT`) geldt geen beperking of opt-out: de burger beslist zelf. De grondslag is zijn recht op inzage, afschrift en overdraagbaarheid (AVG, artikelen 15 en 20; WGBO, artikel 7:456; Wabvpz, artikelen 15d en 15ea; EHDS, artikelen 3 en 7). De lidstaat kan de toegang tijdelijk uitstellen (EHDS, artikel 3, lid 3).
6. **Secundair gebruik onder de EHDS alleen met een vergunning of goedgekeurd verzoek.** Een gegevensgebruiker verwerkt gegevens alleen op grond van een vergunning (artikel 68) of een goedgekeurd gegevensverzoek (artikel 69) (artikel 61, lid 1). De bronhouder toetst de opt-out per deelnemer op het moment van levering ([GF-ID-ADR-10](./identification-su-adrs.html#gf-id-adr-10-waar-en-wanneer-vindt-de-zeggenschapscheck-plaats)).
7. **Kwaliteitsregistraties en meldplichten vallen buiten de HDAB.** Een zorgaanbieder verstrekt aan een kwaliteitsregistratie op grond van de Wkkgz (hoofdstuk 2, paragraaf 3), vanaf 1 januari 2027 niet als de cliënt bezwaar heeft gemaakt (artikel 11q, lid 1, onder d). Wettelijke meldplichten, zoals voor infectieziekten, hebben een eigen grondslag. Geen van beide loopt via de HDAB.

# Begrippen

De belangrijkste begrippen in dit document. Begrippen uit andere documenten, zoals bronhouder, PRS en zeggenschapsregister, hebben de betekenis die daar staat.

| Begrip | Betekenis |
|---|---|
| Communicatiepatroon | *"Herbruikbare patronen van uitwisselingen tussen IT-systemen uitgedrukt in een protocol waarmee communicatie tussen de IT-systemen wordt gerealiseerd"* (GISA, begrippenlijst). In dit document: een interactievorm tussen partijen, met een vaste reeks transacties. |
| Basispatroon | Een interactie tussen partijen in het werkproces, zoals *"informatie verstrekken aan, informatie opvragen bij, geïnformeerd worden over, verzoeken aan"* (GISA, H3). |
| Transactie | Eén stap in een patroon tussen twee systemen, met één client en één server, zoals [GF-LOC-4](./localization.html#gf-loc-4-search-localization). Een transactie kan in meer patronen voorkomen. |
| Deeltransactie | Een transactie bij een stelselvoorziening die nodig is voor een andere transactie, zoals een pseudoniem verkrijgen voor een zoekvraag. |
| Stelselvoorziening | Een landelijke voorziening van de generieke functies, zoals de LRZa, de NVI, de PRS en het zeggenschapsregister. |
| Bron | De partij die de gegevens heeft en beschikbaar stelt: de bronhouder of verwijzer, met zijn dienstverlener. |
| Afnemer | De partij die gegevens opvraagt of ontvangt: een zorgaanbieder, de burger, of bij secundair gebruik een gegevensgebruiker of de SPE. |
| Verwijzer en uitvoerder | De zorgaanbieder die een verzoek doet (*placer*), en de zorgaanbieder die het uitvoert (*fulfiller*), zoals in de TA Workflow van Twiin. |
| Kandidaat | Een zorgaanbieder die een verzoek ontvangt, maar nog niet is geselecteerd en het nog niet heeft geaccepteerd. |
| Voorafgaand besluit | Het besluit dat een uitwisseling mag, genomen vóór de transactie: door de bron (verwijzing, overdracht, verstrekking), de HDAB (vergunning), de burger (verzoek) of de wet. Zonder voorafgaand besluit beslist de bron bij het verzoek. Wie besloot, is vaak een ander dan wie het verzoek stuurt. |
| Notified pull | De bron notificeert dat gegevens beschikbaar zijn, en de ontvanger haalt ze op. In NEN 7545: *gericht beschikbaar stellen*. |
| Indexed pull | De afnemer zoekt eerst in een index welke bronnen gegevens hebben, en bevraagt die bronnen daarna. In de GISA: *ongerichte (geïndexeerde) meervoudige bevraging*. |
| Purpose of use | Het doel van een transactie, als code uit HL7 v3 ActReason, zoals `TREAT`. Elke code sluit aan op een grondslag. |
| Machtigingscode | `<doel>-<rol>`, zoals `TREAT-user` ([GF Authentication](./authentication.html#mandate-codes)). |
| Autorisatiekenmerk | Een eigenschap van een transactie die bepaalt hoe de bron beslist ([Autorisatiekenmerken](#autorisatiekenmerken)). |
| Autorisatieklasse | Een groep transacties met dezelfde beslisregel ([Autorisatieklassen](#autorisatieklassen)). |
| Bewijs | Wat de bron controleert om te beslissen: zijn eigen Task, een vergunning, een verzoek of verklaring van de HDAB, een verzoek van de burger, of een claim van de afnemer. Samen met het voorafgaand besluit één kenmerk (K8). |
| PEP en PDP | Het *Policy Enforcement Point* dwingt een beslissing af; het *Policy Decision Point* neemt haar. Volgens de GISA zit het PEP altijd bij het dossierhoudende systeem, dat de beslissing kan delegeren (H7, §7.5.7.3). |
| ABAC en ReBAC | *Attribute-based access control*: beslissen op kenmerken van het subject, de actie, het object en de omgeving ([NIST SP 800-162](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-162.pdf)). *Relationship-based access control*: beslissen op de relatie tussen subject en object, zoals een behandelrelatie. OWASP raadt beide aan boven rollen alleen. |
| Object-, eigenschap- en functieniveau | De drie niveaus van autorisatie in de OWASP API Security Top 10 (2023): mag de afnemer dit object (API1), deze velden (API3), en deze handeling (API5)? |
| STRIDE | Een indeling van dreigingen: *Spoofing*, *Tampering*, *Repudiation*, *Information disclosure*, *Denial of service* en *Elevation of privilege*. |
| Gegevensvergunning | De vergunning waarmee de HDAB toegang geeft tot gegevens in een SPE (EHDS, artikel 68). |
| Gegevensverzoek | Een verzoek aan de HDAB om een antwoord in anonieme, statistische vorm (EHDS, artikel 69). |

# Bronnen en abstractieniveau

**De GISA.** De architectuur van het Gezondheidsinformatiestelsel ([GISA Publicatie 2027](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/overview?homepageId=1886357391)) beschrijft interacties op twee niveaus:
- *Basispatronen tussen partijen.* Er zijn twee soorten interacties: werkprocesinteracties, *"ter coördinatie van de samenwerking"*, en het delen van gezondheidsdata. Ze bestaan uit *"een beperkt aantal basispatronen"*: *"informatie verstrekken aan, informatie opvragen bij, geïnformeerd worden over, verzoeken aan"* ([H3](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921679), §3.4.2.6, voetnoot 7).
- *Communicatiepatronen tussen IT-systemen.* Het GIS beschrijft *"welke gestandaardiseerde interactiepatronen (communicatiepatronen) tussen IT-systemen deze kunnen worden ondersteund"*: *"push, pull, retrieve, query, notify, subscribe"* (H3, §3.4.2.7, voetnoot 8).

De GISA noemt daarnaast:
- *Netwerk-model en keten-model.* In het netwerk-model blijft data bij de bron en wordt ze opgevraagd als de afnemer die nodig heeft; in het keten-model (estafette-model) wordt data verstrekt, en is de ontvangst *"een aanleiding om een taak te gaan uitvoeren"*. Het estafette-model kan een partij activeren met een notificatie, waarna die opvraagt volgens het netwerk-model ([H4](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921844), §4.1; principe A30).
- *Notified pull en indexed pull.* Het sequentiediagram voor *Toegang tot gegevens voor zorgmedewerkers* onderscheidt twee manieren van beschikbaar stellen: de beschikbaarheid notificeren (notified pull), of de locatie publiceren bij een index (indexed pull) ([H7](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921969), §7.4.2). *"Bij een verwijzing van een cliënt kan de vindplaats van de zorggegevens worden meegegeven, in de vorm van een notificatie met autorisatie. Zonder verwijzing kan de zorgmedewerker ook met succes een opvraging doen, wanneer de dossierhouder voorafgaand aan deze opvraging de gegevens bij een index heeft opgegeven"* (H7, §7.5.2.2).
- *Gericht en ongericht bevragen.* De functie Verzamelen is het *"gericht of geïndexeerd opvragen"* bij één of meer bronnen; de initiator van een *"ongerichte meervoudige bevraging"* consolideert de antwoorden (principe A63) ([H5](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921900), §5.2.1).
- *Families van use-cases uit de EHDS* (H7, §7.2). Voor primair gebruik: vastleggen, toegang en uitwisseling voor zorgmedewerkers, toegang voor burgers, overige rechten van burgers, en grensoverschrijdend gebruik. Voor secundair gebruik: vindbaar maken, verzoeken tot toegang, leveren en ontvangen, toegang via de SPE, publiceren van resultaten, rechten van burgers, en ondersteunende use-cases.

De GISA werkt de basispatronen niet verder uit dan deze opsomming, en noemt §4.1 *"voorlopig"*. Zij beperkt zich *"tot primair gebruik van data"* (H4); secundair gebruik volgt in een latere versie. Er is geen overzichtspagina met alle patronen.

**Het abstractieniveau van dit document.** Een communicatiepatroon is hier een basispatroon uit de GISA, met de technische realisatie die bepaalt welke transacties er zijn. Een patroon is dus geen zorgtoepassing (zoals eOverdracht) en geen protocol (zoals IHE MHD): één zorgtoepassing kan meer patronen gebruiken, en één patroon kan in meer protocollen worden gerealiseerd ([GF-AUTZ-ADR-1](#gf-autz-adr-1-op-welk-niveau-worden-patronen-onderscheiden)). De patronen voor secundair gebruik volgen de families uit H7, §7.2.

**Andere bronnen.** Voor de transacties binnen de patronen gebruikt dit document:
- *NEN 7545.* De norm voor de eOverdracht onderscheidt gericht beschikbaar stellen (usecase 1), gericht bevragen (usecase 2) en aanmelden (usecase 3). Gericht verzenden (push) is in de norm één realisatie van gericht beschikbaar stellen.
- *Twiin-ontwikkelsupplement.* De [TTA Harmonized Notified Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-tta-fhir-harmonized-notified-pull-v2-x) bestaat uit de [TA Notifications](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-1-ta-notifications-v0-10), de [TA Workflow](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-2-ta-workflow-v0-6) en de [TA Notified Pull – Exchange and Transfer](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-3-ta-notified-pull-exchange-and-transfer). Daarnaast zijn er de [TTA FHIR Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-3-tta-fhir-pull) (gerichte bevraging) en de [TTA SOAP Indexed Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-2-1-tta-soap-indexed-pull). De TA Workflow kent een *Single Fulfiller Pattern*, waarin de verwijzer de uitvoerder al kent, en een *Multiple Fulfillers Pattern*, waarin een kandidaat vóór de selectie alleen een ondoorzichtig patiënt-id ziet.
- *EU Health Data API.* De [EU Health Data API](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/priority-categories.html) (ballotversie) werkt de prioritaire categorieën van de EHDS uit als bevraging: zoeken en ophalen met IHE MHD (ITI-67, ITI-68), na het opzoeken van de patiënt met PDQm (ITI-78). Publiceren (ITI-105) is optioneel. Doel, toestemming en behandelrelatie laat zij aan de lidstaat ([Authorization](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/authorization.html)).
- *TEHDAS2.* De richtlijnen voor HDAB's en bronhouders beschrijven de stromen voor secundair gebruik: de catalogus ([D5.3](https://tehdas.eu/wp-content/uploads/2025/09/d5.3-technical-specification-for-health-data-access-bodies-on-the-national-metadata-catalogue.pdf)), aanvragen en vergunningen ([D6.3](https://tehdas.eu/wp-content/uploads/2026/05/d6.3-guideline-for-health-data-access-bodies-on-the-procedures-and-formats-for-data-access.pdf)), levering door de bronhouder met push, pull, notified pull of *drop* ([D6.1](https://tehdas.eu/wp-content/uploads/2026/06/d6.1-guideline-for-health-data-holders-on-making-personal-and-non-personal-electronic-health-data-available-for-reuse.pdf), §4.2.1), de SPE en gefedereerde analyse ([D7.4](https://tehdas.eu/wp-content/uploads/2026/06/d7.4-technical-specification-for-health-data-access-bodies-on-the-implementation-of-secure-processing-environments.pdf)), koppelen ([D7.5](https://tehdas.eu/wp-content/uploads/2026/11/d7.5-guideline-for-health-data-access-bodies-on-linkage-of-health-datasets.pdf)) en de opt-out ([D8.1](https://tehdas.eu/wp-content/uploads/2026/06/d8.1-guideline-for-health-data-access-bodies-on-implementing-opt-out-from-the-secondary-use-of-health-data.pdf)).
- *Health-RI.* Het [Health-RI Afsprakenstelsel](https://health-ri.atlassian.net/wiki/spaces/HNG) (versie 5) beschrijft verhaallijnen: data zoeken, data aanvragen, toegang verlenen, centraal analyseren, gefedereerd analyseren en data beschikbaar maken.
- *Deze gids.* [GF Authentication](./authentication.html), [GF Localization](./localization.html), [GF Pseudonymisation](./pseudonymisation.html), [GF Citizen Data Control](./citizen-data-control.html), [GF Care Service Directory](./csd.html) en [Identificatie voor Secundair Gebruik](./identification-su.html).

[Bijlage A](#bijlage-a-termen-per-bron) zet de termen van deze bronnen naast elkaar.

# Communicatiepatronen

## Overzicht

De tabel noemt alle patronen, met het basispatroon uit de GISA en de technische realisatie. De patronen voor primair gebruik (CP-PG) en secundair gebruik (CP-SG) gebruiken de ondersteunende patronen (CP-GF) van de generieke functies.

| Patroon | Basispatroon (GISA) | Technische realisatie | Voorbeelden |
|---|---|---|---|
| [CP-PG-1](#cp-pg-1-verzoeken-aan-aanmelden-en-verwijzen) Verzoeken aan | verzoeken aan | notify en pull van een Task (werkproces) | aanmelding eOverdracht, verwijzing, opnameverzoek |
| [CP-PG-2](#cp-pg-2-gericht-beschikbaar-stellen-notified-pull) Gericht beschikbaar stellen | informatie verstrekken aan | notified pull | BgZ bij verwijzing, overdrachtsbericht eOverdracht |
| [CP-PG-3](#cp-pg-3-gericht-verzenden-push) Gericht verzenden | informatie verstrekken aan | push (keten-model) | e-recept naar de apotheek, laboratoriumuitslag naar de aanvrager |
| [CP-PG-4](#cp-pg-4-gericht-bevragen-pull) Gericht bevragen | informatie opvragen bij | pull: query en retrieve | huisarts bevraagt het ziekenhuis, spoedeisende hulp |
| [CP-PG-5](#cp-pg-5-bevragen-na-lokaliseren-indexed-pull) Bevragen na lokaliseren | informatie opvragen bij | indexed pull | Medicatieoverdracht, beeldbeschikbaarheid |
| [CP-PG-6](#cp-pg-6-abonneren-en-notificeren) Abonneren en notificeren | geïnformeerd worden over | subscribe en notify | nieuwe laboratoriumuitslag, gewijzigde patiëntgegevens |
| [CP-PG-7](#cp-pg-7-toegang-door-de-burger) Toegang door de burger | informatie opvragen bij | pull via PGO, MGO of toegangsdienst | inzage, afschrift (EHDS, artikel 3) |
| [CP-PG-8](#cp-pg-8-doorgeven-op-verzoek-van-de-burger) Doorgeven op verzoek van de burger | informatie verstrekken aan | push of pull, op verzoek van de burger | overdraagbaarheid (artikel 7), aanvullen (artikel 5), wellness-app (artikel 48) |
| [CP-PG-9](#cp-pg-9-grensoverschrijdend-bevragen) Grensoverschrijdend bevragen | informatie opvragen bij | pull via de nationale contactpunten (MyHealth@EU) | patiëntsamenvatting in het buitenland |
| [CP-GF-1](#cp-gf-1-adresseren) Adresseren | – | publiceren en repliceren | LRZa |
| [CP-GF-2](#cp-gf-2-lokaliseren) Lokaliseren | – | registreren, zoeken, autorisatiebeslissing | NVI |
| [CP-GF-3](#cp-gf-3-zeggenschap) Zeggenschap | – | vastleggen en raadplegen | zeggenschapsregister |
| [CP-GF-4](#cp-gf-4-pseudonimiseren) Pseudonimiseren | – | pseudoniem verkrijgen, omzetten, terugzetten | PRS |
| [CP-GF-5](#cp-gf-5-machtigen-en-authenticeren) Machtigen en authenticeren | – | mandaat en token | GF Authentication |
| [CP-GF-6](#cp-gf-6-informeren-over-toegang) Informeren over toegang | geïnformeerd worden over | push naar de burger | EHDS, artikel 9 |
| [CP-SG-1](#cp-sg-1-vindbaar-maken) Vindbaar maken | informatie verstrekken aan | publiceren in de catalogus, zoeken | datasetbeschrijving (artikel 77) |
| [CP-SG-2](#cp-sg-2-toegang-aanvragen) Toegang aanvragen | verzoeken aan | aanvraag, afstemming en besluit | vergunning (artikel 67, 68) |
| [CP-SG-3](#cp-sg-3-haalbaarheid-bepalen) Haalbaarheid bepalen | informatie opvragen bij | cohort definiëren en tellen | aantal deelnemers per bronhouder |
| [CP-SG-4](#cp-sg-4-leveren-en-ontvangen) Leveren en ontvangen | informatie verstrekken aan | push, pull of notified pull naar de SPE | datauitgifte (artikel 60, 68) |
| [CP-SG-5](#cp-sg-5-analyseren-in-de-spe) Analyseren in de SPE | – | inloggen, analyseren, resultaten vrijgeven | onderzoek in de SPE (artikel 73) |
| [CP-SG-6](#cp-sg-6-gefedereerd-analyseren) Gefedereerd analyseren | informatie opvragen bij | algoritme naar de data | *data visiting* |
| [CP-SG-7](#cp-sg-7-statistisch-antwoord) Statistisch antwoord | informatie opvragen bij | gegevensverzoek, anoniem antwoord | artikel 69 |
| [CP-SG-8](#cp-sg-8-nevenbevinding-terugmelden) Nevenbevinding terugmelden | geïnformeerd worden over | melding en re-identificatie | artikel 58, lid 3, en 61, lid 5 |
| [CP-SG-9](#cp-sg-9-verstrekken-op-grond-van-de-wet) Verstrekken op grond van de wet | informatie verstrekken aan | push, periodiek | kwaliteitsregistratie (Wkkgz), meldplicht |

Buiten de lijst valt het vastleggen van gegevens binnen één zorgaanbieder (GISA H7, §7.2): daarbij is er geen uitwisseling tussen partijen.

## Primair gebruik

Per patroon staan de transacties (T-…), voorbeelden, en wat het patroon voor autorisatie bijzonder maakt. De transacties zelf staan in [Transacties en hun indeling](#transacties-en-hun-indeling).

### CP-PG-1: Verzoeken aan (aanmelden en verwijzen)

Een werkprocesinteractie: de verwijzer vraagt een andere zorgaanbieder om zorg over te nemen of uit te voeren. De verwijzer maakt een Task bij zichzelf, notificeert de (kandidaat-)uitvoerder, en die leest het verzoek en geeft zijn antwoord in de Task. Is de uitvoerder al bekend (*Single Fulfiller Pattern*), dan gaat het verzoek direct over in [CP-PG-2](#cp-pg-2-gericht-beschikbaar-stellen-notified-pull). Zijn er meer kandidaten (*Multiple Fulfillers Pattern*), zoals bij zorgbemiddeling voor een eOverdracht, dan kiest de verwijzer eerst één kandidaat.

**Transacties.** [T-PG-1](#transacties-voor-primair-gebruik) notificeren, T-PG-2 verzoek lezen, T-PG-3 taakstatus bijwerken.

**Voorbeelden.** De aanmelding bij een eOverdracht (NEN 7545, usecase 3), een verwijzing met BgZ, een opnameverzoek in de langdurige zorg, transmurale verwijsorders.

**Voor autorisatie.** Bij meer kandidaten kent de ontvanger de patiënt nog niet. Een kandidaat heeft nog geen behandelrelatie, en ziet daarom alleen de zorgvraag en een ondoorzichtig patiënt-id, geen BSN en geen dossier (TA Workflow, *Patient context and readability*). Bij één, al gekozen uitvoerder is de patiënt, met het BSN, vanaf het begin leesbaar (TA Notified Pull – Exchange and Transfer). De verwijzer controleert de fase op zijn eigen Task: `Task.code` `request-fulfillment` voor een kandidaat, `fulfill` na de selectie. Het doel is ook in de kandidaatfase `TREAT` ([GF-AUTZ-ADR-5](#gf-autz-adr-5-welk-doel-heeft-een-aanmelding-bij-een-kandidaat)).

```mermaid
sequenceDiagram
    participant V as Verwijzer (bron)
    participant A as Kandidaat A
    participant B as Kandidaat B

    Note over V: Task per kandidaat<br/>(request-fulfillment)
    V->>A: T-PG-1 Notificeren (verwijzing naar Task)
    V->>B: T-PG-1 Notificeren (verwijzing naar Task)
    A->>V: T-PG-2 Verzoek lezen
    V-->>A: Zorgvraag en ondoorzichtig patient-id<br/>(geen BSN, geen dossier)
    B->>V: T-PG-2 Verzoek lezen
    V-->>B: Zorgvraag en ondoorzichtig patient-id
    A->>V: T-PG-3 Taakstatus bijwerken (kan leveren)
    Note over V: Selecteert A<br/>Task A wordt fulfill, Task B vervalt
    V->>A: T-PG-1 Notificeren (Task gewijzigd)
    V->>B: T-PG-1 Notificeren (Task geannuleerd)
    A->>V: T-PG-4 Ophalen bij de Task (CP-PG-2)
    V-->>A: Patient met BSN en overdrachtsgegevens
    A->>V: T-PG-3 Taakstatus bijwerken (accepted)
```

### CP-PG-2: Gericht beschikbaar stellen (notified pull)

De bron stelt gegevens beschikbaar voor één, benoemde ontvanger. Hij notificeert de ontvanger met een verwijzing naar zijn Task, en de ontvanger haalt de patiënt en de gegevens op die de Task noemt (`Task.focus`, `Task.input`). Dit is de *"notificatie met autorisatie"* uit de GISA, en het patroon van de [TA Notified Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-3-ta-notified-pull-exchange-and-transfer).

**Transacties.** T-PG-1 notificeren, T-PG-4 ophalen bij de Task, T-PG-3 taakstatus bijwerken.

**Voorbeelden.** BgZ bij een verwijzing, het overdrachtsbericht van de eOverdracht, en de overdracht van een opgenomen patiënt tussen ziekenhuizen (medische en verpleegkundige overdracht samen).

**Voor autorisatie.** De bron heeft met zijn notificatie al besloten. Bij het ophalen controleert hij alleen dat het verzoek bij zijn Task hoort, en dat de ontvanger de eigenaar van de Task is ([Authentication for BgZ and eOverdracht](./authentication-bgz-eoverdracht.html#authorization-by-the-resource-server)). Het ophalen is technisch een pull, maar het besluit lag al bij de bron. De ontvanger heeft een startende behandelrelatie ([aanname 1](#aannames)).

### CP-PG-3: Gericht verzenden (push)

De bron verstuurt de gegevens zelf naar één, benoemde ontvanger, in het keten-model: de ontvangst is voor de ontvanger de aanleiding om een taak uit te voeren. De gegevens zijn daarna bij de bron niet meer op te vragen. In de TA Notifications is dit een notificatie met de volledige inhoud (*full-resource*).

**Transacties.** T-PG-5 verzenden met inhoud.

**Voorbeelden.** Het e-recept van de huisarts aan de apotheek (GISA, H4), een laboratoriumuitslag aan de aanvrager, een ontslagbericht.

**Voor autorisatie.** De verzender beslist vóór het verzenden, en de ontvanger beslist of hij het bericht aanneemt. De ontvanger kan de patiënt nog niet kennen, zoals een apotheek bij een eerste recept. De verzender controleert vooraf wie de ontvanger is, via de [Care Service Directory](./csd.html).

### CP-PG-4: Gericht bevragen (pull)

De afnemer weet bij welke bron de gegevens liggen, en vraagt ze op zonder voorafgaande notificatie. Hij zoekt eerst de patiënt op, en daarna de gegevens. Dit is *"bevragen"* in de GISA (H7, §7.5.4.2), *gericht bevragen* in NEN 7545 (usecase 2), de [TTA FHIR Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-3-tta-fhir-pull) van Twiin, en het hoofdpatroon van de EU Health Data API.

**Transacties.** T-PG-6 patiënt opzoeken, T-PG-7 gegevens bevragen.

**Voorbeelden.** Een huisarts bevraagt het ziekenhuis waar zijn patiënt onder behandeling is; een SEH-arts bevraagt bekende bronnen bij spoed (`ETREAT`); een specialist vraagt een medicatieoverzicht op.

**Voor autorisatie.** De bron heeft nog niet besloten. Hij moet bij het verzoek vaststellen of de afnemer de patiënt behandelt ([aanname 4](#aannames)), en de beperking van de burger toepassen (EHDS, artikel 8; [GF Citizen Data Control](./citizen-data-control.html#evaluating-a-consent)). Bij spoed geldt geen beperking, maar wordt de toegang gelogd en zichtbaar voor de burger (artikel 11, lid 5). De lidstaat bepaalt welke categorieën zorgverleners welke gegevens zien (artikel 11, lid 3).

### CP-PG-5: Bevragen na lokaliseren (indexed pull)

De afnemer weet niet bij welke bronnen gegevens liggen. Hij zoekt ze eerst in de NVI ([CP-GF-2](#cp-gf-2-lokaliseren)), en bevraagt daarna elke gevonden bron gericht ([CP-PG-4](#cp-pg-4-gericht-bevragen-pull)). De NVI vraagt elke bron vooraf om een autorisatiebeslissing, en geeft alleen de bronnen terug die toestaan. De GISA noemt dit de *"ongerichte (geïndexeerde) meervoudige bevraging"*; Twiin de [Indexed Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-2-1-tta-soap-indexed-pull).

**Transacties.** T-GF-5 pseudoniem verkrijgen, T-GF-10 lokaliseren, T-GF-11 autorisatiebeslissing, daarna T-PG-6 en T-PG-7 per bron.

**Voorbeelden.** Medicatieoverdracht, beeldbeschikbaarheid in de radiologie, acute zorg.

**Voor autorisatie.** De bron beslist twee keer: eerst in de autorisatiebeslissing voor de NVI, dan bij elk verzoek. De beslissing voor de NVI vervangt die bij het verzoek niet ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)). De NVI kent de patiënt alleen onder een pseudoniem, en de bron ontvangt alleen zijn eigen patiënt-id.

### CP-PG-6: Abonneren en notificeren

De afnemer vraagt de bron om hem te informeren als er iets verandert, en haalt daarna op wat nieuw is. Dit is *"geïnformeerd worden over"* in de GISA, en een abonnement dat de ontvanger zelf start (*receiver-initiated*) in de TA Notifications.

**Transacties.** T-PG-8 abonneren, T-PG-1 notificeren, T-PG-7 gegevens bevragen.

**Voorbeelden.** Een nieuwe laboratoriumuitslag, gewijzigde patiëntgegevens, de status van een verwijzing.

**Voor autorisatie.** Het abonnement is een bevraging vooraf: de bron beslist bij het abonneren zoals bij [CP-PG-4](#cp-pg-4-gericht-bevragen-pull). Elke notificatie is daarna een verstrekking na besluit van de bron. Daarom toetst de bron vlak vóór elke notificatie opnieuw of die nog mag (TA Notifications, *Implementation Obligations*), want de beperking van de burger of de behandelrelatie kan intussen zijn veranderd.

### CP-PG-7: Toegang door de burger

De burger, of zijn vertegenwoordiger, bekijkt of downloadt zijn eigen gegevens, via een PGO, een app voor Mijn Gezondheidsoverzicht (MGO) of een andere toegangsdienst (EHDS, artikelen 3 en 4). De GISA noemt dit de use-casefamilie *Toegang tot gegevens voor burgers* (H7, §7.2); uitwisseling met de burger loopt via een PGO of MGO die voldoet aan het MedMij-afsprakenstelsel (principe GIS.07-10).

**Transacties.** T-PG-9 opvragen door de burger, en eventueel T-GF-10 lokaliseren (met het doel `PATRQT`).

**Voorbeelden.** Inzage in de eigen patiëntsamenvatting, een afschrift van uitslagen.

**Voor autorisatie.** De burger is zelf de afnemer. De bron controleert de authenticatie van de burger (DigiD of de Europese digitale identiteit, artikel 16), en bij een vertegenwoordiger de machtiging (artikel 4, lid 2). Een beperking of opt-out geldt niet ([aanname 5](#aannames)); de bron kan wel de toegang tot een uitslag tijdelijk uitstellen (artikel 3, lid 3).

### CP-PG-8: Doorgeven op verzoek van de burger

De burger laat gegevens doorgeven, of levert ze zelf aan. Er zijn drie varianten:
- *Doorgeven aan een zorgaanbieder van zijn keuze* (EHDS, artikel 7, lid 1): de burger vraagt bron A om gegevens te verstrekken aan zorgaanbieder B, of geeft B toegang. Technisch is dat [CP-PG-2](#cp-pg-2-gericht-beschikbaar-stellen-notified-pull) of [CP-PG-3](#cp-pg-3-gericht-verzenden-push).
- *Zelf aanleveren* (artikel 5, en artikel 7, lid 4): de burger voegt informatie toe aan zijn dossier, of geeft een gedownloade kopie aan een zorgaanbieder.
- *Gegevens uit een wellness-app* (artikel 48, lid 2): alleen na toestemming van de burger, voor de categorieën die hij kiest.

**Transacties.** T-PG-10 doorgeven op verzoek van de burger, T-PG-11 aanleveren door de burger.

**Voor autorisatie.** Het bewijs is het verzoek van de burger, niet een verwijzing of een behandelrelatie. De ontvangende zorgaanbieder heeft soms nog geen behandelrelatie. Het doel is `PATRQT` ([GF-AUTZ-ADR-7](#gf-autz-adr-7-welk-doel-heeft-een-uitwisseling-op-verzoek-van-de-burger)). Bij het aanleveren beslist de ontvanger of hij de gegevens aanneemt; ze blijven herkenbaar als ingevoerd door de burger (artikel 5).

### CP-PG-9: Grensoverschrijdend bevragen

Een zorgverlener in een andere lidstaat bevraagt gegevens van een Nederlandse patiënt, of andersom, via de nationale contactpunten van MyHealth@EU (EHDS, artikelen 11, lid 2, en 23). Aan de Nederlandse kant is het nationale contactpunt de afnemer bij de bron (artikel 23, lid 5). De GISA noemt de families *Toegang en gegevensverkeer van en naar het buitenland* (H7, §7.2), maar werkt ze nog niet uit.

**Transacties.** T-PG-12 grensoverschrijdend bevragen.

**Voor autorisatie.** De buitenlandse zorgverlener heeft geen URA en geen mandaat volgens GF Authentication. Het nationale contactpunt treedt op als tussenpartij. De regels voor welke zorgverlener welke gegevens ziet, zijn die van de lidstaat van behandeling (artikel 11, lid 4). Een beperking van de burger geldt ook voor zorgaanbieders over de grens ([GF-CDC-ADR-2](./citizen-data-control-adrs.html#gf-cdc-adr-2-hoe-gelden-keuzes-voor-zorgaanbieders-in-andere-lidstaten)).

## Ondersteunende patronen

De generieke functies zijn deelfuncties in de patronen hierboven en hieronder (GISA, H7, §7.4.2: authenticeren, autoriseren, toestemming, lokaliseren, adresseren). Hun transacties zijn meestal deeltransacties: ze hebben het doel van de transactie waarvoor ze nodig zijn ([GF-AUTZ-ADR-6](#gf-autz-adr-6-welk-doel-heeft-een-deeltransactie-bij-een-stelselvoorziening)).

### CP-GF-1: Adresseren

Een dienstverlener publiceert de organisaties, diensten en endpoints van een zorgaanbieder in de LRZa, en houdt een lokale kopie bij ([GF Care Service Directory](./csd.html)). Transacties: T-GF-1 publiceren, T-GF-2 repliceren. Er zijn geen patiëntgegevens; het doel is `HSYSADMIN`.

### CP-GF-2: Lokaliseren

Een bron registreert bij de NVI dat hij gegevens van een patiënt heeft (in de GISA: *"publiceren lokatie"*). Een afnemer zoekt in de NVI welke bronnen gegevens hebben, en de NVI vraagt elke bron om een autorisatiebeslissing ([GF Localization](./localization.html)). Transacties: T-GF-9 registreren, T-GF-10 lokaliseren, T-GF-11 autorisatiebeslissing, met T-GF-5 voor het pseudoniem. De NVI accepteert de doelen `TREAT`, `ETREAT`, `PATRQT`, `HRESCH` en `HQUALIMP`; lokaliseren voor secundair gebruik gebeurt op grond van de vergunning ([SG-ID-5](./identification-su.html#sg-id-5-lokalisatie)).

### CP-GF-3: Zeggenschap

De burger legt zijn keuzes vast in het zeggenschapsregister, en een bron raadpleegt ze voordat hij gegevens beschikbaar stelt ([GF Citizen Data Control](./citizen-data-control.html)). Transacties: T-GF-12 keuzes vastleggen, T-GF-13 zeggenschapscheck. Het register geeft per doel de consent die erbij hoort: voor primair gebruik (`TREAT`) of voor secundair gebruik (`HRESCH`, `HQUALIMP`).

### CP-GF-4: Pseudonimiseren

Een client verkrijgt een pseudoniem voor een ontvanger, zoals de NVI of het zeggenschapsregister ([GF Pseudonymisation](./pseudonymisation.html)). Bij secundair gebruik verkrijgt een bronhouder zonder BSN een pseudo-BSN, en zet de PRS dat om voor de SPE of terug na een nevenbevinding ([Identificatie voor Secundair Gebruik](./identification-su.html)). Transacties: T-GF-5 tot en met T-GF-8.

### CP-GF-5: Machtigen en authenticeren

Een dienstverlener verkrijgt een mandaat van de zorgaanbieder, en vraagt bij elke transactie een token aan, met het doel en het mandaat ([GF Authentication](./authentication.html)). Transacties: T-GF-3 mandaat verkrijgen, T-GF-4 token aanvragen.

### CP-GF-6: Informeren over toegang

De burger heeft recht op informatie over elke toegang tot zijn gegevens: wie, wanneer en welke gegevens, ook bij toegang ondanks een beperking (EHDS, artikel 9). Volgens de GISA verstuurt de bronhouder die melding (principe GIS-05.3); de route naar de burger is nog niet uitgewerkt. Transactie: T-GF-14. Dit patroon bepaalt welke kenmerken een bron moet loggen: het doel, de afnemer, en het bewijs, zoals de Task of de vergunning.

## Secundair gebruik

De patronen volgen de families uit de GISA (H7, §7.2), uitgewerkt met TEHDAS2, Health-RI en [Identificatie voor Secundair Gebruik](./identification-su.html). Het overzicht toont de belangrijkste stromen bij uitgifte via de HDAB.

```mermaid
flowchart LR
    burger([Burger]) -- "T-GF-12 keuzes" --> zr[(Zeggenschaps-<br/>register)]
    bh[Bronhouder] -- "T-SG-1 datasetbeschrijving" --> cat[(Catalogus)]
    gg[Gegevensgebruiker] -- "T-SG-2 zoeken" --> cat
    gg -- "T-SG-3 aanvraag" --> hdab[HDAB]
    hdab -- "T-SG-4 afstemmen" --> bh
    hdab -- "T-SG-5 vergunning" --> gg
    hdab -- "T-SG-7 verzoek om gegevens" --> bh
    bh -- "T-GF-13 zeggenschapscheck" --> zr
    bh -- "T-GF-7 omzetten" --> prs[PRS]
    bh -- "T-SG-8 leveren" --> spe[(SPE)]
    gg -- "T-SG-11 analyseren" --> spe
    spe -- "T-SG-12 resultaten" --> gg
    gg -- "T-SG-15 nevenbevinding" --> hdab
```

### CP-SG-1: Vindbaar maken

De bronhouder beschrijft zijn datasets in de nationale catalogus van de HDAB, en controleert die beschrijving ten minste jaarlijks (EHDS, artikel 60, lid 3, en artikel 77). De beschrijving volgt HealthDCAT-AP ([TEHDAS2 D5.3](https://tehdas.eu/wp-content/uploads/2025/09/d5.3-technical-specification-for-health-data-access-bodies-on-the-national-metadata-catalogue.pdf)). In het afsprakenstelsel van Health-RI haalt de catalogus de beschrijvingen op bij *FAIR Data Points* ([Data zoeken in metadata](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718435)). Een gegevensgebruiker doorzoekt de catalogus.

**Transacties.** T-SG-1 datasetbeschrijving publiceren, T-SG-2 catalogus doorzoeken.

**Voor autorisatie.** Er zijn geen persoonsgegevens. De bronhouder publiceert met `HRESCH-custodian` ([Mandate codes](./authentication.html#mandate-codes)).

### CP-SG-2: Toegang aanvragen

De gegevensgebruiker dient een aanvraag (artikel 67) of een gegevensverzoek (artikel 69) in bij de HDAB, met het doel uit artikel 53. De HDAB stemt de haalbaarheid en de kosten af met de bronhouders, beslist, en geeft een vergunning af (artikel 68). Bij meer lidstaten loopt de aanvraag via HealthData@EU ([TEHDAS2 D6.3](https://tehdas.eu/wp-content/uploads/2026/05/d6.3-guideline-for-health-data-access-bodies-on-the-procedures-and-formats-for-data-access.pdf)).

**Transacties.** T-SG-3 aanvraag indienen, T-SG-4 afstemmen met de bronhouder, T-SG-5 besluit en vergunning.

**Voor autorisatie.** Er zijn geen gegevens van deelnemers. De vergunning is het bewijs voor alle volgende patronen. Zij noemt onder meer de gegevens en de bronnen, het doel, of een uitzondering op de opt-out is toegepast, en de personen die toegang krijgen (artikel 68, lid 10).

### CP-SG-3: Haalbaarheid bepalen

De gegevensgebruiker laat de bronhouder tellen hoeveel deelnemers aan zijn criteria voldoen, voordat hij een vergunning voor de levering aanvraagt. Hij maakt bij de bronhouder een cohort met alleen criteria; de bronhouder bepaalt de leden, past de opt-out toe, en geeft alleen het aantal terug. Dit volgt de *group export* van [HL7 FHIR Bulk Data Access](https://hl7.org/fhir/uv/bulkdata/STU3/en). In TEHDAS2 stemt de HDAB de haalbaarheid af met de bronhouder.

**Transacties.** T-SG-6 cohort tellen.

**Voor autorisatie.** De gegevensgebruiker ziet geen persoonsgegevens, alleen een aantal. Een kleine telling kan wel herleidbaar zijn; de bronhouder houdt een minimumaantal aan. Het bewijs is een vergunning voor de haalbaarheidsfase.

### CP-SG-4: Leveren en ontvangen

Na de vergunning vraagt de HDAB de gegevens op bij de bronhouder (artikel 60, lid 1, en artikel 68, lid 7). De bronhouder controleert per deelnemer de opt-out, laat de PRS het pseudo-BSN omzetten naar het pseudo-BSN voor de vergunning, en levert aan de SPE (artikel 73, lid 2) ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)). De levering kan een push zijn, een pull door de SPE of de gegevensgebruiker, een notified pull, of een *drop* ([TEHDAS2 D6.1](https://tehdas.eu/wp-content/uploads/2026/06/d6.1-guideline-for-health-data-holders-on-making-personal-and-non-personal-electronic-health-data-available-for-reuse.pdf), §4.2.1). Bij een pull gebruikt de afnemer bijvoorbeeld `$export` uit FHIR Bulk Data. Een vertrouwde derde partij of de HDAB kan gegevens van meer bronhouders koppelen en voorbereiden voordat ze in de SPE komen ([TEHDAS2 D7.5](https://tehdas.eu/wp-content/uploads/2026/11/d7.5-guideline-for-health-data-access-bodies-on-linkage-of-health-datasets.pdf); in Health-RI: *trusted staging*).

**Transacties.** T-SG-7 verzoek om gegevens, T-SG-8 leveren aan de SPE, T-SG-9 exporteren naar de SPE, T-SG-10 koppelen en voorbereiden, met de deeltransacties T-GF-13 zeggenschapscheck en T-GF-7 omzetten.

**Voor autorisatie.** Push of pull maakt voor de beslissing niet uit: het bewijs is in beide gevallen de vergunning, en het besluit ligt bij de HDAB. De bronhouder toetst de vergunning (welke gegevens, welke SPE), de opt-out per deelnemer, en de sub-doelen, zoals onderzoek met lichaamsmateriaal ([GF Citizen Data Control](./citizen-data-control.html#secondary-use)). Gegevens gaan alleen naar de SPE uit de vergunning, onder een pseudoniem per vergunning.

### CP-SG-5: Analyseren in de SPE

Alleen de personen die de vergunning noemt, krijgen toegang tot de SPE (artikel 73, lid 1). Zij analyseren de gegevens daar; alleen anonieme resultaten verlaten de SPE, na controle (artikel 61, lid 4). De gegevensgebruiker publiceert de resultaten binnen achttien maanden.

**Transacties.** T-SG-11 analyseren in de SPE, T-SG-12 resultaten vrijgeven en publiceren.

**Voor autorisatie.** De SPE autoriseert een natuurlijke persoon, niet een organisatie, op grond van de vergunning. Dat vraagt een authenticatie van de onderzoeker die GF Authentication nu niet kent.

### CP-SG-6: Gefedereerd analyseren

In plaats van de gegevens naar de analyse te brengen, gaat de analyse naar de gegevens (*data visiting*; EHDS, overweging 80). Een datasteward keurt het algoritme goed; elke bronhouder voert het lokaal uit, en geeft alleen een deelresultaat terug, dat de gegevensgebruiker combineert ([TEHDAS2 D7.4](https://tehdas.eu/wp-content/uploads/2026/06/d7.4-technical-specification-for-health-data-access-bodies-on-the-implementation-of-secure-processing-environments.pdf), §4.2.2; [Health-RI, Gefedereerd analyseren](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718975)).

**Transacties.** T-SG-13 gefedereerd analyseren.

**Voor autorisatie.** De bronhouder verwerkt de persoonsgegevens zelf; de gegevensgebruiker krijgt alleen deelresultaten. Alle bronnen vallen onder dezelfde vergunning. De bronhouder past de opt-out toe voordat het algoritme draait.

### CP-SG-7: Statistisch antwoord

Bij een gegevensverzoek krijgt de gegevensgebruiker alleen een antwoord in anonieme, statistische vorm (artikel 69). De HDAB maakt het antwoord met gegevens van de bronhouders, of laat de bronhouder het maken ([TEHDAS2 D6.1](https://tehdas.eu/wp-content/uploads/2026/06/d6.1-guideline-for-health-data-holders-on-making-personal-and-non-personal-electronic-health-data-available-for-reuse.pdf), §4.2.2).

**Transacties.** T-SG-14 statistisch antwoord.

**Voor autorisatie.** Het bewijs is het goedgekeurde verzoek, niet een vergunning. Er is geen SPE. Levert de bronhouder gegevens per deelnemer aan de HDAB, dan geldt de opt-out (artikel 71, lid 3).

### CP-SG-8: Nevenbevinding terugmelden

De gegevensgebruiker meldt een nevenbevinding aan de HDAB (artikel 61, lid 5). De HDAB informeert de bronhouder, met een verklaring, en de bronhouder informeert de deelnemer of diens behandelaar (artikel 58, lid 3). Daarvoor laat de bronhouder de PRS het pseudo-BSN terugzetten ([SG-ID-6](./identification-su.html#sg-id-6-re-identificatie-bij-een-nevenbevinding)).

**Transacties.** T-SG-15 nevenbevinding melden, T-GF-8 terugzetten, T-GF-13 zeggenschapscheck.

**Voor autorisatie.** Dit is de enige stroom waarin gegevens van het secundair gebruik terug naar een identificeerbare persoon gaan. Het bewijs is de verklaring van de HDAB. De bronhouder toetst of de deelnemer heeft verzocht om niet in kennis te worden gesteld.

### CP-SG-9: Verstrekken op grond van de wet

Een zorgaanbieder verstrekt gegevens aan een partij buiten de HDAB, omdat de wet dat vraagt: aan een kwaliteitsregistratie in het register van het Zorginstituut (Wkkgz, artikel 11q), of op grond van een wettelijke meldplicht. De zorgaanbieder verstrekt meestal periodiek, zonder verzoek van de ontvanger ([aanname 7](#aannames)).

**Transacties.** T-SG-16 leveren aan een registratie.

**Voor autorisatie.** Het bewijs is de wet, en voor kwaliteitsregistraties de opname in het register van het Zorginstituut. De zorgaanbieder toetst het bezwaar van de cliënt (sub-doel `quality-registry` onder `HQUALIMP`). Wettelijke meldplichten hebben nog geen doel in de [NL GF Purpose of Use ValueSet](./ValueSet-nl-gf-purpose-of-use-vs.html) ([Open punten](#open-punten)).

# Autorisatiekenmerken

Acht kenmerken bepalen hoe een bron over een transactie beslist ([GF-AUTZ-ADR-3](#gf-autz-adr-3-welke-kenmerken-bepalen-de-indeling)). De tabel geeft per kenmerk de categorie in *attribute-based access control* (ABAC), de vraag, de waarden, en waarom het voor autorisatie telt. De codes staan in de tabellen van [Transacties en hun indeling](#transacties-en-hun-indeling).

| Kenmerk | ABAC | Vraag | Waarden | Waarom voor autorisatie |
|---|---|---|---|---|
| K1 Doel | omgeving | Met welk doel, en dus op welke grondslag, gebeurt de transactie? | `TREAT`, `ETREAT`, `PATRQT`, `HRESCH`, `HQUALIMP`, `HSYSADMIN` ([NL GF Purpose of Use](./ValueSet-nl-gf-purpose-of-use-vs.html)) | Elke code sluit aan op een grondslag; het doel bepaalt ook welke keuze van de burger geldt, en welke machtigingscode nodig is. |
| K2 Partij en rol | subject | Wie stuurt het verzoek, aan welke kant, en aan wie? | Zorgaanbieder als `user` of `custodian`, burger of vertegenwoordiger, gegevensgebruiker, HDAB, SPE, stelselvoorziening, nationaal contactpunt | De rol bepaalt de machtigingscode (`<doel>-<rol>`); een burger of onderzoeker heeft geen URA en geen mandaat. |
| K3 Richting | actie | Gaat de inhoud naar de ontvanger, of haalt de ontvanger haar op? | `push` (inhoud), `notify` (signaal zonder inhoud), `pull`, `write` (schrijven bij de ander), `subscribe` | Bepaalt wie client en wie server is, en dus waar het *Policy Enforcement Point* (PEP) zit. Bij een push beslist de verzender vooraf, en de ontvanger over het aannemen. |
| K4 Patiënt bij de ontvanger | relatie | Kent de ontvanger de patiënt, en in welke relatie? | `R1` lopende behandelrelatie; `R2` startende behandelrelatie (verwijzing aanvaard, ontvanger geselecteerd); `R3` kandidaat (nog geen behandelrelatie, patiënt niet of minimaal bekendgemaakt); `R4` de burger zelf; `R5` populatie (gepseudonimiseerd, geen individuele relatie); `R6` geen persoonsgegevens; `S` stelselvoorziening (alleen een pseudoniem) | Bepaalt welke gegevens mogen: een kandidaat alleen de zorgvraag, een behandelaar wat nodig is, een SPE alleen gepseudonimiseerde gegevens. |
| K5 Identificatie | object | Hoe staat de persoon in de transactie? | `BSN`, `lokaal id` (patiënt-id van de bron, ondoorzichtig voor anderen), `pseudoniem` (per ontvanger, niet-omkeerbaar), `pseudo-BSN` (omkeerbaar, per ontvanger en scope), `geen` | Bepaalt wie het BSN verwerkt, en of de ontvanger kan koppelen ([Identificatie voor Secundair Gebruik](./identification-su.html#overzicht-wie-verwerkt-het-bsn)). |
| K6 Reikwijdte | object | Welke gegevens, van hoeveel personen? | Task-inhoud, categorie, dossier, cohort, aggregaat, metadata | Bepaalt de dataminimalisatie; de zorgtoepassing of de vergunning legt haar vast. |
| K7 Zeggenschap | beleid van de burger | Welke keuze van de burger geldt? | `instemming` (met de verwijzing, [aanname 1](#aannames)), `art. 8` (beperking, consent voor primair gebruik), `art. 71` (opt-out en sub-doelen, consent voor secundair gebruik), `Wkkgz` (bezwaar kwaliteitsregistratie), `niet-weten` (artikel 58, lid 3), `toestemming` (wellness-app, artikel 48, lid 2), `–` (geen: spoed, eigen gegevens, geen persoonsgegevens) | Bepaalt of en welke consent de bron raadpleegt ([GF-CDC-3](./citizen-data-control.html#gf-cdc-3-search-consent)). |
| K8 Besluit en bewijs | omgeving | Wie heeft vooraf besloten dat de uitwisseling mag, en waarop beslist de bron nu? | Het besluit: `bron` (verwijzing, overdracht of verstrekking), `afnemer` (geen voorafgaand besluit; de bron beslist bij het verzoek), `burger`, `HDAB`, `wet`, `beheer`. Het bewijs, tussen haakjes: `Task`, `behandelrelatie` (claim van de afnemer), `verzoek`, `machtiging`, `vergunning` of goedgekeurd verzoek, `verklaring`, `mandaat` | Ligt er een besluit, dan controleert de bron alleen of het verzoek daarbij hoort. Bij `afnemer` beslist de bron zelf, op een claim die hij nog niet kan controleren ([aanname 4](#aannames)). |

**Besluit en partij zijn verschillend.** Wie vooraf besloot (K8) is vaak een ander dan wie het verzoek stuurt (K2). Bij gericht beschikbaar stellen stuurt de ontvanger het verzoek, maar besloot de bron (T-PG-4). Bij levering aan de SPE stuurt de bronhouder het verzoek aan de PRS, maar besloot de HDAB (T-GF-7). Bij een autorisatiebeslissing stuurt de NVI het verzoek, namens een afnemer zonder voorafgaand besluit (T-GF-11).

**Aansluiting op ABAC en ReBAC.** De kenmerken volgen de categorieën van ABAC: subject, actie, object en omgeving ([NIST SP 800-162](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-162.pdf)). De patiëntrelatie (K4) is een relatie tussen de afnemer en de patiënt, zoals in *relationship-based access control* (ReBAC), en de zeggenschap (K7) is het beleid dat de burger zelf vastlegt. OWASP raadt ABAC en ReBAC aan boven rollen alleen, omdat een rol geen beslissing per object of per relatie ondersteunt ([Authorization Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html#prefer-attribute-and-relationship-based-access-control-over-rbac)). De machtigingscode `<doel>-<rol>` is zo'n rol: nodig, maar niet genoeg.

Een mandaat is voor elke transactie van een dienstverlener nodig ([GF Authentication](./authentication.html)); de tabellen noemen het alleen als het het enige bewijs is.

# Autorisatieklassen

Transacties met hetzelfde besluit en bewijs (K8) en dezelfde patiëntrelatie (K4) hebben dezelfde beslisregel. Die groepen zijn de autorisatieklassen ([GF-AUTZ-ADR-4](#gf-autz-adr-4-hoe-worden-transacties-gegroepeerd)). Het doel (K1) kan binnen een klasse verschillen, zoals `TREAT` en `ETREAT` in AK-3. GF Autorisatie werkt per klasse de regels uit.

| Klasse | Omschrijving | Beslisregel: wie beslist (PDP), waarop | Transacties |
|---|---|---|---|
| AK-1 | **Verstrekken na besluit van de bron.** De bron notificeert of verstuurt, aan een ontvanger die hij zelf heeft gekozen. | De bron besluit vooraf, en controleert de ontvanger in de Care Service Directory. De ontvanger beslist over het aannemen: is de verzender wie hij zegt, met `<doel>-custodian`, en hoort de afzender (`requester`) bij de zorgaanbieder in het token? | T-PG-1, T-PG-5 |
| AK-2 | **Ophalen en bijwerken bij een Task van de bron.** De ontvanger haalt op, of geeft zijn antwoord, bij een Task die de bron aan hem heeft gericht. | De bron, op zijn eigen Task: de ontvanger is de eigenaar, het verzoek hoort bij de Task, en de fase bepaalt de reikwijdte. Een kandidaat leest alleen de zorgvraag; de geselecteerde ontvanger ook de patiënt en de gegevens. | T-PG-2, T-PG-3, T-PG-4 |
| AK-3 | **Bevragen zonder voorafgaand besluit.** Een bevraging, een abonnement, een autorisatiebeslissing voor de NVI, een bevraging uit het buitenland. | De bron, bij het verzoek: behandelt de afnemer de patiënt, welke gegevens mag zijn categorie zorgverleners zien, en geldt een beperking van de burger? Bij spoed geen beperking, wel logging. | T-PG-6, T-PG-7, T-PG-8, T-PG-12, T-GF-11 |
| AK-4 | **De burger als afnemer of opdrachtgever.** De burger bekijkt zijn gegevens, laat ze doorgeven, of beheert zijn keuzes. | De bron of de stelselvoorziening, op de authenticatie van de burger en, bij een vertegenwoordiger, de machtiging. Geen beperking of opt-out; wel uitstel (artikel 3, lid 3). | T-PG-9, T-PG-10, T-GF-12, T-GF-14 |
| AK-5 | **De burger als bron.** De burger levert gegevens aan een zorgaanbieder. | De ontvangende zorgaanbieder, op de authenticatie van de burger; bij een wellness-app ook de toestemming (artikel 48, lid 2). De gegevens blijven herkenbaar als ingevoerd door de burger. | T-PG-11 |
| AK-6 | **Secundair gebruik op grond van een vergunning of goedgekeurd verzoek.** Telling, levering, analyse, gefedereerde analyse en statistisch antwoord via de HDAB. | De HDAB besluit met de vergunning; de bronhouder beslist op de vergunning: welke gegevens, welke bronnen, welke SPE, welke personen. Per deelnemer de opt-out en de sub-doelen. Gegevens alleen gepseudonimiseerd per vergunning, of anoniem. | T-SG-6 tot en met T-SG-11, T-SG-13, T-SG-14 |
| AK-7 | **Verstrekken op grond van de wet, buiten de HDAB.** Kwaliteitsregistraties en meldplichten. | De zorgaanbieder, op de wet en de registratie; voor kwaliteitsregistraties het bezwaar van de cliënt. | T-SG-16 |
| AK-8 | **Terugmelden en re-identificeren.** Een nevenbevinding gaat terug naar de deelnemer. | De PRS, op de verklaring van de HDAB; de bronhouder, op het recht op niet-weten en de nationale voorwaarden. | T-SG-15, T-GF-8 |
| AK-9 | **Deeltransactie bij een stelselvoorziening.** Een token, pseudoniem, registratie, zoekvraag of zeggenschapscheck die nodig is voor een andere transactie. | De stelselvoorziening, op het doel en de rol van de hoofdtransactie, en de machtigingscode die daarbij hoort; zij accepteert per transactie alleen bepaalde doelen. | T-GF-4 tot en met T-GF-7, T-GF-9, T-GF-10, T-GF-13 |
| AK-10 | **Zonder persoonsgegevens.** Adressering, mandaten, catalogus, aanvragen, besluiten en anonieme resultaten. | De ontvanger, op de identiteit en het mandaat van de organisatie (`HSYSADMIN` of `HRESCH-custodian`), of openbaar. Geen patiëntcontext. | T-GF-1 tot en met T-GF-3, T-SG-1 tot en met T-SG-5, T-SG-12 |

Een zorgtoepassing gebruikt meestal meer klassen. De eOverdracht gebruikt bijvoorbeeld AK-1 (notificeren), AK-2 (aanmelding lezen, ophalen, status bijwerken) en AK-9 (token); een bevraging via de NVI gebruikt AK-9 (pseudoniem, zoekvraag), AK-3 (autorisatiebeslissing, bevraging) en eventueel AK-9 voor de zeggenschapscheck.

## Controles en dreigingen per klasse

De tabel geeft per klasse waar de beslissing valt, welke controles uit de [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/editions/2023/en/0x11-t10/) de beslisregel moet dekken, en de belangrijkste dreigingen volgens STRIDE. Het zijn dezelfde lijsten als in [bijlage C](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#bijlage-c-beveiligingsrisicos) van de vervolgnotitie, die ze per transactie toepast op GF Authentication ([C.2](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#c2-stride-per-transactie), [C.3](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#c3-owasp-api-security-top-10-2023)); hier gaat het om autorisatie, per klasse.

De OWASP-controles hebben drie niveaus: het object (API1, *Broken Object Level Authorization*: mag deze afnemer dit object, zoals deze patiënt of deze Task?), de eigenschap (API3, *Broken Object Property Level Authorization*: welke velden?) en de functie (API5, *Broken Function Level Authorization*: mag deze partij deze handeling?). Daarnaast misbruik van een bedrijfsproces (API6, *Unrestricted Access to Sensitive Business Flows*). STRIDE staat voor *Spoofing* (S), *Tampering* (T), *Repudiation* (R), *Information disclosure* (I), *Denial of service* (D) en *Elevation of privilege* (E). Het PEP is de plek waar de beslissing wordt afgedwongen, het *Policy Decision Point* (PDP) de plek waar zij wordt genomen. Volgens de GISA zit het PEP *"altijd bij het dossierhoudende systeem"*, dat de beslissing wel kan delegeren (H7, §7.5.7.3).

| Klasse | PDP en PEP | Controles (OWASP API Top 10) | Belangrijkste dreigingen (STRIDE) |
|---|---|---|---|
| AK-1 | PDP: de verzender (vooraf) en de ontvanger (aannemen). PEP: de resource server van de ontvanger. | API5: alleen een dienstverlener met `<doel>-custodian` notificeert of verstuurt. API10: de ontvanger vertrouwt een verwijzing of inhoud pas na controle van de afzender in de Care Service Directory. API6: massaal notificeren. | S: een valse verzender. T: een notificatie verwijst naar een andere bron. I: verstrekking aan de verkeerde ontvanger, bijvoorbeeld door een fout in de adressering. D: een stroom notificaties. |
| AK-2 | PDP en PEP: de bron. | API1: elk object hoort bij de Task, en de ontvanger is de eigenaar; een geraden Task-id geeft geen toegang. API3: een kandidaat leest geen patiëntgegevens, en elke uitvoerder wijzigt alleen de velden van de Task die de TA Workflow toestaat. | E: meer lezen dan de Task noemt. I: een kandidaat ziet het BSN of het dossier. R: niet na te gaan welke kandidaat wat las, in welke fase. |
| AK-3 | PDP en PEP: de bron. Bij lokaliseren is de NVI het PEP voor het zoekresultaat, en de bron het PDP ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)). | API1: behandelt de afnemer deze patiënt? API5: mag deze categorie zorgverleners deze gegevens zien (artikel 11, lid 3)? API6: veel patiënten opzoeken of bevragen. API4: veel of grote verzoeken. | E: een behandelrelatie claimen die er niet is. I: het antwoord verraadt een dossier of een beperking (artikel 8). R: spoedtoegang zonder verantwoording (artikel 11, lid 5). D: veel verzoeken. |
| AK-4 | PDP en PEP: de bron of de stelselvoorziening. | API2: de authenticatie van de burger. API1: alleen de eigen gegevens, of die van wie hem heeft gemachtigd. API5: wat een vertegenwoordiger mag. | S: zich voordoen als de burger of zijn vertegenwoordiger. E: een machtiging breder gebruiken dan bedoeld. I: een uitslag die nog moest worden uitgesteld (artikel 3, lid 3). |
| AK-5 | PDP en PEP: de ontvangende zorgaanbieder. | API10: gegevens van de burger niet ongezien overnemen. API3: de burger wijzigt geen gegevens van zorgverleners (artikel 5). API4: grote bestanden. | S: gegevens namens een andere burger. T: gegevens van zorgverleners overschrijven. R: onduidelijke herkomst. |
| AK-6 | PDP: de HDAB (vergunning) en de bronhouder (opt-out). PEP: de bronhouder bij de levering, de SPE bij de toegang. | API1: alleen deelnemers en bronnen uit de vergunning, zonder opt-out. API3: alleen de elementen die de vergunning noemt. API5: een vergunning voor de haalbaarheid geeft geen levering. API6: herhaald tellen om kleine groepen af te leiden. API4: grote exports. | I: herleidbaarheid, en koppelen tussen vergunningen. E: levering onder een vergunning voor de haalbaarheid. R: niet na te gaan wie in de SPE werkte. T: gegevens die onderweg worden gewijzigd. |
| AK-7 | PDP en PEP: de zorgaanbieder. | API3: alleen de gegevens die de registratie mag ontvangen. API10: de registratie staat in het register van het Zorginstituut. | S: een valse registratie. I: te veel gegevens, of een genegeerd bezwaar. R: niet na te gaan welke levering wanneer plaatsvond. |
| AK-8 | PDP: de PRS (verklaring) en de bronhouder (recht op niet-weten). PEP: de PRS. | API1: alleen het pseudo-BSN uit de melding terugzetten. API6: re-identificatie als omweg om de vergunning te omzeilen. | S: een valse verklaring van de HDAB. E: re-identificatie zonder melding. I: een deelnemer die niet in kennis wilde worden gesteld, wordt toch geïnformeerd. R: niet na te gaan wie terugzette. |
| AK-9 | PDP en PEP: de stelselvoorziening. | API5: accepteert de stelselvoorziening dit doel en deze rol voor deze ontvanger? API1: alleen de eigen registraties ([GF-LOC-3](./localization.html#gf-loc-3-retrieve-registrations)). API6: veel pseudoniemen of zoekvragen. | E: een ander doel opgeven dan dat van de hoofdtransactie. I: de stelselvoorziening leert wie bij welke bron bekend is. D: uitval van de PRS of het zeggenschapsregister legt de uitwisseling stil. |
| AK-10 | PDP en PEP: de ontvanger, zoals de LRZa, de catalogus of de HDAB. | API5: alleen de eigen organisaties, endpoints en datasets bijwerken. API9: verouderde endpoints of datasetbeschrijvingen. | T: valse adressering, waardoor AK-1 aan de verkeerde ontvanger verstrekt. S: een dienstverlener zonder mandaat. D: een verouderde replica. |

GF Autorisatie werkt per klasse de maatregelen en de restrisico's uit, zoals bijlage C van de vervolgnotitie dat voor GF Authentication doet ([Open punten](#open-punten)).

# Transacties en hun indeling

De tabellen geven per transactie de patronen waarin zij voorkomt, en de waarden van de [autorisatiekenmerken](#autorisatiekenmerken): het doel (K1), de partij en rol (K2), de richting (K3), de patiënt bij de ontvanger en de identificatie (K4, K5), de zeggenschap (K7), en het besluit en bewijs (K8). De reikwijdte (K6) hangt af van de zorgtoepassing of de vergunning, en staat er niet in. Waar een transactie al is gespecificeerd, staat de verwijzing tussen haakjes.

## Transacties voor primair gebruik

| ID | Transactie | Patronen | Doel | Aanvrager → server | Richting | Patiënt, identificatie | Zeggenschap | Besluit en bewijs | Klasse |
|---|---|---|---|---|---|---|---|---|---|
| T-PG-1 | Notificeren: de bron meldt een nieuwe of gewijzigde Task, zonder inhoud ([TA Notifications](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-1-ta-notifications-v0-10)) | CP-PG-1, 2, 6 | `TREAT` (`PATRQT` bij CP-PG-8) | bron (`custodian`) → ontvanger | notify | R3 of R2; geen | instemming (art. 8 bij CP-PG-6) | bron (mandaat) | AK-1 |
| T-PG-2 | Verzoek lezen: de kandidaat leest de Task en de zorgvraag | CP-PG-1 | `TREAT` | kandidaat (`user`) → bron | pull | R3; lokaal id | instemming | bron (Task, `request-fulfillment`) | AK-2 |
| T-PG-3 | Taakstatus bijwerken: accepteren, afwijzen, starten, afronden ([TA Workflow](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-2-ta-workflow-v0-6)) | CP-PG-1, 2 | `TREAT` | uitvoerder (`user`) → bron | write | R3 of R2; lokaal id | – | bron (Task) | AK-2 |
| T-PG-4 | Ophalen bij de Task: de patiënt en de gegevens uit `Task.focus` en `Task.input` | CP-PG-2 | `TREAT` | ontvanger (`user`) → bron | pull | R2; BSN | instemming | bron (Task, `fulfill`) | AK-2 |
| T-PG-5 | Verzenden met inhoud | CP-PG-3 | `TREAT` | bron (`custodian`) → ontvanger | push | R1, R2 of R3; BSN | instemming of art. 8 | bron (mandaat) | AK-1 |
| T-PG-6 | Patiënt opzoeken bij de bron (IHE PDQm ITI-78, of zoeken op BSN) | CP-PG-4, 5, 9 | `TREAT`, `ETREAT` | afnemer (`user`) → bron | pull | R1; BSN | art. 8 (– bij `ETREAT`) | afnemer (behandelrelatie) | AK-3 |
| T-PG-7 | Gegevens bevragen: zoeken en lezen (IHE MHD ITI-67 en ITI-68, IHE QEDm, FHIR search) | CP-PG-4, 5, 6, 9 | `TREAT`, `ETREAT` | afnemer (`user`) → bron | pull | R1; BSN of lokaal id | art. 8 (– bij `ETREAT`) | afnemer (behandelrelatie) | AK-3 |
| T-PG-8 | Abonneren: een abonnement op een patiënt en onderwerp starten of stoppen | CP-PG-6 | `TREAT` | afnemer (`user`) → bron | subscribe | R1; BSN of lokaal id | art. 8 | afnemer (behandelrelatie) | AK-3 |
| T-PG-9 | Opvragen door de burger | CP-PG-7 | `PATRQT` | burger (PGO, MGO) → bron | pull | R4; BSN | – (uitstel, art. 3, lid 3) | burger (verzoek; machtiging bij een vertegenwoordiger) | AK-4 |
| T-PG-10 | Doorgeven op verzoek van de burger, aan of voor een zorgaanbieder van zijn keuze | CP-PG-8 | `PATRQT` | burger → bron; daarna bron (`custodian`) → ontvanger, of ontvanger (`user`) → bron | push of pull | R1, R2 of R3; BSN | – | burger (verzoek) | AK-4 |
| T-PG-11 | Aanleveren door de burger, ook uit een wellness-app | CP-PG-8 | `PATRQT` | burger (PGO, app) → zorgaanbieder | push | R1; BSN | toestemming (wellness-app) | burger (verzoek) | AK-5 |
| T-PG-12 | Grensoverschrijdend bevragen via het nationale contactpunt | CP-PG-9 | `TREAT`, `ETREAT` | nationaal contactpunt, namens een buitenlandse zorgverlener → bron | pull | R1; BSN | art. 8 (– bij `ETREAT`) | afnemer (behandelrelatie, verklaard door het contactpunt) | AK-3 |

## Transacties van de generieke functies

| ID | Transactie | Patronen | Doel | Aanvrager → server | Richting | Patiënt, identificatie | Zeggenschap | Besluit en bewijs | Klasse |
|---|---|---|---|---|---|---|---|---|---|
| T-GF-1 | Adressering publiceren ([ITI-130-NL](./csd.html#care-services-feed-iti-130-nl)) | CP-GF-1 | `HSYSADMIN` | dienstverlener (`custodian`) → LRZa | write | R6; geen | – | beheer (mandaat) | AK-10 |
| T-GF-2 | Adressering repliceren ([ITI-90-NL](./csd.html#search-care-services-iti-90-nl), [ITI-91-NL](./csd.html#request-care-services-updates-iti-91-nl)) | CP-GF-1 | `HSYSADMIN` | dienstverlener (`user`) → LRZa | pull | R6; geen | – | beheer (mandaat) | AK-10 |
| T-GF-3 | Mandaat verkrijgen en vernieuwen ([GF-AUTN-1](./authentication-mandate.html#gf-autn-1-discover-mandate-issuer), [GF-AUTN-2](./authentication-mandate.html#gf-autn-2-obtain-mandate)) | CP-GF-5 | – | dienstverlener → Mandate Issuer | pull | R6; geen | – | beheer (goedkeuring van de zorgaanbieder) | AK-10 |
| T-GF-4 | Token aanvragen ([GF-AUTN-3](./authentication.html#gf-autn-3-get-protected-resource-metadata), [GF-AUTN-4](./authentication.html#gf-autn-4-request-access-token), [GF-AUTN-6](./authentication.html#gf-autn-6-get-client-metadata)) | CP-GF-5 | van de hoofdtransactie | client → authorization server | als de hoofdtransactie | geen patiënt in het token | – | als de hoofdtransactie | AK-9 |
| T-GF-5 | Pseudoniem verkrijgen ([GF-PSD-1](./pseudonymisation.html#gf-psd-1-evaluate-blinded-input)) | CP-GF-2, 3, 4 | van de hoofdtransactie | client, in de rol van de hoofdtransactie → PRS | pull | S; geblindeerd | – | als de hoofdtransactie | AK-9 |
| T-GF-6 | Pseudo-BSN verkrijgen ([SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid), [SG-ID-2](./identification-su.html#sg-id-2-pseudo-bsn-via-bd-met-persoonskenmerken)) | CP-GF-4 | `HRESCH`, `HQUALIMP` | VAD of BD → PRS, voor de bronhouder | pull | S; BSN bij de PRS, pseudo-BSN bij de bronhouder | – | burger (DigiD-assertie) of bron (persoonskenmerken) | AK-9 |
| T-GF-7 | Pseudo-BSN omzetten voor de vergunning ([SG-ID-7](./identification-su.html#sg-id-7-datauitgifte-met-een-pseudo-bsn)) | CP-SG-4 | `HRESCH` | bronhouder (`custodian`) → PRS | pull | S; pseudo-BSN | in T-GF-13 | HDAB (verzoek) | AK-9 |
| T-GF-8 | Pseudo-BSN terugzetten na een nevenbevinding ([SG-ID-6](./identification-su.html#sg-id-6-re-identificatie-bij-een-nevenbevinding)) | CP-SG-8 | `HRESCH` | bronhouder (`custodian`) → PRS | pull | S; BSN of pseudo-BSN | in T-GF-13 | HDAB (verklaring) | AK-8 |
| T-GF-9 | Patiënt registreren, verwijderen en afstemmen bij de NVI ([GF-LOC-1](./localization.html#gf-loc-1-register-patient) tot en met [GF-LOC-3](./localization.html#gf-loc-3-retrieve-registrations)) | CP-GF-2 | `TREAT`, `PATRQT`, `HRESCH`, `HQUALIMP` | bron (`custodian`) → NVI | write | S; pseudoniem en lokaal id | – | bron (mandaat) | AK-9 |
| T-GF-10 | Lokaliseren ([GF-LOC-4](./localization.html#gf-loc-4-search-localization)) | CP-PG-5, 7, CP-GF-2 | `TREAT`, `ETREAT`, `PATRQT`, `HRESCH`, `HQUALIMP` | afnemer (`user`) → NVI | pull | S; pseudoniem | via T-GF-11 | als de hoofdtransactie | AK-9 |
| T-GF-11 | Autorisatiebeslissing ([GF-LOC-5](./localization.html#gf-loc-5-authorization-decision)) | CP-PG-5, CP-GF-2 | van de zoekvraag | NVI, namens de afnemer → bron | pull | R1; lokaal id | art. 8 (– bij `ETREAT`) | afnemer (behandelrelatie) | AK-3 |
| T-GF-12 | Keuzes bekijken en vastleggen ([GF-CDC-1](./citizen-data-control.html#gf-cdc-1-retrieve-consents), [GF-CDC-2](./citizen-data-control.html#gf-cdc-2-record-consent)) | CP-GF-3 | – | burger, via de VAD → zeggenschapsregister | pull en write | R4; pseudoniem | – | burger (verzoek) | AK-4 |
| T-GF-13 | Zeggenschapscheck ([GF-CDC-3](./citizen-data-control.html#gf-cdc-3-search-consent), [SG-ID-4](./identification-su.html#sg-id-4-zeggenschapscheck)) | CP-GF-3, CP-SG-4, 8 | `TREAT`, `HRESCH`, `HQUALIMP` | bron (`custodian`) → zeggenschapsregister | pull | S; pseudoniem | – | als de hoofdtransactie | AK-9 |
| T-GF-14 | Informeren over toegang (EHDS, artikel 9) | CP-GF-6 | – | bron → burger, via een toegangsdienst | push | R4; BSN | – | wet (artikel 9) | AK-4 |

De autorisatiebeslissing (T-GF-11) volgt de klasse van de zoekvraag: AK-3 bij behandeling, AK-4 bij een zoekvraag van de burger, en AK-6 bij een zoekvraag voor secundair gebruik ([SG-ID-5](./identification-su.html#sg-id-5-lokalisatie)).

## Transacties voor secundair gebruik

| ID | Transactie | Patronen | Doel | Aanvrager → server | Richting | Patiënt, identificatie | Zeggenschap | Besluit en bewijs | Klasse |
|---|---|---|---|---|---|---|---|---|---|
| T-SG-1 | Datasetbeschrijving publiceren en bijwerken (artikel 60, lid 3; artikel 77) | CP-SG-1 | `HRESCH` | bronhouder (`custodian`) → catalogus | push | R6; geen | – | wet (mandaat) | AK-10 |
| T-SG-2 | Catalogus doorzoeken | CP-SG-1 | – | gegevensgebruiker → catalogus | pull | R6; geen | – | – (openbaar) | AK-10 |
| T-SG-3 | Aanvraag of gegevensverzoek indienen (artikelen 67 en 69) | CP-SG-2 | doel uit artikel 53 | gegevensgebruiker → HDAB | push | R6; geen | – | – | AK-10 |
| T-SG-4 | Afstemmen met de bronhouder: haalbaarheid, kosten, intellectueel eigendom | CP-SG-2 | `HRESCH` | HDAB → bronhouder | push | R6; geen | – | HDAB (aanvraag) | AK-10 |
| T-SG-5 | Besluit en vergunning (artikel 68) | CP-SG-2 | – | HDAB → gegevensgebruiker en SPE | push | R6; geen | – | HDAB | AK-10 |
| T-SG-6 | Cohort definiëren en tellen | CP-SG-3 | `HRESCH` | gegevensgebruiker (`user`) → bronhouder | write en pull | R6 (alleen een aantal); geen | art. 71 | HDAB (vergunning voor de haalbaarheid) | AK-6 |
| T-SG-7 | Verzoek om gegevens (artikel 60, lid 1; artikel 68, lid 7) | CP-SG-4 | `HRESCH` | HDAB → bronhouder | push | R6; geen | – | HDAB (vergunning) | AK-6 |
| T-SG-8 | Leveren aan de SPE (artikel 73, lid 2) | CP-SG-4 | `HRESCH` | bronhouder (`custodian`) → SPE | push | R5; pseudo-BSN (SPE) | art. 71 | HDAB (verzoek) | AK-6 |
| T-SG-9 | Exporteren naar de SPE, bijvoorbeeld met `$export` uit FHIR Bulk Data | CP-SG-4 | `HRESCH` | SPE of gegevensgebruiker (`user`) → bronhouder | pull | R5; pseudo-BSN (SPE) | art. 71 | HDAB (vergunning) | AK-6 |
| T-SG-10 | Koppelen en voorbereiden bij de HDAB of een vertrouwde derde partij | CP-SG-4 | `HRESCH` | bronhouder → HDAB of TTP; HDAB → SPE | push | R5; pseudo-BSN | art. 71, bij de bronhouder | HDAB (vergunning) | AK-6 |
| T-SG-11 | Analyseren in de SPE (artikel 73) | CP-SG-5 | `HRESCH` | onderzoeker, genoemd in de vergunning → SPE | pull | R5; pseudo-BSN (SPE) | – (al toegepast) | HDAB (vergunning) | AK-6 |
| T-SG-12 | Resultaten vrijgeven en publiceren (artikel 61, lid 4) | CP-SG-5 | – | SPE → gegevensgebruiker | pull | R6; geen | – | HDAB (controle van de resultaten) | AK-10 |
| T-SG-13 | Gefedereerd analyseren: algoritme lokaal uitvoeren, deelresultaat teruggeven | CP-SG-6 | `HRESCH` | gegevensgebruiker → bronhouder | pull | R6 (deelresultaat); geen | art. 71 | HDAB (vergunning) | AK-6 |
| T-SG-14 | Statistisch antwoord (artikel 69) | CP-SG-7 | `HRESCH` | HDAB → bronhouder; bronhouder → HDAB | push | R5 bij de HDAB, R6 bij de gebruiker | art. 71 | HDAB (goedgekeurd gegevensverzoek) | AK-6 |
| T-SG-15 | Nevenbevinding melden (artikel 61, lid 5; artikel 58, lid 3) | CP-SG-8 | `HRESCH` | gegevensgebruiker → HDAB; HDAB → bronhouder | push | R5; pseudo-BSN (SPE) | niet-weten | HDAB (verklaring) | AK-8 |
| T-SG-16 | Leveren aan een kwaliteitsregistratie of op grond van een meldplicht | CP-SG-9 | `HQUALIMP` (meldplicht: open) | zorgaanbieder (`custodian`) → registratie | push | R5; zoals de registratie voorschrijft | Wkkgz | wet | AK-7 |

Het doel van uitgifte via de HDAB is `HRESCH`, ook als het doel uit artikel 53 geen onderzoek is ([GF-AUTZ-ADR-8](#gf-autz-adr-8-welk-doel-heeft-uitgifte-voor-secundair-gebruik-via-de-hdab)).

# Ontwerpbeslissingen

Hieronder staan acht ontwerpbeslissingen (*architecture decision records*). Elke beslissing beschrijft de vraag, de opties, het besluit, de reden, de toets aan de EHDS en de gevolgen. De tabel vat de besluiten samen.

| ADR | Vraag | Besluit | EHDS |
|---|---|---|---|
| [GF-AUTZ-ADR-1](#gf-autz-adr-1-op-welk-niveau-worden-patronen-onderscheiden) | Op welk niveau worden patronen onderscheiden? | Naar de interactievorm, zoals de basispatronen van de GISA; zorgtoepassingen en protocollen zijn invullingen | Schrijft geen patronen voor; onderscheidt wel rollen en rechten |
| [GF-AUTZ-ADR-2](#gf-autz-adr-2-waarop-worden-primair-en-secundair-gebruik-onderscheiden) | Waarop worden primair en secundair gebruik onderscheiden? | Op het doel van de transactie, niet op de partij of het patroon | Definieert beide naar het doel (art. 2, lid 2, onder d en e) |
| [GF-AUTZ-ADR-3](#gf-autz-adr-3-welke-kenmerken-bepalen-de-indeling) | Welke kenmerken bepalen de indeling? | Acht kenmerken, ingedeeld naar ABAC en ReBAC; het voorafgaand besluit, niet push of pull, bepaalt of de bron nog moet beslissen | Elk kenmerk volgt uit een voorwaarde in de EHDS |
| [GF-AUTZ-ADR-4](#gf-autz-adr-4-hoe-worden-transacties-gegroepeerd) | Hoe worden transacties gegroepeerd? | In tien autorisatieklassen, elk met één beslisregel, één PDP en PEP, en eigen controles en dreigingen | Regelt dit niet |
| [GF-AUTZ-ADR-5](#gf-autz-adr-5-welk-doel-heeft-een-aanmelding-bij-een-kandidaat) | Welk doel heeft een aanmelding bij een kandidaat? | `TREAT`; de fase staat in de Task bij de bron; `COC` als terugvaloptie | Toegang voor wie de patiënt behandelt (art. 11, lid 1) |
| [GF-AUTZ-ADR-6](#gf-autz-adr-6-welk-doel-heeft-een-deeltransactie-bij-een-stelselvoorziening) | Welk doel heeft een deeltransactie bij een stelselvoorziening? | Het doel en de rol van de hoofdtransactie | Regelt dit niet |
| [GF-AUTZ-ADR-7](#gf-autz-adr-7-welk-doel-heeft-een-uitwisseling-op-verzoek-van-de-burger) | Welk doel heeft een uitwisseling op verzoek van de burger? | `PATRQT`, ook als de ontvanger een zorgaanbieder is | Rechten van de burger (art. 3, 5, 7) |
| [GF-AUTZ-ADR-8](#gf-autz-adr-8-welk-doel-heeft-uitgifte-voor-secundair-gebruik-via-de-hdab) | Welk doel heeft uitgifte voor secundair gebruik via de HDAB? | `HRESCH` voor elk doel uit artikel 53; het precieze doel staat in de vergunning | Eén regime, één opt-out (art. 60, 68, 71) |

## GF-AUTZ-ADR-1: Op welk niveau worden patronen onderscheiden?

**Vraag.** Waarop worden communicatiepatronen onderscheiden, zodat de indeling bruikbaar is voor autorisatie en aansluit op de GISA?

**Opties.**
- *A. Per zorgtoepassing,* zoals BgZ, eOverdracht, Medicatieoverdracht en beeldbeschikbaarheid.
- *B. Per protocol,* zoals FHIR REST, IHE MHD of IHE XCA.
- *C. Per interactievorm,* zoals de GISA: een basispatroon (verstrekken aan, opvragen bij, geïnformeerd worden over, verzoeken aan), met een technische realisatie (push, pull, notify, subscribe; notified pull en indexed pull).

**Besluit.** C. Een patroon is een interactievorm tussen partijen, met een vaste reeks transacties. Een zorgtoepassing gebruikt één of meer patronen; een transactie kan in meer patronen voorkomen. De generieke functies zijn eigen, ondersteunende patronen.

**Waarom.**
- *Aansluiting op de GISA.* De GISA spreekt van *"een beperkt aantal basispatronen"* en van *"gestandaardiseerde interactiepatronen (communicatiepatronen)"* (H3, §3.4.2.6 en §3.4.2.7), en standaardiseert de interacties in het werkproces (principe A31).
- *Autorisatie verschilt per interactie, niet per protocol.* Een bevraging vraagt dezelfde beslissing, of zij nu via IHE MHD of IHE XCA loopt.
- *Autorisatie verschilt binnen een zorgtoepassing.* De eOverdracht bevat een aanmelding bij een kandidaat, en het ophalen door de geselecteerde ontvanger. Die vragen andere regels; per zorgtoepassing zou dat verschil verdwijnen.
- *Werkproces en gegevens apart.* De GISA onderscheidt werkprocesinteracties van het delen van gezondheidsdata (H3, §3.4.2.6). Daarom is verzoeken aan ([CP-PG-1](#cp-pg-1-verzoeken-aan-aanmelden-en-verwijzen)) een ander patroon dan gericht beschikbaar stellen ([CP-PG-2](#cp-pg-2-gericht-beschikbaar-stellen-notified-pull)).
- *Stabiel.* Een nieuwe zorgtoepassing hergebruikt bestaande patronen, en hoeft de indeling niet te wijzigen.

**Toets aan de EHDS.** De EHDS schrijft geen patronen voor; de EU Health Data API kiest voor bevraging. De EHDS onderscheidt wel rollen en rechten: toegang door zorgverleners (artikelen 11 en 12), door de burger (artikelen 3 en 4), doorgeven op verzoek van de burger (artikel 7), en secundair gebruik (hoofdstuk IV). De patronen volgen die rollen.

**Gevolgen.**
- Elke zorgtoepassing noemt de patronen die zij gebruikt. De autorisatie volgt dan uit de klassen van de transacties.
- Werkt de GISA de patronen in een volgende release verder uit, of komt er een deelarchitectuur voor secundair gebruik, dan wordt de lijst daarop afgestemd.

## GF-AUTZ-ADR-2: Waarop worden primair en secundair gebruik onderscheiden?

**Vraag.** Wanneer valt een transactie onder primair gebruik, en wanneer onder secundair gebruik?

**Opties.**
- *A. Naar de partij:* een zorgaanbieder is primair gebruik, een onderzoeker of de HDAB secundair.
- *B. Naar het regime of de infrastructuur:* hoofdstuk II van de EHDS is primair, hoofdstuk IV secundair.
- *C. Naar het doel van de transactie:* de purpose of use.

**Besluit.** C. Primair gebruik is een transactie met het doel `TREAT`, `ETREAT` of `PATRQT`: de zorg aan de patiënt zelf, of een verzoek van de patiënt. Secundair gebruik is een transactie met het doel `HRESCH` of `HQUALIMP`. Beheer (`HSYSADMIN`) is geen van beide. Binnen secundair gebruik onderscheidt het besluit en bewijs (K8) uitgifte via de HDAB (een vergunning) van verstrekking op grond van de wet.

**Waarom.**
- *Dezelfde partij doet beide.* Een zorgaanbieder vraagt gegevens op voor de behandeling, en levert aan een kwaliteitsregistratie; een universitair medisch centrum behandelt en doet onderzoek.
- *Hetzelfde patroon dient beide.* Een pull dient een bevraging en een export naar de SPE; een push dient een verwijzing en een kwaliteitsregistratie.
- *Het doel bepaalt de regels.* Het doel bepaalt de grondslag ([GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder)), de keuze van de burger die geldt (beperking of opt-out), en de machtiging. Het is ook de basis voor doelbinding (AVG, artikel 5, lid 1, onder b).
- *B is te smal.* Een kwaliteitsregistratie valt niet onder hoofdstuk IV, maar is geen zorg aan de patiënt zelf, en de burger kan er bezwaar tegen maken.

**Toets aan de EHDS.** De EHDS definieert beide naar het doel: primair gebruik is verwerking *"for the provision of healthcare"* aan de persoon zelf (artikel 2, lid 2, onder d); secundair gebruik is verwerking voor de doelen van hoofdstuk IV, *"other than the initial purposes for which they were collected"* (artikel 2, lid 2, onder e). Kwaliteitsregistraties onder de Wkkgz vallen niet onder hoofdstuk IV; in deze indeling zijn ze secundair gebruik met een eigen grondslag ([aanname 7](#aannames)).

**Gevolgen.**
- Toegang door de burger en doorgeven op zijn verzoek (`PATRQT`) zijn primair gebruik, zoals in hoofdstuk II van de EHDS.
- Een deeltransactie heeft het doel van de hoofdtransactie, en valt dus onder hetzelfde gebruik ([GF-AUTZ-ADR-6](#gf-autz-adr-6-welk-doel-heeft-een-deeltransactie-bij-een-stelselvoorziening)).
- Een nieuw doel, zoals `PUBHLTH` voor wettelijke meldplichten, wordt bij toevoeging ingedeeld als secundair gebruik buiten de HDAB.

## GF-AUTZ-ADR-3: Welke kenmerken bepalen de indeling?

**Vraag.** Op welke kenmerken worden transacties ingedeeld, zodat de indeling de verschillen in autorisatie vangt?

**Opties.**
- *A. Alleen het doel* (purpose of use).
- *B. Doel en rol,* zoals de machtigingscode `<doel>-<rol>` uit GF Authentication.
- *C. Doel, rol en richting:* push of pull.
- *D. Doel en rol, plus de richting, de patiënt bij de ontvanger, de identificatie, de reikwijdte, de zeggenschap, en het voorafgaand besluit met zijn bewijs:* de acht kenmerken K1 tot en met K8.
- *E. Fijnmazige scopes* per resource of operatie, zoals in SMART on FHIR.

**Besluit.** D. De richting is één van de kenmerken, maar niet de scheidslijn. Het besluit en bewijs (K8) bepaalt of de bron al heeft besloten, en waarop hij beslist; de patiëntrelatie (K4) bepaalt wat hij mag verstrekken. Wie vooraf besloot (K8), is een ander kenmerk dan wie het verzoek stuurt (K2). De kenmerken zijn ingedeeld naar de categorieën van ABAC: subject, actie, object en omgeving, met de patiëntrelatie als relatie (ReBAC) en de zeggenschap als beleid van de burger.

**Waarom.**
- *Het doel alleen onderscheidt een verwijzing niet van een bevraging.* Beide hebben het doel `TREAT`. Bij een verwijzing heeft de bron al besloten; bij een bevraging moet hij de behandelrelatie en de beperking van de burger nog toetsen ([notitie, vooruitblik](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#7-vooruitblik-ondersteuning-van-de-usecase-bevraging)).
- *Push of pull is niet de scheidslijn.* Bij gericht beschikbaar stellen is het ophalen technisch een pull, maar heeft de bron met zijn notificatie al besloten: de *"notificatie met autorisatie"* uit de GISA (H7, §7.5.2.2). TEHDAS2 noemt voor dezelfde levering aan de SPE push, pull, notified pull en *drop* ([D6.1](https://tehdas.eu/wp-content/uploads/2026/06/d6.1-guideline-for-health-data-holders-on-making-personal-and-non-personal-electronic-health-data-available-for-reuse.pdf), §4.2.1); het bewijs is steeds de vergunning.
- *Besluit en bewijs horen bij elkaar.* Het bewijs is het spoor van het besluit: een Task van de bron, een vergunning of verklaring van de HDAB, een verzoek van de burger. Een apart kenmerk voor wie het initiatief nam, zou het bewijs herhalen. Het initiatief samenvoegen met de partij (K2) werkt niet: die verschillen juist bij gericht beschikbaar stellen, bij levering aan de SPE en bij de autorisatiebeslissing voor de NVI ([Autorisatiekenmerken](#autorisatiekenmerken)).
- *De patiëntrelatie bepaalt de reikwijdte.* Een kandidaat ziet alleen de zorgvraag, een behandelaar wat nodig is, een SPE alleen gepseudonimiseerde gegevens.
- *De identificatie bepaalt wie het BSN verwerkt,* en of de ontvanger gegevens kan koppelen ([Identificatie voor Secundair Gebruik](./identification-su.html)).
- *De zeggenschap bepaalt welke consent de bron raadpleegt:* de beperking (artikel 8), de opt-out (artikel 71), het bezwaar uit de Wkkgz of het recht op niet-weten.
- *Het bewijs moet controleerbaar zijn.* De GISA kiest voor *claim-based access control* (principe A12). Een eigen Task of een vergunning kan de bron controleren; een behandelrelatie zonder verwijzing nog niet. Het kenmerk maakt zichtbaar waar dat gat zit.
- *Aansluiting op ABAC en ReBAC.* OWASP raadt ABAC en ReBAC aan boven rollen alleen, omdat een rol geen beslissing per object of relatie ondersteunt ([Authorization Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html#prefer-attribute-and-relationship-based-access-control-over-rbac)). Met B is de machtigingscode de enige rol; met D wordt zij één kenmerk van het subject.
- *Scopes (E) zeggen wát wordt gelezen, niet waarom.* Welke gegevens een verzoek mag raken, volgt uit de Task, de vergunning of de zorgtoepassing (K6), zoals [GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder) al vaststelt.

**Toets aan de EHDS.** Elk kenmerk volgt uit een voorwaarde in de EHDS: toegang voor wie de patiënt behandelt (artikel 11, lid 1), regels per categorie zorgverleners (artikel 11, lid 3), de beperking (artikel 8), de opt-out voor secundair gebruik (artikel 71), de vergunning (artikel 68) en de verplichting om alleen op grond daarvan te verwerken (artikel 61, lid 1).

**Gevolgen.**
- GF Autorisatie legt per klasse vast welke kenmerken het verzoek meedraagt, zoals het doel in `authorization_details`, en welke de bron zelf kent, zoals zijn Task of de vergunning.
- Een kenmerk dat de bron niet kan controleren, zoals een behandelrelatie zonder verwijzing, is een [open punt](#open-punten) voor GF Autorisatie.

## GF-AUTZ-ADR-4: Hoe worden transacties gegroepeerd?

**Vraag.** Hoe worden de transacties zo gegroepeerd dat GF Autorisatie niet per transactie regels hoeft te maken?

**Opties.**
- *A. Geen groepen:* regels per transactie.
- *B. Per zorgtoepassing.*
- *C. Per combinatie van voorafgaand besluit en patiëntrelatie:* autorisatieklassen.

**Besluit.** C. Tien [autorisatieklassen](#autorisatieklassen), AK-1 tot en met AK-10. Elke klasse heeft één beslisregel: wie beslist (het PDP), waar de beslissing wordt afgedwongen (het PEP), en waarop. Per klasse staan de controles uit de OWASP API Security Top 10 en de dreigingen volgens STRIDE ([Controles en dreigingen per klasse](#controles-en-dreigingen-per-klasse)). Het doel kan binnen een klasse verschillen.

**Waarom.**
- *Minder regels.* Ruim veertig transacties vallen in tien klassen.
- *Een nieuwe zorgtoepassing kiest klassen.* Zij beschrijft welke gegevens erbij horen (K6), niet opnieuw hoe de bron beslist.
- *Besluit en patiëntrelatie bepalen de beslisregel.* Het doel bepaalt de grondslag en de consent, maar niet wie beslist en waarop: `TREAT` en `ETREAT` vallen in dezelfde klasse, met een verschil in zeggenschap.
- *Toetsbaar.* Per klasse is duidelijk welke OWASP-controles de beslisregel moet dekken: op het object (API1), de eigenschap (API3) of de functie (API5). Dat maakt een dreigingsanalyse en tests per klasse mogelijk, zoals OWASP aanbeveelt (*create unit and integration test cases for authorization logic*).
- *B* zou dezelfde regel per toepassing herhalen, en verschillen binnen een toepassing verbergen ([GF-AUTZ-ADR-1](#gf-autz-adr-1-op-welk-niveau-worden-patronen-onderscheiden)).

**Toets aan de EHDS.** De EHDS regelt niet hoe autorisatieregels worden gegroepeerd.

**Gevolgen.**
- GF Autorisatie specificeert de regels per klasse.
- Een transactie die in geen klasse past, wijst op een nieuwe klasse of een nieuw kenmerk.

## GF-AUTZ-ADR-5: Welk doel heeft een aanmelding bij een kandidaat?

**Vraag.** Bij een eOverdracht, en bij een verwijzing naar meer kandidaten, ontvangt een zorgaanbieder eerst een verzoek, zonder BSN en zonder dossier. Pas na de selectie of de acceptatie ontstaat een (startende) behandelrelatie. Heeft die eerste fase een eigen purpose of use nodig?

**Opties.**
- *A. `TREAT`, met de fase in de Task bij de bron:* kandidaat (`Task.code` `request-fulfillment`) of geselecteerd (`fulfill`), zoals in de TA Workflow van Twiin.
- *B. `COC` (coordination of care),* een kindcode van `TREAT` in HL7 ActReason: *"to organize the provision and case management of an individual's healthcare, including … acting as the communication link between two or more participants concerned with a person's health"*.
- *C. `PATADMIN` (patient administration)* of een andere code onder `HOPERAT`, voor administratieve handelingen.
- *D. Een eigen code* voor de aanmelding.

**Besluit.** A. Ook de aanmelding heeft het doel `TREAT`. De bron leidt de fase af uit zijn eigen Task. Een kandidaat leest alleen de Task en de zorgvraag, met een ondoorzichtig patiënt-id; pas de geselecteerde ontvanger leest de patiënt en de gegevens. De patiëntrelatie (K4: `R3` kandidaat of `R2` startend) is een eigen kenmerk, dat de bron op zijn Task controleert, niet op het doel in het token.

**Waarom.**
- *Dezelfde grondslag.* De verwijzer regelt de vervolgzorg als deel van zijn eigen behandeling, met instemming van de patiënt ([aanname 2](#aannames)). Elke code hoort bij een grondslag ([GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder)); een code zonder eigen grondslag voegt niets toe.
- *De bron kent de fase al.* De Task staat bij de bron (TA Workflow, *Design choices*). Een code in het token herhaalt alleen wat de bron al weet, en kan er zelfs mee in strijd zijn.
- *Dataminimalisatie zit in de fase.* Wat een kandidaat mag lezen, legt de TA Workflow per fase vast (*What a candidate may read in each phase*). Een ander doel verandert dat niet.
- *Geen extra machtigingen.* Een machtiging voor `TREAT` dekt `COC` niet ([Mandate codes](./authentication.html#mandate-codes)). Met B heeft elke dienstverlener voor BgZ en eOverdracht naast `TREAT-user` ook `COC-user` nodig, en de bron `COC-custodian`.
- *C past niet.* De aanmelding gaat over de zorg aan deze patiënt, niet over de bedrijfsvoering.
- *D is maatwerk,* terwijl ActReason met `COC` al een passende code heeft als die nodig blijkt.

**Toets aan de EHDS.** Zorgverleners krijgen toegang tot de gegevens van *"natural persons under their treatment"* (artikel 11, lid 1). Een kandidaat behandelt de patiënt nog niet, en krijgt dus geen toegang tot het dossier; hij krijgt alleen het verzoek van de verwijzer. Primair gebruik omvat de verwerking *"for the provision of healthcare"* (artikel 2, lid 2, onder d); het regelen van vervolgzorg hoort daarbij.

**Gevolgen.**
- BgZ en eOverdracht blijven alleen `TREAT` accepteren ([Authentication for BgZ and eOverdracht](./authentication-bgz-eoverdracht.html#purpose-and-mandate-codes)).
- De regels van de TA Workflow voor de kandidaatfase worden deel van AK-2: een ondoorzichtig patiënt-id, geen direct identificerende gegevens in het verzoek, en de patiënt pas leesbaar na de selectie.
- De [TA Notified Pull – Exchange and Transfer](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-3-ta-notified-pull-exchange-and-transfer) ondersteunt nu alleen het *Single Fulfiller Pattern*, met het BSN vanaf het begin. Voor een aanmelding bij meer kandidaten is het *Multiple Fulfillers Pattern* nodig.
- De bron logt bij elke transactie de Task en de fase. Zo kan de burger zien dat een kandidaat alleen het verzoek las (EHDS, artikel 9).
- Wordt [aanname 2](#aannames) niet bevestigd, bijvoorbeeld omdat de aanmelding een eigen grondslag blijkt te hebben, of willen zorgaanbieders een zorgbemiddelingsplatform alleen voor aanmeldingen machtigen, dan is `COC` de code om toe te voegen, met `COC-user` en `COC-custodian`.

## GF-AUTZ-ADR-6: Welk doel heeft een deeltransactie bij een stelselvoorziening?

**Vraag.** Een verzoek aan de PRS, de NVI of het zeggenschapsregister is nodig voor een andere transactie. Welk doel en welke rol draagt het?

**Opties.**
- *A. Een eigen doel per stelselvoorziening,* zoals `HDIRECT` (patient directory) of `METAMGT` (metadata management) voor de NVI, of `HSYSADMIN` voor de PRS.
- *B. Het doel en de rol van de hoofdtransactie.*
- *C. Geen doel.*

**Besluit.** B. Een deeltransactie heeft het doel en de kant van de transactie waarvoor zij nodig is. Adressering en mandaten hebben geen patiënt en geen hoofdtransactie: adressering gebruikt `HSYSADMIN`, en een mandaat dekt alle codes die de zorgaanbieder goedkeurt.

**Waarom.**
- *Zo is het al gespecificeerd.* Een verzoek aan de PRS *"is a step of a transaction at the recipient"*, met hetzelfde doel ([GF Pseudonymisation](./pseudonymisation.html#authentication-and-authorization)); de NVI en het zeggenschapsregister accepteren per transactie bepaalde doelen ([GF Localization](./localization.html#authentication-and-authorization), [GF Citizen Data Control](./citizen-data-control.html#authentication-and-authorization)).
- *De stelselvoorziening kan per doel beslissen.* Het zeggenschapsregister geeft per doel een andere consent; de NVI geeft het doel door in de autorisatiebeslissing.
- *Doelbinding loopt door.* Met A zou een zoekvraag voor onderzoek er bij de NVI hetzelfde uitzien als een zoekvraag voor behandeling.
- *C* laat de stelselvoorziening niet toetsen of het verzoek past.

**Toets aan de EHDS.** De EHDS regelt stelselvoorzieningen niet. De burger heeft wel recht op informatie over elke toegang (artikel 9); het doel van de hoofdtransactie maakt die informatie herleidbaar.

**Gevolgen.**
- Elke stelselvoorziening publiceert welke doelen en machtigingscodes zij per transactie accepteert, zoals de tabellen in GF Localization, GF Pseudonymisation en GF Citizen Data Control.
- Een nieuw doel, zoals `PATRQT` voor de consent of `PUBHLTH`, moet bij elke stelselvoorziening worden toegevoegd die het gebruikt.

## GF-AUTZ-ADR-7: Welk doel heeft een uitwisseling op verzoek van de burger?

**Vraag.** De burger bekijkt zijn gegevens (EHDS, artikel 3), laat ze doorgeven aan een zorgaanbieder van zijn keuze (artikel 7, lid 1), of levert ze zelf aan (artikel 5, en artikel 7, lid 4). Welk doel heeft de verstrekking, ook als de ontvanger een zorgaanbieder is?

**Opties.**
- *A. `TREAT` als de ontvanger een zorgaanbieder is,* en `PATRQT` alleen als de burger zelf ontvangt.
- *B. `PATRQT` voor elke verstrekking op verzoek van de burger.* De ontvangende zorgaanbieder gebruikt de gegevens daarna voor zijn eigen doel.
- *C. Een eigen doel per recht.*

**Besluit.** B. Elke verstrekking op verzoek van de burger heeft het doel `PATRQT`, ook aan een zorgaanbieder. Het bewijs is het verzoek van de burger (K8: `burger (verzoek)`).

**Waarom.**
- *De grondslag is het recht van de burger* ([aanname 5](#aannames)), niet de behandelrelatie van de ontvanger. `PATRQT` heeft precies die grondslag ([GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder)).
- *De bron kan geen behandelrelatie toetsen.* Bij doorgeven is er geen verwijzing, en heeft de ontvanger soms nog geen behandelrelatie. Met A zou de bron een `TREAT`-verzoek krijgen dat hij niet kan onderbouwen.
- *Geen beperking.* Een beperking (artikel 8) is een keuze van de burger; zijn uitdrukkelijke verzoek gaat erover. Met `PATRQT` raadpleegt de bron geen consent ([aanname 5](#aannames)).
- *Al voorzien.* `PATRQT-user` geeft een dienstverlener het recht *"to request data at the patient's request"* ([Mandate codes](./authentication.html#mandate-codes)).
- *C* splitst één grondslag in meer codes. ActReason kent wel kindcodes voor vertegenwoordigers (`FAMRQT`, `PWATRNY`, `SUPNWK`); die zijn pas nodig als een bron vertegenwoordigers anders behandelt.

**Toets aan de EHDS.** De burger mag gegevens laten doorgeven *"immediately, free of charge and without hindrance"* (artikel 7, lid 1), en moet zijn gegevens kunnen inzien en downloaden (artikel 3). De lidstaat kan inzage tijdelijk uitstellen (artikel 3, lid 3), en regelt de machtiging van anderen (artikel 4, lid 2). Gegevens uit een wellness-app gaan alleen naar het dossier na toestemming van de burger (artikel 48, lid 2).

**Gevolgen.**
- Het verzoek van de burger moet voor de bron controleerbaar zijn: de burger authenticeert zich bij de bron, of de bron ontvangt een verklaring van een toegangsdienst. De vorm is een [open punt](#open-punten).
- De ontvangende zorgaanbieder verwerkt de gegevens daarna voor zijn eigen doel, zoals behandeling. Dat is een nieuwe verwerking, buiten deze transactie.
- Het zeggenschapsregister accepteert `PATRQT` nu niet; dat is ook niet nodig, omdat `PATRQT` geen consent raadpleegt.

## GF-AUTZ-ADR-8: Welk doel heeft uitgifte voor secundair gebruik via de HDAB?

**Vraag.** De HDAB verleent vergunningen voor zes doelen (EHDS, artikel 53, lid 1, onder a tot en met f): volksgezondheid, beleid en toezicht, statistiek, onderwijs, wetenschappelijk onderzoek, en verbetering van de zorgverlening. De [NL GF Purpose of Use ValueSet](./ValueSet-nl-gf-purpose-of-use-vs.html) kent voor secundair gebruik `HRESCH` en `HQUALIMP`. Welk doel gebruiken de bronhouder en zijn clients bij een uitgifte via de HDAB?

**Opties.**
- *A. `HRESCH` voor elke uitgifte via de HDAB.* Het doel uit artikel 53, en of een uitzondering op de opt-out is toegepast, staan in de vergunning.
- *B. Per doel uit artikel 53 een ActReason-code,* bijvoorbeeld `PUBHLTH` voor a tot en met c, `TRAIN` voor d, `HRESCH` voor e, en `HQUALIMP` of `CAREMGT` voor f.
- *C. Een eigen code* voor secundair gebruik onder de EHDS.

**Besluit.** A. `HRESCH` staat bij uitgifte voor: secundair gebruik onder hoofdstuk IV van de EHDS, ongeacht het doel uit artikel 53. Het precieze doel is een gegeven van het bewijs: de vergunning (artikel 68, lid 10, onder b). `HQUALIMP` blijft voor kwaliteitsregistraties onder de Wkkgz.

**Waarom.**
- *Eén regime, één grondslag.* De bronhouder levert op grond van artikel 60, lid 1, en de vergunning, voor elk doel uit artikel 53 op dezelfde manier. De opt-out geldt voor al het secundair gebruik (artikel 71, lid 1). Een uitzondering daarop staat in de vergunning (artikel 68, lid 10, onder c); daarvoor hoeft de bronhouder het doel niet uit het token af te leiden.
- *Aansluiting op de zeggenschap.* De opt-out staat in de consent voor secundair gebruik als sub-doel `research` onder `HRESCH` ([GF-CDC-ADR-5](./citizen-data-control-adrs.html#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd)). Met B zou een uitgifte voor beleid of statistiek buiten die opt-out vallen, tenzij elke code een eigen 'Nee' krijgt; de burger maakt bezwaar tegen secundair gebruik, niet per doel uit artikel 53.
- *Aansluiting op GF Authentication.* `HRESCH-custodian` dekt al het uitgeven van gegevens en het bijwerken van datasetbeschrijvingen in de catalogus van de HDAB ([Mandate codes](./authentication.html#mandate-codes)).
- *B past niet goed.* ActReason heeft geen code voor officiële statistiek of beleid, en doel f overlapt met kwaliteitsregistraties, die een ander regime hebben.
- *C is maatwerk.*

Het nadeel van A is dat `HRESCH` breder wordt gebruikt dan de HL7-definitie, *"healthcare research"*. Dat is aanvaardbaar, omdat de code hier het regime aanduidt, en het precieze doel in de vergunning staat.

**Toets aan de EHDS.** De HDAB verleent alleen toegang voor een doel uit artikel 53, lid 1. De vergunning beschrijft het doel en vermeldt of een uitzondering op de opt-out is toegepast (artikel 68, lid 10, onder b en c). De bronhouder stelt de gegevens beschikbaar *"in accordance with a data permit"* (artikel 60, lid 1). Na een opt-out worden gegevens niet beschikbaar gesteld onder vergunningen die daarna zijn verleend (artikel 71, lid 3).

**Gevolgen.**
- Het sub-doel `research` geldt als de opt-out van artikel 71 voor elke uitgifte via de HDAB, ook voor beleid, statistiek, onderwijs en verbetering van de zorg. De definitie van het sub-doel en de vraag in de burgerinterface noemen nu alleen onderzoek ([Open punten](#open-punten)).
- De vergunning moet voor de bronhouder controleerbaar zijn, met ten minste het doel, de uitzondering, de gegevens en de SPE. Hoe zij in het verzoek meegaat, legt GF Autorisatie vast.
- Wettelijke meldplichten vallen niet onder deze beslissing. Lopen zij via de generieke functies, dan krijgen zij een eigen doel, zoals `PUBHLTH` ([GF-AUTN-ADR-4](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#gf-autn-adr-4-wat-mag-de-dienstverlener-namens-de-zorgaanbieder), gevolgen).

# Open punten

- **Juridische bevestiging.** De [aannames](#aannames) moeten nog juridisch worden bevestigd, in het bijzonder aanname 2 (de aanmelding valt onder de behandeling door de verwijzer) en aanname 4 (de behandelrelatie als grondslag voor bevragen).
- **Behandelrelatie bij bevragen.** In AK-3 beslist de bron op een behandelrelatie die hij niet kan controleren. GF Autorisatie moet bepalen hoe de afnemer die aantoont, of hoe de bron haar vaststelt, zoals de notitie over BgZ en eOverdracht al aankondigt ([vooruitblik](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#7-vooruitblik-ondersteuning-van-de-usecase-bevraging)).
- **Beperking bij een verwijzing.** Geldt een beperking van de burger (artikel 8) ook als hij instemt met een verwijzing naar de zorgaanbieder die hij heeft uitgesloten? [Aanname 1](#aannames) gaat ervan uit dat de instemming voorgaat.
- **Opt-out voor alle doelen uit artikel 53.** Het sub-doel `research` en de vraag in de burgerinterface moeten duidelijk maken dat de opt-out geldt voor al het secundair gebruik via de HDAB, niet alleen voor onderzoek ([GF-AUTZ-ADR-8](#gf-autz-adr-8-welk-doel-heeft-uitgifte-voor-secundair-gebruik-via-de-hdab)).
- **Wettelijke meldplichten.** Lopen meldplichten via de generieke functies, dan is een doel nodig, zoals `PUBHLTH`, met een machtigingscode en een grondslag.
- **De burger als partij.** Hoe de bron het verzoek of de machtiging van de burger controleert (AK-4, AK-5), en hoe een toegangsdienst optreedt namens de burger. GF Authentication kent alleen dienstverleners met een mandaat van een zorgaanbieder.
- **De onderzoeker als partij.** De SPE autoriseert natuurlijke personen die de vergunning noemt (AK-6). Hun authenticatie, en de vorm van de vergunning in een verzoek, zijn nog niet vastgelegd.
- **Grensoverschrijdend.** Hoe een Nederlandse bron een verzoek van een buitenlandse zorgverlener via het nationale contactpunt autoriseert, zonder URA en zonder mandaat (CP-PG-9).
- **Notificaties na een abonnement.** De bron toetst vóór elke notificatie opnieuw (CP-PG-6). GF Autorisatie moet bepalen welke kenmerken hij daarvoor bewaart.
- **Logging en informeren.** Welke kenmerken de bron logt, zodat de burger kan zien wie welke gegevens met welk doel inzag, ook bij een kandidaat of bij spoed (EHDS, artikel 9; CP-GF-6).
- **Afstemming met Twiin.** De TA voor identificatie, authenticatie en autorisatie bij de TTA Harmonized Notified Pull is er nog niet. De klassen AK-1 en AK-2, en het *Multiple Fulfillers Pattern* voor de aanmelding, moeten erin terugkomen.
- **Nieuwe release van de GISA.** De GISA werkt de patronen en secundair gebruik in een volgende versie uit. De lijst van patronen wordt daarop afgestemd ([GF-AUTZ-ADR-1](#gf-autz-adr-1-op-welk-niveau-worden-patronen-onderscheiden)).
- **Dreigingsanalyse per klasse.** [Controles en dreigingen per klasse](#controles-en-dreigingen-per-klasse) noemt de belangrijkste controles en dreigingen. GF Autorisatie werkt per klasse de maatregelen en restrisico's uit, zoals [bijlage C](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#bijlage-c-beveiligingsrisicos) van de vervolgnotitie dat voor GF Authentication doet. STRIDE dekt privacydreigingen, zoals koppelen tussen vergunningen of afleiden bij welke bron een burger bekend is, alleen als *information disclosure*; een privacyanalyse, bijvoorbeeld met LINDDUN, kan dat aanvullen.

# Bijlage A: Termen per bron

De bronnen gebruiken voor dezelfde patronen verschillende namen. Een streepje betekent dat de bron het patroon niet beschrijft.

| Patroon | GISA | NEN 7545 | Twiin | EU Health Data API | TEHDAS2 | Health-RI |
|---|---|---|---|---|---|---|
| CP-PG-1 Verzoeken aan | verzoeken aan (basispatroon) | aanmelden (usecase 3) | *clinical workflow*: *Single* en *Multiple Fulfillers Pattern* | – (workflow buiten scope) | – | – |
| CP-PG-2 Gericht beschikbaar stellen | notificeren beschikbaarheid (notified pull); notificatie met autorisatie | gericht beschikbaar stellen (usecase 1) | *notified pull* (TA Notified Pull) | – | – | – |
| CP-PG-3 Gericht verzenden | verstrekken (keten-model) | gericht verzenden (push) | notificatie met volledige inhoud (*full-resource*) | publiceren (ITI-105), optioneel | – | – |
| CP-PG-4 Gericht bevragen | bevragen; gericht opvragen | gericht bevragen (usecase 2) | gerichte bevraging (TTA FHIR Pull) | *document exchange* en *resource access* (ITI-67, ITI-68) | – | – |
| CP-PG-5 Bevragen na lokaliseren | publiceren lokatie (indexed pull); ongerichte meervoudige bevraging | – | *Indexed Pull* (IHE XCA, met Mitz) | – (nationaal) | – | – |
| CP-PG-6 Abonneren en notificeren | geïnformeerd worden over; subscribe, notify | – | *receiver-initiated* abonnement (TA Notifications) | toekomstige aanpak | – | – |
| CP-PG-7 Toegang door de burger | toegang tot gegevens voor burgers | – | – | *Health Data Access Service* | – | – |
| CP-PG-8 Doorgeven op verzoek van de burger | overige rechten burgers | – | – | artikel 7 via *document exchange* | – | – |
| CP-PG-9 Grensoverschrijdend bevragen | toegang en gegevensverkeer van en naar buitenland | – | – | *cross-border via NCP* | – | – |
| CP-SG-1 Vindbaar maken | vindbaar maken van gegevens | – | – | – | catalogus (D5.3) | data zoeken; data beschikbaar maken |
| CP-SG-2 Toegang aanvragen | verzoeken tot toegang | – | – | – | aanvraag en vergunning (D6.3, D6.4) | data aanvragen |
| CP-SG-3 Haalbaarheid bepalen | – | – | – | – | haalbaarheid afstemmen (D6.3) | – |
| CP-SG-4 Leveren en ontvangen | leveren en ontvangen | – | – | – | levering door de bronhouder (D6.1); koppelen (D7.5) | toegang verlenen tot data; *trusted staging* |
| CP-SG-5 Analyseren in de SPE | toegang via de SPE; publiceren resultaten | – | – | – | SPE-levenscyclus (D7.4) | centraal analyseren |
| CP-SG-6 Gefedereerd analyseren | – | – | – | – | *federated analysis* (D7.4) | gefedereerd analyseren |
| CP-SG-7 Statistisch antwoord | – | – | – | – | *data request* (D6.1, D6.3) | – |
| CP-SG-8 Nevenbevinding terugmelden | rechten van burgers | – | – | – | nevenbevinding (D7.2) | – |
| CP-SG-9 Verstrekken op grond van de wet | – | – | – | – | – | – |

# Bijlage B: Bronnen

**Wetgeving**
- Verordening (EU) 2025/327 betreffende de Europese ruimte voor gezondheidsgegevens (EHDS): [eur-lex.europa.eu](https://eur-lex.europa.eu/eli/reg/2025/327/oj).
- Wet kwaliteit, klachten en geschillen zorg (Wkkgz), hoofdstuk 2, paragraaf 3: [wetten.overheid.nl](https://wetten.overheid.nl/BWBR0037173/).

**GISA (VZVZ, GISA Publicatie 2027)**
- [Overzicht van de publicatie](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/overview?homepageId=1886357391).
- [H3 Architectuur GIS](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921679): basispatronen en communicatiepatronen (§3.4.2.6 en §3.4.2.7).
- [H4 Uitwerking GIS Architectuurmodel](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921844): netwerk-model en keten-model (§4.1).
- [H5 Uitwerking Applicatielaag](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921900): Verzamelen (§5.2.1).
- [H7 Impact EHDS op het GIS](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921969): families van use-cases (§7.2), notified pull en indexed pull (§7.4.2), vindbaar maken (§7.5.2.2).
- [Overzicht principes en architectuurkeuzes](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151921753): GIS04, GIS-05.3, A12, A30, A31.
- [Begrippen- en afkortingenlijst](https://vzvz.atlassian.net/wiki/spaces/GISAPUB/pages/3151922053).

**Landelijk Afsprakenstelsel (Twiin-ontwikkelsupplement)**
- [10.3.1 TTA FHIR – Harmonized Notified Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-tta-fhir-harmonized-notified-pull-v2-x).
- [10.3.1.1 TA Notifications](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-1-ta-notifications-v0-10).
- [10.3.1.2 TA Workflow](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-2-ta-workflow-v0-6).
- [10.3.1.3 TA Notified Pull – Exchange and Transfer](https://ontwikkelsupplement.twiin.nl/actueel/10-3-1-3-ta-notified-pull-exchange-and-transfer).
- [10.3.3 TTA FHIR – Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-3-3-tta-fhir-pull).
- [TTA SOAP – Indexed Pull](https://ontwikkelsupplement.twiin.nl/actueel/10-2-1-tta-soap-indexed-pull).

**Standaarden**
- NEN 7545, Gegevensuitwisseling eOverdracht.
- [HL7 v3 ActReason](https://terminology.hl7.org/CodeSystem-v3-ActReason.html), waaronder `TREAT`, `COC`, `ETREAT`, `PATRQT`, `HRESCH`, `HQUALIMP` en `PUBHLTH`.
- [HL7 FHIR Bulk Data Access](https://hl7.org/fhir/uv/bulkdata/STU3/en).
- [EU Health Data API](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/priority-categories.html) (ballotversie): [Document exchange](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/document-exchange.html), [Authorization](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/authorization.html), [Regulatory anchors](https://build.fhir.org/ig/euridice-org/eu-health-data-api/en/regulatoryAnchors.html).

**Beveiliging en autorisatie**
- [OWASP Authorization Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html): onder meer *deny by default*, *validate the permissions on every request*, en de voorkeur voor ABAC en ReBAC.
- [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/editions/2023/en/0x11-t10/): API1 tot en met API10.
- [STRIDE](https://learn.microsoft.com/en-us/azure/security/develop/threat-modeling-tool-threats) (Microsoft Threat Modeling Tool).
- [NIST SP 800-162](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-162.pdf): *Guide to Attribute Based Access Control (ABAC) Definition and Considerations*.
- [Bijlage C van de vervolgnotitie](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html#bijlage-c-beveiligingsrisicos): STRIDE en OWASP voor GF Authentication.

**TEHDAS2** (overzicht: [tehdas.eu/results](https://tehdas.eu/results/))
- [D5.3](https://tehdas.eu/wp-content/uploads/2025/09/d5.3-technical-specification-for-health-data-access-bodies-on-the-national-metadata-catalogue.pdf): nationale metadatacatalogus.
- [D6.1](https://tehdas.eu/wp-content/uploads/2026/06/d6.1-guideline-for-health-data-holders-on-making-personal-and-non-personal-electronic-health-data-available-for-reuse.pdf): beschikbaar stellen door bronhouders.
- [D6.3](https://tehdas.eu/wp-content/uploads/2026/05/d6.3-guideline-for-health-data-access-bodies-on-the-procedures-and-formats-for-data-access.pdf): procedures en formats voor toegang.
- [D7.2](https://tehdas.eu/wp-content/uploads/2026/06/d7.2-guideline-for-health-data-access-bodies-on-data-minimisation-pseudonymisation-anonymisation-and-synthetic-data.pdf): dataminimalisatie en pseudonimisering.
- [D7.4](https://tehdas.eu/wp-content/uploads/2026/06/d7.4-technical-specification-for-health-data-access-bodies-on-the-implementation-of-secure-processing-environments.pdf): beveiligde verwerkingsomgevingen.
- [D7.5](https://tehdas.eu/wp-content/uploads/2026/11/d7.5-guideline-for-health-data-access-bodies-on-linkage-of-health-datasets.pdf): koppelen van datasets.
- [D8.1](https://tehdas.eu/wp-content/uploads/2026/06/d8.1-guideline-for-health-data-access-bodies-on-implementing-opt-out-from-the-secondary-use-of-health-data.pdf): opt-out.

**Health-RI Afsprakenstelsel (versie 5)**
- [Startpagina](https://health-ri.atlassian.net/wiki/spaces/HNG).
- Verhaallijnen: [data zoeken in metadata](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718435), [data aanvragen](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718547), [toegang verlenen tot data](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718717), [centraal analyseren](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718801), [gefedereerd analyseren](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282718975), [data beschikbaar maken](https://health-ri.atlassian.net/wiki/spaces/HNG/pages/2282719107).

**Gerelateerde documenten in deze gids**
- [GF Authentication](./authentication.html), [Authentication for BgZ and eOverdracht](./authentication-bgz-eoverdracht.html) en [Obtaining a mandate](./authentication-mandate.html).
- [Harmonisatie van authenticatie en autorisatie voor BgZ en eOverdracht](./authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html) en [Vervolg harmonisatie: clientregistratie en machtiging](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html).
- [GF Localization](./localization.html), [GF Pseudonymisation](./pseudonymisation.html) en [GF Care Service Directory](./csd.html).
- [GF Citizen Data Control](./citizen-data-control.html) en [GF Zeggenschap: ontwerpbeslissingen](./citizen-data-control-adrs.html).
- [Identificatie voor Secundair Gebruik](./identification-su.html) en [de ontwerpbeslissingen](./identification-su-adrs.html).
