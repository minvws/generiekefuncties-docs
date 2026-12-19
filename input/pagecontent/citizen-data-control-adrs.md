**Concept** · 7 december 2026

Dit document legt de functionele eisen en de ontwerpbeslissingen vast voor GF Zeggenschap: het zeggenschapsregister, de keuzes die de burger daarin vastlegt, en hoe bronhouders die keuzes ophalen en toepassen. Het is de basis voor [GF Citizen Data Control](./citizen-data-control.html), die de beslissingen uitwerkt in transacties en FHIR-profielen. Per beslissing staan de vraag, de opties, het besluit, de reden, de toets aan de EHDS en de gevolgen. Juridische en beleidsmatige keuzes zijn geen ontwerpbeslissingen; dit zijn [aannames](#aannames).
{: .ig-lead}

> **Let op:** Dit is een concept. Niet alle [aannames](#aannames) zijn al bevestigd (zie [Open punten](#open-punten)). Wijzigt een aanname of een beslissing, dan wordt [GF Citizen Data Control](./citizen-data-control.html) daarop aangepast.

# Documenthistorie

| Versie | Status | Datum | Auteur | Wijziging |
|--------|--------|-------|--------|-----------|
| 0.1.0 | Concept | 7 december 2026 | VWS | eerste versie: functionele eisen, aannames en ontwerpbeslissingen voor een upgrade van het zeggenschapsregister, getoetst aan de EHDS |

# Inhoudsopgave

- [Aanleiding](#aanleiding)
- [Functionele eisen](#functionele-eisen)
- [Uitgangspunten](#uitgangspunten)
- [Aannames](#aannames)
- [Begrippen](#begrippen)
- [Ontwerpbeslissingen](#ontwerpbeslissingen)
  - [GF-CDC-ADR-1: Keuzes per zorgaanbiedertype of per zorgaanbieder?](#gf-cdc-adr-1-keuzes-per-zorgaanbiedertype-of-per-zorgaanbieder)
  - [GF-CDC-ADR-2: Hoe gelden keuzes voor zorgaanbieders in andere lidstaten?](#gf-cdc-adr-2-hoe-gelden-keuzes-voor-zorgaanbieders-in-andere-lidstaten)
  - [GF-CDC-ADR-3: Welk datamodel?](#gf-cdc-adr-3-welk-datamodel)
  - [GF-CDC-ADR-4: Een of twee soorten consent?](#gf-cdc-adr-4-een-of-twee-soorten-consent)
  - [GF-CDC-ADR-5: Hoe worden de keuzes voor secundair gebruik vastgelegd?](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd)
  - [GF-CDC-ADR-6: Centraal of decentraal opslaan?](#gf-cdc-adr-6-centraal-of-decentraal-opslaan)
  - [GF-CDC-ADR-7: BSN of pseudoniem?](#gf-cdc-adr-7-bsn-of-pseudoniem)
  - [GF-CDC-ADR-8: Via welke interface legt de burger keuzes vast?](#gf-cdc-adr-8-via-welke-interface-legt-de-burger-keuzes-vast)
  - [GF-CDC-ADR-9: Hoe kent de bronhouder de actuele keuze?](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze)
  - [GF-CDC-ADR-10: Geeft het register de keuze of een beslissing terug?](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug)
  - [GF-CDC-ADR-11: Wat als het register niet bereikbaar is?](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)
- [Open punten](#open-punten)
- [Bijlage A: Bronnen](#bijlage-a-bronnen)

# Aanleiding

De European Health Data Space (EHDS) verschuift het uitgangspunt van voorafgaande toestemming naar beschikbaarheid van gegevens, tenzij de burger een recht uitoefent. Voor primair gebruik kan de burger de toegang van zorgaanbieders beperken (artikel 8), en kan een lidstaat een opt-out bieden (artikel 10); Nederland kiest daarvoor. Voor secundair gebruik heeft de burger een opt-out (artikel 71), en het recht om te verzoeken om niet in kennis te worden gesteld van nevenbevindingen (artikel 58, lid 3): het recht op niet-weten.

Ook de Nederlandse wet geeft de burger opt-outs voor secundair gebruik:
- **Lichaamsmateriaal.** Anoniem lichaamsmateriaal mag worden gebruikt voor medisch-wetenschappelijk onderzoek, zolang de patiënt geen bezwaar heeft gemaakt (BW, artikel 7:467). Het wetsvoorstel Wet zeggenschap lichaamsmateriaal (Wzl) laat lichaamsmateriaal dat voor zorg of diagnostiek is afgenomen, zonder toestemming gebruiken voor wetenschappelijk onderzoek, als de patiënt goed is geïnformeerd en geen bezwaar heeft gemaakt, behalve bij een gevoelige toepassing.
- **Kwaliteitsregistraties.** Een zorgaanbieder moet gegevens van zijn cliënten verstrekken aan een kwaliteitsregistratie in het register van het Zorginstituut. Vanaf 1 januari 2027 doet hij dat niet als de cliënt bezwaar heeft gemaakt, en informeert hij zijn cliënten vooraf over die mogelijkheid (Wkkgz, artikel 11q, lid 1, onder d, en lid 4).

Deze rechten vragen een voorziening waarin de burger zijn keuzes vastlegt, en waarin bronhouders die keuzes controleren. De [functionele eisen](#functionele-eisen) beschrijven wat die voorziening, het zeggenschapsregister, moet kunnen.

Mitz is nu binnen de generieke functies aangewezen als online toestemmingsvoorziening. In Mitz geeft de burger toestemming per type bron en type raadpleger; zonder keuze is het antwoord nee. Mitz houdt per patiënt bij welke zorgaanbieders een dossier hebben (abonnementen). Zorgaanbieders sluiten aan via een Mitz-connector, met het BSN als identificatie van de patiënt. Een bronhouder vraagt Mitz bij elke uitwisseling of hij gegevens beschikbaar mag stellen aan een raadpleger; het antwoord is ja of nee (de gesloten autorisatievraag). Mitz voldoet zo aan het controleren door de bronhouder ([FE-11](#functionele-eisen)), maar niet aan de andere eisen:
- **Toestemming in plaats van beperking.** Mitz gaat uit van toestemming; de EHDS van beschikbaarheid, met beperkingen en opt-outs (FE-1, FE-2). Keuzes voor secundair gebruik en het recht op niet-weten ontbreken (FE-4 tot en met FE-8).
- **Keuzes per zorgaanbiedertype.** Een type, zoals 'ziekenhuis' of 'apotheek', is zelfverklaard en niet gestandaardiseerd, en komt niet mee bij raadplegingen uit andere lidstaten. De burger kan de toegang van zorgaanbieders buiten Nederland dan niet beperken (FE-3).
- **Privacy.** Mitz is een landelijke database met BSN, naam, adres, keuzes en abonnementen, en weet dus ook waar dossiers liggen. Dat maakt haar een aantrekkelijk doelwit, en bronhouders zonder BSN kunnen de keuze niet controleren (FE-13).
- **Gesloten aansluiting.** Zorgaanbieders sluiten aan via productspecifieke connectors, niet via de generieke functies ([uitgangspunten](#uitgangspunten)).
- **Beschikbaarheid.** Valt Mitz uit, dan kan een bronhouder de keuze niet controleren, en ligt de uitwisseling stil (*single point of failure*, FE-14).

Een oplossing raakt de kern van Mitz: het uitgangspunt (toestemming), het model (types), de identificatie (BSN) en de koppelingen. Dit document begint daarom met een aangepast ontwerp: een upgrade van het zeggenschapsregister. De functie blijft dezelfde: de burger legt zijn keuzes op één plek vast, en bronhouders passen ze toe. Het register gedraagt zich als een bronhouder die consents beschikbaar stelt, zoals de *Advance Directives* in de European Patient Summary (EPS), de eerste EHDS-uitwisseling voor primair gebruik, en de wilsverklaringen en behandelaanwijzingen in de Nederlandse informatiestandaard [Proactieve Zorgplanning (PZP)](https://api.iknl.nl/docs/pzp/r4/en/). Beide gebruiken FHIR R4 Consent. Omdat bestaande toestemmingen niet worden hergebruikt ([aanname 5](#aannames)), hoeft het ontwerp niet aan te sluiten op het datamodel van Mitz.

# Functionele eisen

De eisen volgen uit de rechten van de burger in de EHDS en de Nederlandse wet, en uit de [aannames](#aannames). Ze beschrijven wat het zeggenschapsregister, samen met de burgerinterface, moet kunnen, los van het ontwerp. De laatste kolom geeft de ontwerpbeslissingen die de eis uitwerken.

**De burger**

| Eis | De burger kan … | Bron | Uitgewerkt in |
|---|---|---|---|
| FE-1 | aangeven welke zorgaanbieders zijn gezondheidsgegevens niet mogen raadplegen (beperking). | EHDS, art. 8 | [ADR-1](#gf-cdc-adr-1-keuzes-per-zorgaanbiedertype-of-per-zorgaanbieder), [ADR-3](#gf-cdc-adr-3-welk-datamodel) |
| FE-2 | alle zorgaanbieders uitsluiten (algemene beperking), en dan zorgaanbieders noemen die zijn gegevens wel mogen raadplegen. | EHDS, art. 8; [aanname 2](#aannames) | [ADR-3](#gf-cdc-adr-3-welk-datamodel) |
| FE-3 | ook zorgaanbieders in andere lidstaten uitsluiten of noemen; zorgverleners hebben over de grens toegang via MyHealth@EU. | EHDS, art. 8 en art. 11, lid 2 | [ADR-2](#gf-cdc-adr-2-hoe-gelden-keuzes-voor-zorgaanbieders-in-andere-lidstaten) |
| FE-4 | bezwaar maken tegen het verstrekken van zijn gegevens aan kwaliteitsregistraties. | Wkkgz, art. 11q, lid 1, onder d (vanaf 1 januari 2027) | [ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) |
| FE-5 | bezwaar maken tegen onderzoek met zijn gezondheidsgegevens (opt-out secundair gebruik). | EHDS, art. 71 | [ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent), [ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) |
| FE-6 | als hij onderzoek toestaat, toch bezwaar maken tegen onderzoek met zijn lichaamsmateriaal of zijn vaccinatiegegevens. | BW, art. 7:467, en het wetsvoorstel Wzl (lichaamsmateriaal); beleid (vaccinatiegegevens) | [ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) |
| FE-7 | onderzoek met zijn ruwe genetische gegevens (de volgorde van zijn DNA) toestaan; zonder 'Ja' gebeurt dat niet. | EHDS, art. 51, lid 1, onder f, en lid 4; [aanname 6](#aannames) | [ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) |
| FE-8 | verzoeken om niet in kennis te worden gesteld van een nevenbevinding (recht op niet-weten); de lidstaat kan daar voorwaarden aan stellen. | EHDS, art. 58, lid 3, en overweging 67 | [ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) |
| FE-9 | zijn keuzes op één plek bekijken, en ze op elk moment, zonder reden en omkeerbaar wijzigen. | EHDS, art. 71, lid 1; [aanname 4](#aannames) | [ADR-6](#gf-cdc-adr-6-centraal-of-decentraal-opslaan), [ADR-8](#gf-cdc-adr-8-via-welke-interface-legt-de-burger-keuzes-vast) |
| FE-10 | begrijpen wat een keuze betekent, via een toegankelijk en begrijpelijk mechanisme; bij een beperking wordt hij gewezen op de gevolgen voor zijn zorg. | EHDS, art. 8 en art. 71, lid 2 | [ADR-8](#gf-cdc-adr-8-via-welke-interface-legt-de-burger-keuzes-vast) |

**De bronhouder**

| Eis | De bronhouder kan … | Bron | Uitgewerkt in |
|---|---|---|---|
| FE-11 | bij een bevraging door een raadpleger de actuele keuze van de burger controleren. | EHDS, art. 8 en art. 11 | [ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze), [ADR-10](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug) |
| FE-12 | vóór een levering voor secundair gebruik, aan de HDAB of een kwaliteitsregistratie, en vóór re-identificatie bij een nevenbevinding de keuze van de burger controleren. Een opt-out geldt voor vergunningen die daarna worden verleend. | EHDS, art. 71, lid 3, en art. 58, lid 3; Wkkgz, art. 11q | [ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent), [ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze) |
| FE-13 | de keuze controleren zonder het BSN te verwerken, als hij het BSN voor zijn eigen doelen niet verwerkt. | EHDS, art. 71, lid 8 | [ADR-7](#gf-cdc-adr-7-bsn-of-pseudoniem) |
| FE-14 | de keuze ook toepassen als het register niet bereikbaar is, zonder dat een beperking vervalt. | Beschikbaarheid van de zorg | [ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is) |

Een bezwaar geldt niet waar de wet het gebruik toch toestaat. Een lidstaat kan bijvoorbeeld gegevens ondanks een opt-out beschikbaar stellen aan publieke organisaties met een taak in de volksgezondheid (EHDS, artikel 71, lid 4). De bronhouder past zulke uitzonderingen toe.

**Het zeggenschapsregister**

| Eis | Het zeggenschapsregister … | Bron | Uitgewerkt in |
|---|---|---|---|
| FE-15 | laat een zorgaanbieder niet zien wat de burger over hemzelf heeft gekozen, als raadpleger of als bronhouder. | EHDS, art. 8: *"The fact that a natural person has restricted access … shall not be visible to healthcare providers."* | [ADR-10](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug); [aanname 4](#aannames) |
| FE-16 | laat een keuze gelden voor alle bronhouders, ook voor bronhouders die de burger niet kent; een gewijzigde keuze geldt direct. | EHDS, art. 8 en art. 71, lid 3 | [ADR-6](#gf-cdc-adr-6-centraal-of-decentraal-opslaan), [ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze) |


# Uitgangspunten

Naast de functionele eisen gelden deze uitgangspunten voor het ontwerp. Het zijn de niet-functionele eisen en de ontwerpprincipes.

- **De EHDS is de toetssteen.** Elke eis en elke beslissing is getoetst aan de tekst van de verordening ([Verordening (EU) 2025/327](https://eur-lex.europa.eu/eli/reg/2025/327/oj)). De EHDS geeft de burger rechten, en laat de lidstaat de regels en waarborgen vaststellen. Zij schrijft geen register, datamodel of architectuur voor: of keuzes centraal of decentraal worden opgeslagen, of een beperking per zorgaanbieder of per type geldt, met welk kenmerk de burger wordt geïdentificeerd, in welk formaat keuzes worden vastgelegd, en hoe een bronhouder de actuele keuze kent, zijn nationale keuzes. De ontwerpbeslissingen maken die keuzes, elk met een toets aan de EHDS.
- **Eén model voor Nederland en Europa.** Een keuze werkt ook voor zorgaanbieders in andere lidstaten. Zij hebben geen URA en geen Nederlands zorgaanbiedertype.
- **Begrijpelijk voor de burger.** Een keuze doet wat de burger denkt dat ze doet, in Nederland en daarbuiten. De vragen zijn op taalniveau B1, zoals in het prototype.
- **Zo weinig mogelijk persoonsgegevens.** Het register bewaart geen BSN, naam, adres of e-mailadres, en weet niet waar dossiers liggen (AVG, artikel 5, lid 1, onder c).
- **Aansluiten op de generieke functies.** Het register gebruikt [GF Authentication](./authentication.html) voor de 'koppeling' en [GF Pseudonymisation](./pseudonymisation.html) om het BSN te pseudonimiseren (net als [GF Localization](./localization.html)). De content en transacties volgen de FHIR-standaard (net als EHDS uitwisselingen en [GF Adressering](./csd.html)). Er zijn geen productspecifieke connectors.
- **Standaarden boven maatwerk.** Bij voorkeur FHIR en HL7-codelijsten die al in de EHDS-uitwisselingen worden gebruikt.

# Aannames

Juridische en beleidsmatige keuzes zijn geen architecturele ontwerpbeslissingen. De eisen en het ontwerp steunen op de volgende uitkomsten; zij bepalen welke opties er zijn. Niet alle aannames zijn al bevestigd ([Open punten](#open-punten)).

1. **Een upgrade van het zeggenschapsregister.** Of de upgrade een nieuwe versie van Mitz wordt of een nieuwe voorziening, is een beleidskeuze. Dit document gaat daar niet over; de beslissingen gelden voor beide.
2. **Beperking in plaats van toestemming.** Delen is het uitgangspunt: zorgverleners hebben toegang tot de relevante gegevens van wie zij behandelen (EHDS, artikel 11, lid 1), en de burger kan die toegang beperken (artikel 8). Zonder vastgelegde keuze is delen toegestaan. De burger kan ook alle zorgaanbieders uitsluiten (een algemene beperking), en dan zorgaanbieders noemen die wel toegang hebben. Zo houdt hij uitwisseling met de zorgaanbieders waar hij onder behandeling is. De burgerinterface wijst op de gevolgen van een beperking voor zijn zorg (artikel 8).
3. **Spoed valt buiten zeggenschap.** Uitwisselingen bij spoed (purpose-of-use: `ETREAT`) vallen buiten de consent. Het register en de consent hebben daarbij geen rol, en de burgerinterface stelt geen vraag over spoed. De EHDS staat toegang ondanks een beperking of opt-out toe als dat nodig is voor een vitaal belang (artikel 10, lid 2, en artikel 11, lid 5); die toegang wordt gelogd en is voor de burger zichtbaar (artikel 9).
4. **Alleen de burger legt keuzes vast.** Een zorgverlener legt geen keuzes vast namens de burger, zoals nu met de dossierhoudersknop en de raadplegersknop van Mitz. Een beperking is niet zichtbaar voor zorgverleners (artikel 8), en een wilsuiting via een zorgverlener is achteraf moeilijk aan te tonen. Vertegenwoordiging, bijvoorbeeld van minderjarigen of door een wettelijk vertegenwoordiger, en ondersteuning van minder digitaal vaardige burgers zijn aparte functies, met een eigen wettelijk kader.
5. **Bestaande toestemmingen worden niet hergebruikt.** De toestemmingen die nu in Mitz of bij zorgaanbieders staan, steunen op het beroepsgeheim (BW, artikel 7:457) en artikel 15a van de Wabvpz, en in Mitz op zorgaanbiedertypes. Hun betekenis verschilt van die van een beperking onder de EHDS; ze worden niet omgezet. Na de overgang gelden de standaardkeuzes. Burgers krijgen uitleg, en leggen een beperking zo nodig opnieuw vast. Dat geldt ook voor wie eerder niets koos, in de veronderstelling dat dit delen voorkomt.
6. **Genetische gegevens alleen na een 'Ja'.** De EHDS stelt genetische, epigenomische en genomische gegevens beschikbaar voor secundair gebruik (artikel 51, lid 1, onder f), maar laat een lidstaat voor die gegevens strengere maatregelen en extra waarborgen invoeren (artikel 51, lid 4). Dit ontwerp neemt aan dat Nederland dat doet voor de ruwe genetische gegevens, de volgorde van het DNA: onderzoek daarmee mag alleen als de burger 'Ja' kiest. Uitslagen die daaruit zijn afgeleid, zoals een gevonden variant, vallen onder de andere gezondheidsgegevens. Nederland meldt zo'n maatregel aan de Europese Commissie.

# Begrippen

De belangrijkste begrippen in dit document. [GF Citizen Data Control](./citizen-data-control.html) gebruikt de Engelse termen tussen haakjes. Andere begrippen worden uitgelegd waar ze voor het eerst voorkomen.

| Begrip | Betekenis |
|---|---|
| Zeggenschapsregister | Het centrale register waarin de keuzes van burgers staan, onder een pseudoniem (*Citizen Data Control Register*). |
| Burgerinterface | De omgeving waarin de burger zijn keuzes bekijkt en vastlegt: een centrale webapplicatie, of een functie in een app voor Mijn Gezondheidsoverzicht (MGO) of een persoonlijke gezondheidsomgeving (PGO) (*Consent Management Client*). |
| Bronhouder | Een partij die gegevens van de burger heeft en beschikbaar stelt (*custodian*). |
| Raadpleger | De zorgaanbieder die gegevens opvraagt (*data user*). |
| Beperking | Een keuze van de burger die de toegang van zorgaanbieders tot zijn gegevens beperkt (EHDS, artikel 8). Een algemene beperking geldt voor alle zorgaanbieders: het antwoord 'Nee' in de burgerinterface. |
| Uitzondering | De zorgaanbieders, of het sub-doel, waarvoor het omgekeerde geldt van de hoofdkeuze. In een FHIR Consent een geneste `provision`. |
| Purpose of use | Het doel van een uitwisseling, als code uit HL7 v3 ActReason, zoals `TREAT` (behandeling) of `HRESCH` (onderzoek). |
| Sub-doel | Een vraag over secundair gebruik in de burgerinterface, als code die een purpose of use specialiseert, zoals `quality-registry` ([GF-CDC-ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd)). |
| Pseudoniem (ZR) | Het pseudoniem waaronder het register de burger kent. De Pseudonym Registration Service (PRS) maakt het alleen voor het register, met een OPRF-evaluatie ([GF-PSD-1](./pseudonymisation.html#gf-psd-1-evaluate-blinded-input)). |

# Ontwerpbeslissingen

Hieronder staan elf ontwerpbeslissingen (*architecture decision records*). Elke beslissing beschrijft de vraag, de opties, het besluit, de reden en de gevolgen, en waar relevant de toets aan de EHDS. De tabel vat de besluiten samen.

| ADR | Vraag | Besluit | EHDS |
|---|---|---|---|
| [GF-CDC-ADR-1](#gf-cdc-adr-1-keuzes-per-zorgaanbiedertype-of-per-zorgaanbieder) | Keuzes per zorgaanbiedertype of per zorgaanbieder? | Per zorgaanbieder (optie C); categorieën alleen in de burgerinterface | Kent geen zorgaanbiedertypes |
| [GF-CDC-ADR-2](#gf-cdc-adr-2-hoe-gelden-keuzes-voor-zorgaanbieders-in-andere-lidstaten) | Hoe gelden keuzes voor zorgaanbieders in andere lidstaten? | Hetzelfde model als in Nederland; een uitzondering noemt de identificatie uit het nationale register | Beperking geldt voor alle zorgverleners (art. 8 en 11) |
| [GF-CDC-ADR-3](#gf-cdc-adr-3-welk-datamodel) | Welk datamodel? | FHIR R4 Consent, aansluitend bij de Advance Directive in de EPS en bij IHE PCF | Regelt dit niet |
| [GF-CDC-ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent) | Een of twee soorten consent? | Twee: primair gebruik (`TREAT`) en secundair gebruik (`HRESCH`, `HQUALIMP`) | Verschillende rechten (art. 8 en 71) |
| [GF-CDC-ADR-5](#gf-cdc-adr-5-hoe-worden-de-keuzes-voor-secundair-gebruik-vastgelegd) | Hoe worden de keuzes voor secundair gebruik vastgelegd? | Opt-out, met per vraag een sub-doel; lichaamsmateriaal, vaccinatiegegevens en ruwe genetische gegevens als vervolgvragen (`Specimen`, `Immunization`, `MolecularSequence`); `HQUALIMP` in de NL GF Purpose of Use ValueSet | Opt-out (art. 71); recht op niet-weten (art. 58, lid 3) |
| [GF-CDC-ADR-6](#gf-cdc-adr-6-centraal-of-decentraal-opslaan) | Centraal of decentraal opslaan? | Centraal | Regelt dit niet |
| [GF-CDC-ADR-7](#gf-cdc-adr-7-bsn-of-pseudoniem) | BSN of pseudoniem? | Alleen een pseudoniem van de PRS, zoals bij de NVI | Geen extra gegevens alleen voor de opt-out (art. 71, lid 8) |
| [GF-CDC-ADR-8](#gf-cdc-adr-8-via-welke-interface-legt-de-burger-keuzes-vast) | Via welke interface legt de burger keuzes vast? | Via een API; de interface kan centraal of in een MGO/PGO-app | Regelt dit niet |
| [GF-CDC-ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze) | Hoe kent de bronhouder de actuele keuze? | Raadplegen bij elke beslissing; de bronhouder bewaart de laatste uitkomst; geen abonnementen of notificaties | Regelt dit niet |
| [GF-CDC-ADR-10](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug) | Geeft het register de keuze of een beslissing terug? | De consent, zonder de keuzes over de vragende organisatie; de bronhouder bewaart haar en toont de beperking niet | Beperking niet zichtbaar voor zorgaanbieders (art. 8) |
| [GF-CDC-ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is) | Wat als het register niet bereikbaar is? | De bewaarde consent; zonder bewaarde uitkomst *fail closed* | Regelt dit niet |

## GF-CDC-ADR-1: Keuzes per zorgaanbiedertype of per zorgaanbieder?

**Vraag.** Legt de burger keuzes vast voor typen zorgaanbieders, zoals 'alle apotheken', of voor afzonderlijke zorgaanbieders?

**Opties.**
- *A. Het type zoals in Mitz.* De raadpleger verklaart zijn type zelf en stuurt het mee in elke vraag.
- *B. Het type uit de SBI.* Het type wordt afgeleid uit de SBI-code van de KvK, en is te controleren tegen het LRZa. De code blijft zelfverklaard en Nederlands.
- *C. Zonder type.* Een keuze noemt zorgaanbieders bij hun identificatie (URA). De burgerinterface kan zorgaanbieders groeperen om te helpen zoeken.

**Besluit.** C. Een uitzondering noemt zorgaanbieders bij hun identificatie. Het register en de uitwisseling kennen geen type. 

**Waarom.**
- *Het type bestaat juridisch niet.* De Wkkgz kent alleen de zorgaanbieder. Een ziekenhuis met een poliklinische apotheek kan één organisatie zijn. Binnen één zorgaanbieder delen betrokken zorgverleners gegevens zonder aparte toestemming (BW, artikel 7:457, lid 2). Een keuze als "apotheken mogen mijn gegevens niet zien" werkt dan maar half.
- *Onterechte weigeringen.* Bronhouders die gegevens niet per type (kunnen) scheiden, controleren op alle types; dit is de huidige praktijk. Een apotheekhoudende huisarts weigert dan huisartsgegevens aan een ziekenhuis, als toestemming voor apotheekgegevens ontbreekt.
- *Geen uitgever en geen controle.* Niemand stelt het type vast; de raadpleger verklaart het zelf, en de bron gelooft dat. De wens om zorgaanbieders per type apart te identificeren leidt tot de 'URA-problematiek' bij het CIBG.
- *Werkt niet in Europa.* De EHDS en de uitvoeringshandeling 2026/2099 kennen geen types. Een beperking op 'ziekenhuizen' geldt dan niet voor ziekenhuizen in het buitenland, terwijl de burger dat wel denkt.
- *Minder techniek.* Geen type in elke uitwisseling, en geen dienst om het type toe te wijzen of te controleren.
- *Geen bestaande registraties om op aan te sluiten.* Bestaande toestemmingen per type worden niet hergebruikt ([aanname 5](#aannames)). Het voordeel van optie A, dat keuzes in Mitz bruikbaar blijven, vervalt daarmee; ook bij optie A leggen burgers hun keuzes opnieuw vast.

**Gevolgen.**
- Een burger kan geen type uitsluiten waarmee hij nog geen behandelrelatie heeft. Een categorie in de burgerinterface selecteert alleen de zorgaanbieders die op dat moment in de categorie zitten. Of burgers meer nodig hebben, moet worden bevestigd ([Open punten](#open-punten)).
- Een uitzondering geldt voor de hele zorgaanbieder, ook als die meer soorten zorg levert.

## GF-CDC-ADR-2: Hoe gelden keuzes voor zorgaanbieders in andere lidstaten?

**Vraag.** Hoe beperkt een burger de toegang van zorgaanbieders buiten Nederland?

**Opties.**
- *Een aparte Europese keuze,* naast de keuzes voor Nederlandse zorgaanbieders, eventueel per lidstaat. Bij de keuze voor zorgaanbiedertypes (optie A en B in [ADR-1](#gf-cdc-adr-1-keuzes-per-zorgaanbiedertype-of-per-zorgaanbieder)) is die nodig, omdat een buitenlandse raadpleger geen type heeft. Het nationale contactpunt moet ook voorkomen dat een raadpleging uit Nederland via de Europese route een Nederlandse beperking omzeilt.
- *Hetzelfde model als in Nederland.* 'Ja' en 'Nee' gelden voor alle zorgaanbieders in de EU. Een uitzondering noemt een buitenlandse zorgaanbieder bij zijn identificatie in het nationale register van zijn lidstaat.

**Besluit.** Hetzelfde model. Het prototype laat de burger een land kiezen en het nummer van de zorgaanbieder invoeren, zoals het KBO-nummer in België of het IK-nummer in Duitsland.

**Waarom.**
- *Eén keuze die overal geldt.* Een algemene beperking geldt ook voor zorgaanbieders in andere lidstaten. Met types konden burgers de toegang voor zorgaanbieders buiten Nederland juist niet beperken.
- *Geen omweg.* Dezelfde keuze geldt, langs welke route een raadpleging ook komt.

**Toets aan de EHDS.** Zorgverleners hebben over de grens toegang via MyHealth@EU (artikel 11, lid 2). Een beperking geldt voor zorgverleners en zorgaanbieders in het algemeen (artikel 8), niet alleen in de eigen lidstaat.

**Gevolgen.**
- Het nationale contactpunt moet de identiteit van de buitenlandse zorgaanbieder doorgeven, zoals de uitvoeringshandeling 2026/2099 vraagt.
- Per lidstaat moet worden vastgesteld welk register en welk identificatiesysteem gelden.

## GF-CDC-ADR-3: Welk datamodel?

**Vraag.** In welk formaat legt het register de keuzes vast en stelt het ze beschikbaar?

**Opties.**
- *Het model van Mitz* (FHIR-package `vzvz.fhir.mitz`), met toestemmingen per type en de gesloten autorisatievraag.
- *IHE Privacy Consent on FHIR (PCF),* een IHE-profiel met actoren, de transactie Access Consent [ITI-108] en Consent-profielen.
- *FHIR R4 Consent, zoals de Advance Directive in de EPS* ([consent-eu-eps](https://build.fhir.org/ig/hl7-eu/eps/en/StructureDefinition-consent-eu-eps.html)) *en de wilsverklaring in PZP* ([ACP-AdvanceDirective](https://api.iknl.nl/docs/pzp/r4/en/StructureDefinition-ACP-AdvanceDirective.html)).
- *Een eigen model.*

**Besluit.** FHIR R4 Consent, aansluitend bij de EHDS Advance Directive Consent, met eigen profielen ([ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent)). De keuzes gebruiken HL7-codelijsten: een purpose of use per `provision`, en de zorgaanbieders als `actor`, zoals het HL7-voorbeeld [Withhold consent for disclosure to a specific provider organization](https://hl7.org/fhir/R4/consent-example-notOrg.json.html). Het type van de hoofdregel (`provision.type`) legt de keuze vast, zoals in IHE PCF; er is geen `policyRule`. Bij primair gebruik wordt 'Ja' een `permit` met een uitzondering `deny`, en 'Nee' (een algemene beperking) een `deny` met een uitzondering `permit` ([aanname 2](#aannames)). De actoren, transacties en profielen sluiten zo veel mogelijk aan aan op IHE PCF.

**Waarom.**
- *Het register gedraagt zich als een bronhouder.* In de EPS, de eerste EHDS-uitwisseling, stellen bronhouders *Advance Directives* al als FHIR Consent beschikbaar. In Nederland doet PZP hetzelfde voor wilsverklaringen en behandelaanwijzingen, op basis van de nl-core-profielen. Dezelfde basis houdt de implementatielast laag.
- *Standaard boven maatwerk.* FHIR R4 Consent en de HL7-codelijsten zijn internationaal; het HL7-voorbeeld past op de vraag "deze zorgaanbieder niet".
- *Hetzelfde doel als bij de uitwisseling.* De consent gebruikt dezelfde codelijst als `purpose_of_use` in [GF Authentication](./authentication.html). Een bronhouder vergelijkt het doel van een verzoek dus direct met de consent.
- *Geen `policyRule`.* In HL7 v3 is `OPTIN` de instemming en `OPTOUT` het bezwaar van de patiënt. Dat is iets anders dan 'opt-out' als stelsel, zoals de EHDS het woord gebruikt: gegevens zijn beschikbaar, tenzij de burger bezwaar maakt. Een burger die instemt, zou in dat stelsel `OPTOUT` krijgen. De hoofdregel legt de keuze eenduidig vast, en IHE PCF gebruikt `policyRule` ook niet.
- *Het model van Mitz past niet.* Het steunt op het zorgaanbiedertype ([ADR-1](#gf-cdc-adr-1-keuzes-per-zorgaanbiedertype-of-per-zorgaanbieder)) en op toestemming in plaats van beperking ([aanname 2](#aannames)).


**Gevolgen.**
- *Bronhouders en hun leveranciers,* zoals EPD-leveranciers en serviceproviders die namens bronhouders uitwisselen, lezen een FHIR R4 Consent en passen de regels toe uit [Evaluating a consent](./citizen-data-control.html#evaluating-a-consent), in plaats van de gesloten autorisatievraag van Mitz. Software die al Advance Directives uit de EPS of wilsverklaringen uit PZP verwerkt, kan de verwerking van de elementen hergebruiken.
- *Leveranciers van een burgerinterface,* zoals MGO- en PGO-apps, leggen per burger ten hoogste twee consents vast ([ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent)). Ze kunnen een consent vooraf toetsen met een standaard FHIR-validator; de invarianten in de profielen houden ongeldige combinaties tegen.
- *De beheerder van het register* kan een standaard FHIR-server gebruiken, maar moet die aanpassen: zoeken met `POST` en het PRS-object, geen `read` en `delete`, aanmaken alleen voorwaardelijk en wijzigen met `If-Match`, en de vrager wegfilteren ([ADR-10](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug)). Een standaard IHE PCF Consent Registry volstaat daarom niet.


## GF-CDC-ADR-4: Een of twee soorten consent?

**Vraag.** Legt het register alle keuzes van een burger vast in één consent, in één consent per vraag, of in één consent per soort gebruik?

**Opties.**
- *Eén consent* met alle keuzes.
- *Eén consent per vraag:* vijf per burger.
- *Eén consent per soort gebruik:* primair en secundair.

**Besluit.** Twee soorten, elk met een eigen profiel: een consent voor primair gebruik (`TREAT`) en een consent voor secundair gebruik (`HRESCH` en `HQUALIMP`). Een burger heeft van elke soort ten hoogste één.

**Waarom.**
- *Andere regels.* Bij primair gebruik is de keuze een beperking met uitzonderingen per zorgaanbieder, als `permit` of `deny` (artikel 8). Bij secundair gebruik is het altijd een opt-out (artikel 71), per sub-doel, zonder zorgaanbieders.
- *Andere vragers.* Een zorgaanbieder vraagt vóór een uitwisseling voor zorg; een bronhouder vóór een levering aan de HDAB of een kwaliteitsregistratie, of vóór re-identificatie bij een nevenbevinding. Elk krijgt alleen de consent voor zijn doel (doelbinding en dataminimalisatie).
- *Eén consent per vraag splitst wat samenhoort.* De vraag over zorg en de lijst uitzonderingen horen bij elkaar, en vijf resources per burger maken het beheer zwaarder zonder voordeel.

**Gevolgen.**
- Het doel in de hoofdregel (`provision.purpose`) onderscheidt de twee; een bronhouder zoekt met `purpose`.
- Het register weigert een zoekvraag naar een soort consent die het doel van het access token niet dekt.

## GF-CDC-ADR-5: Hoe worden de keuzes voor secundair gebruik vastgelegd?

**Vraag.** Hoe worden de vragen over kwaliteitsregistraties, onderzoek, onderzoek met lichaamsmateriaal, vaccinatiegegevens en ruwe genetische gegevens, en nevenbevindingen vastgelegd?

**Opties.**
- *Eén opt-out voor al het secundair gebruik,* alleen aan of uit.
- *Per vraag een HL7-ActReason-code.* (een standaard waardenlijst) ActReason kent geen aparte codes voor kwaliteitsregistraties, nevenbevindingen of soorten gegevens. Voor lichaamsmateriaal komt `CLINTRCHNPC` (*clinical trial research without patient care*) het dichtst in de buurt, maar die code dekt alleen klinische trials.
- *Per vraag een eigen sub-doel,* dat een ActReason-code specialiseert, zoals `research-body-material` voor lichaamsmateriaal.
- *Een eigen sub-doel per vraag, en de soort gegevens bij onderzoek als beperking van `HRESCH`:* een `deny` voor `HRESCH` met een `class`: het FHIR-resourcetype van die gegevens.

**Besluit.** Een opt-out, met per vraag een sub-doel, en de soort gegevens bij onderzoek als beperking van `HRESCH`. De hoofdregel van de consent voor secundair gebruik staat `HQUALIMP` en `HRESCH` altijd toe (`permit`). Elke 'Nee' is een uitzondering `deny` met een sub-doel uit de [NL GF Secondary Use Purpose CodeSystem](./CodeSystem-nl-gf-secondary-use-purpose-cs.html):

| Sub-doel | Vraag in het prototype | Specialiseert |
|---|---|---|
| `quality-registry` | Kwaliteitsregistraties | `HQUALIMP` |
| `research` | Gezondheidsgegevens voor onderzoek | `HRESCH` |
| `incidental-findings` | Bericht over een aandoening die te behandelen is | `HRESCH` |

Lichaamsmateriaal, vaccinatiegegevens en ruwe genetische gegevens zijn vervolgvragen op de vraag over onderzoek, en gelden alleen als de burger onderzoek toestaat. Een 'Nee' is een uitzondering `deny` voor `HRESCH`, beperkt tot die soort gegevens:

| Vervolgvraag | Standaard | Beperking |
|---|---|---|
| Lichaamsmateriaal | Ja | `class` `Specimen` |
| Vaccinatiegegevens | Ja | `class` `Immunization` |
| Genetische gegevens | Nee ([aanname 6](#aannames)) | `class` `MolecularSequence` |

Een 'Nee' op onderzoek dekt alle soorten gegevens; de vervolgvragen vervallen dan.


**Waarom.**
- *Een soort gegevens is geen doel.* Het doel blijft onderzoek (`HRESCH`); een vervolgvraag gaat over wát onderzoekers gebruiken. FHIR Consent legt dat vast in `class`, met standaardcodes in plaats van eigen codes. `CLINTRCHNPC` past niet: onderzoek met lichaamsmateriaal is meestal geen klinische trial, en een trial zonder zorgverlening gebruikt niet altijd lichaamsmateriaal.
- *Een resourcetype per soort gegevens.* Lichaamsmateriaal, vaccinaties en ruwe genetische gegevens hebben elk een eigen FHIR-resourcetype (`Specimen`, `Immunization`, `MolecularSequence`). De extra gevoeligheid van genetische gegevens zit in de ruwe gegevens: de DNA-volgorde is uniek voor een persoon, zegt ook iets over familieleden, en kan later nog voor andere vragen worden geanalyseerd. Uitslagen die daaruit zijn afgeleid, zoals een gevonden variant in een Observation, vallen onder de andere gezondheidsgegevens. Een gevoeligheidscode als `GDIS` (*genetic disease information sensitivity*) zou ook die uitslagen raken, en vraagt dat bronhouders hun gegevens labelen.
- *Vervolgvragen, geen losse vragen.* Wie onderzoek weigert, weigert ook onderzoek met zijn lichaamsmateriaal, vaccinatiegegevens en ruwe genetische gegevens. Alleen wie onderzoek toestaat, kan een soort gegevens nog uitsluiten. Drie invarianten borgen dat (`nl-gf-consent-su-2` tot en met `su-4`).
- *Geen kwaliteitsverbetering met lichaamsmateriaal.* De vraag gaat over onderzoek (BW, artikel 7:467, en de Wzl), niet over kwaliteitsverbetering (`HQUALIMP`).
- *Verschillende regimes.* De opt-out voor secundair gebruik komt uit de EHDS (artikel 71), het bezwaar tegen kwaliteitsregistraties uit de Wkkgz (artikel 11q), en het bezwaar tegen onderzoek met lichaamsmateriaal uit het BW (artikel 7:467) en straks de Wzl ([Aanleiding](#aanleiding)). Voor genetische gegevens kan Nederland strengere waarborgen invoeren (artikel 51, lid 4). Elk regime heeft een eigen reikwijdte: het bezwaar uit de Wkkgz geldt bijvoorbeeld voor kwaliteitsregistraties in het register van het Zorginstituut. Eén schakelaar zou de burger meer of minder beloven dan de wet regelt.
- *Aansluiting op het doel.* Elk sub-doel verwijst naar een ActReason-code. Een verzoek met `HRESCH` of `HQUALIMP` leidt zo naar de sub-doelen die erbij horen.
- *Het recht op niet-weten is een apart recht.* Het hoort niet bij de opt-out. Als sub-doel `incidental-findings` legt een `deny` het verzoek vast om niet in kennis te worden gesteld; de bronhouder controleert het bij re-identificatie na een nevenbevinding ([GF-ID-ADR-10](./identification-su-adrs.html#gf-id-adr-10-waar-en-wanneer-vindt-de-zeggenschapscheck-plaats)).
- *Uitbreidbaar.* Een nieuwe vraag is een nieuwe code, en een nieuwe soort gegevens een nieuwe `class`, zonder wijziging van de structuur.

**Toets aan de EHDS.** De burger kan altijd, zonder reden en omkeerbaar, bezwaar maken, via een toegankelijk en begrijpelijk mechanisme (artikel 71, lid 1 en 2). De lidstaat kan uitzonderingen maken voor publieke organisaties met een taak in de volksgezondheid (artikel 71, lid 4). Het recht op niet-weten staat in artikel 58, lid 3; de lidstaat kan er voorwaarden aan stellen (overweging 67). Voor genetische, epigenomische en genomische gegevens (artikel 51, lid 1, onder f) kan de lidstaat strengere maatregelen en extra waarborgen invoeren (artikel 51, lid 4).

**Gevolgen.**
- Een 'Nee' voor kwaliteitsregistraties is het bezwaar uit de Wkkgz (artikel 11q, lid 1, onder d), dat geldt vanaf 1 januari 2027. De zorgaanbieder controleert het voordat hij gegevens verstrekt.
- Uitzonderingen op grond van artikel 71, lid 4, gelden ongeacht de consent; de bronhouder past ze toe.
- Een 'Ja' wordt niet als uitzondering vastgelegd. Het register onderscheidt 'Ja' dus niet van 'nooit gekozen'; bij een opt-out is dat ook niet nodig.
- Ruwe genetische gegevens zijn de uitzondering: hun standaard is 'Nee'. Zonder consent weigert de bronhouder onderzoek met ruwe genetische gegevens; de burgerinterface legt de standaard vast als `deny` met `MolecularSequence`.
- Ruwe genetische gegevens staan vaak niet als FHIR-resource in het EPD, maar in een aparte opslag, zoals sequentiebestanden bij een laboratorium. De bronhouder past de keuze ook op die gegevens toe.
- `HQUALIMP-user` en `HQUALIMP-custodian` zijn machtigingscodes in GF Authentication.

## GF-CDC-ADR-6: Centraal of decentraal opslaan?

**Vraag.** Slaat één register de keuzes op, of liggen ze decentraal, bijvoorbeeld bij de bronhouders?

**Opties.**
- *Centraal,* zoals nu bij Mitz.
- *Decentraal,* bij de bronhouders, met één centrale burgerinterface die de keuzes vindt via de Nationale Verwijsindex (NVI), die bijhoudt welke bronhouders gegevens van een burger hebben ([GF Localization](./localization.html)).
- *Hybride,* tijdens een overgang: centrale en decentrale keuzes naast elkaar.

**Besluit.** Centraal: één register, met per burger ten hoogste één consent per soort ([ADR-4](#gf-cdc-adr-4-een-of-twee-soorten-consent)).

**Waarom.**
- *Keuzes gelden voor alle bronhouders.* Een uitzondering ("niet Zorgcentrum X") of een opt-out voor secundair gebruik moet gelden voor alle bronhouders, ook voor nieuwe. Centraal is dat één keuze. Decentraal moet de keuze naar elke bronhouder worden gekopieerd en daar actueel blijven, ook bij bronhouders die de burger niet kent.
- *Eén plek voor burger en bronhouder.* De burger beheert zijn keuzes op één plek; de bronhouder vraagt ze op één manier op.
- *Geen extra index.* Decentraal moet de NVI ook bijhouden waar de keuzes van een burger liggen.

**Gevolgen.**
- Elke beslissing raadpleegt het register ([ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze)). Bij een storing valt de bronhouder terug op de consent die hij het laatst kreeg ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)); alleen zonder bewaarde uitkomst hangt hij helemaal af van het register. Decentrale opslag zou de beschikbaarheid verder verbeteren; dat voordeel wordt opgegeven.
- Een hybride overgang, waarin bronhouders tijdelijk eigen toestemmingen houden, is niet gespecificeerd. Welk regime dan geldt, is een open vraag ([aanname 5](#aannames), [Open punten](#open-punten)).

## GF-CDC-ADR-7: BSN of pseudoniem?

**Vraag.** Waarmee identificeert het register de burger, en waarmee vragen bronhouders?

**Opties.**
- *Het BSN,* zoals Mitz nu.
- *Het BSN in het register, een pseudoniem in de koppelvlakken.* Het register laat de PRS omzetten tussen het pseudoniem van de bronhouder en het BSN.
- *Alleen een pseudoniem:* de OPRF-evaluatie van de PRS voor het register, zoals bij de NVI.

**Besluit.** Alleen een pseudoniem. Het register slaat het pseudoniem (ZR) op dat de PRS voor het register maakt (ontvangerscope `zeggenschapsregister`). Het is niet-omkeerbaar, en voor primair en secundair gebruik gelijk ([GF-ID-ADR-7](./identification-su-adrs.html#gf-id-adr-7-omkeerbaar-of-niet-omkeerbaar), [GF-ID-ADR-8](./identification-su-adrs.html#gf-id-adr-8-voor-wie-geldt-een-pseudoniem)). Een client stuurt bij elke transactie een nieuwe PRS-uitkomst; het register geeft het pseudoniem nooit terug. Het register bewaart geen BSN, naam, adres of e-mailadres.

**Waarom.**
- *Privacy en beveiliging.* Een landelijke database met BSN, naam, adres en keuzes is een aantrekkelijk doelwit. Een register met alleen een pseudoniem per ontvanger zegt bij een inbraak weinig.
- *Bronhouders zonder BSN.* Bij secundair gebruik mogen niet alle bronhouders het BSN verwerken; het register mag het BSN dus niet als voorwaarde stellen. Zij laten de pseudonimisatiedienst voor secundair gebruik (PRS) het pseudoniem maken ([SG-ID-4](./identification-su.html#sg-id-4-zeggenschapscheck)).
- *Hetzelfde patroon als de NVI.* Lokalisatie en zeggenschap gebruiken dezelfde PRS-stappen; implementaties hergebruiken ze.
- *Niet te koppelen.* Omdat het register zijn pseudoniem niet teruggeeft, kunnen bronhouders hun patiënten er niet mee koppelen.

**Toets aan de EHDS.** De EHDS schrijft geen identificatiekenmerk voor. Een bronhouder hoeft geen extra gegevens te verkrijgen alleen om de opt-out toe te passen (artikel 71, lid 8); met de PRS kan een bronhouder met een pseudo-BSN de keuze toch opvragen.

**Gevolgen.**
- Het register kan de burger niet zelf benaderen, bijvoorbeeld per e-mail. Communicatie loopt via de burgerinterface.
- De burgerinterface krijgt het BSN niet. De burger logt in met DigiD via de authenticatiedienst (VAD), die het BSN versleuteld voor de pseudonimisatiedienst (PRS) doorstuurt. De PRS maakt daaruit het pseudoniem voor het register ([SG-ID-1](./identification-su.html#sg-id-1-pseudo-bsn-via-vad-met-digid)).
- Het verwerken van het BSN tot een pseudoniem voor secundair gebruik vraagt een wetswijziging ([aanname 2 van GF Identificatie](./identification-su-adrs.html#aannames)).
- Burgers zonder BSN kunnen op deze manier geen keuzes vastleggen.

## GF-CDC-ADR-8: Via welke interface legt de burger keuzes vast?

**Vraag.** Via welke omgeving bekijkt en wijzigt de burger zijn keuzes? Dat alleen de burger keuzes vastlegt, is een aanname ([aanname 4](#aannames)).

**Opties.**
- *MijnMitz,* de eigen omgeving van het register.
- *Een API,* zodat de keuzes in één omgeving kunnen staan met de andere functies voor de burger: een centrale burgerinterface of een MGO- of PGO-app.

**Besluit.** Een API ([GF-CDC-1 en GF-CDC-2](./citizen-data-control.html#transactions)). De burgerinterface kan centraal worden gehost of in een MGO- of PGO-app zitten.

**Waarom.**
- *Eén omgeving voor de burger.* In één omgeving beheert de burger zijn keuzes, ziet hij waar zijn gegevens staan (NVI), bekijkt hij zijn gegevens en ziet hij wie ze heeft ingezien (artikel 9).
- *MijnMitz kan blijven.* De API sluit niet uit dat MijnMitz een van de burgerinterfaces wordt.

**Gevolgen.**
- Hoe de burgerinterface zich authenticeert bij het register, en de VAD bij de PRS, moet worden uitgewerkt.
- Vertegenwoordiging en ondersteuning ([aanname 4](#aannames)) moeten in de burgerinterface en de API worden uitgewerkt.

## GF-CDC-ADR-9: Hoe kent de bronhouder de actuele keuze?

**Vraag.** Hoe weet een bronhouder welke keuze geldt op het moment dat hij gegevens beschikbaar stelt?

**Opties.**
- *Abonnementen en notificaties,* zoals Mitz: de bronhouder meldt per patiënt aan dat hij een dossier heeft, en krijgt bericht als de keuze verandert.
- *Raadplegen bij elke beslissing.*
- *Een zeggenschapstoken.* Een bewijs met de actuele keuze van de burger, dat het register ondertekent en versleutelt voor één bronhouder, met een korte geldigheidsduur, bijvoorbeeld als ondertekende en versleutelde JWT. Het token reist mee met de uitwisseling: de partij die de uitwisseling start, zoals de raadpleger of de NVI bij een Authorization Decision, vraagt het voor die bronhouder op bij het register en stuurt het mee met het verzoek. Alleen de bronhouder kan het ontsleutelen; de raadpleger ziet de keuze dus niet (artikel 8). De bronhouder controleert de handtekening van het register en de geldigheid, en past de keuze toe zonder het register zelf te raadplegen. Is het token verlopen, dan is een nieuw token nodig.
- *Een lokale kopie,* die regelmatig wordt bijgewerkt.

**Besluit.** Raadplegen bij elke beslissing ([GF-CDC-3](./citizen-data-control.html#gf-cdc-3-search-consent)). De bronhouder bewaart de laatste uitkomst, maar gebruikt die alleen als hij het register niet kan raadplegen ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)). Er zijn geen abonnementen en geen notificaties.

**Waarom.**
- *Geen grondslag voor abonnementen.* Een abonnement legt vast dat een zorgaanbieder een dossier van een patiënt heeft. Dat is een gegeven over gezondheid (AVG, artikel 9). Mitz verwerkt het nu als verwerker van de zorgaanbieder; een landelijk register is zelf verwerkingsverantwoordelijke en kan die grondslag niet gebruiken.
- *Dataminimalisatie.* Het register hoeft niet te weten waar dossiers liggen. Lokaliseren is de taak van de NVI; een tweede index past niet bij dataminimalisatie (AVG, artikel 5, lid 1, onder c).
- *Actueel.* Een gewijzigde keuze geldt direct, ook bij de levering voor secundair gebruik ([GF-ID-ADR-10](./identification-su-adrs.html#gf-id-adr-10-waar-en-wanneer-vindt-de-zeggenschapscheck-plaats)). De bewaarde uitkomst wordt alleen bij een storing gebruikt, en bij elke raadpleging vervangen.
- *Een zeggenschapstoken lost weinig op.* Een kort geldig token verplaatst de raadpleging van het register van de bronhouder naar de raadpleger, maar haalt haar niet weg; een lang geldig token is niet actueel, want een gewijzigde keuze geldt pas als de uitgegeven tokens zijn verlopen. Omdat het register het token voor één bronhouder versleutelt, ziet het bovendien welke raadpleger bij welke bronhouder gegevens over de burger opvraagt. En het vraagt een nieuw formaat, de sleutels van alle bronhouders en een uitgifteproces.

**Gevolgen.**
- Elke beslissing vraagt een raadpleging van het register en de PRS, met extra wachttijd. Bij een storing valt de bronhouder terug op de bewaarde uitkomst ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)).
- Het register ziet welke bronhouder naar welk pseudoniem vraagt, en kan daaruit afleiden bij welke bronhouders een burger bekend is.

## GF-CDC-ADR-10: Geeft het register de keuze of een beslissing terug?

**Vraag.** Krijgt een bronhouder de consent van de burger, of alleen een beslissing voor één raadpleger of één sub-doel?

**Opties.**
- *De hele consent van de gevraagde soort,* als FHIR Consent.
- *De consent zonder de keuzes over de vragende organisatie.* Het register haalt de organisatie die vraagt uit de uitzondering.
- *Een beslissing,* zoals de gesloten autorisatievraag van Mitz: mag deze raadpleger, voor dit doel, ja of nee?

**Besluit.** De consent van de gevraagde soort, zonder de keuzes over de vragende organisatie. In de consent voor primair gebruik haalt het register de zorgaanbieder die vraagt (`sub` in het access token) uit de uitzondering. Een bronhouder ziet dus niet wat de burger heeft gekozen over hemzelf, als raadpleger bij andere bronhouders. De bronhouder bewaart de consent, om haar te gebruiken als het register niet bereikbaar is ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)), en laat de raadpleger niet merken dat de burger de toegang heeft beperkt.

**Waarom.**
- *De bronhouder heeft de keuze over zichzelf niet nodig.* Een uitzondering geldt voor een zorgaanbieder als raadpleger, bij andere bronhouders; zijn eigen dossier raakt zij niet ([GF Citizen Data Control](./citizen-data-control.html#consent-for-primary-use)). Die andere bronhouders krijgen de uitzondering wel, en passen haar toe.
- *Ook bij 'Nee'.* Na een algemene beperking haalt het register de vragende organisatie ook uit de uitzondering als de burger haar daarin noemt. Anders kan een bronhouder uit zijn afwezigheid in de lijst afleiden dat de burger hem niet heeft genoemd. Zo ziet een bronhouder in geen geval wat de burger over hemzelf heeft gekozen.
- *Een consent is te bewaren, een beslissing niet.* Een beslissing geldt voor één raadpleger, op één moment. Een consent geldt voor alle raadplegers, en kan bij een storing worden gebruikt ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)).
- *Aansluiting bij de EPS.* Consents worden als resource gedeeld, zoals *Advance Directives* ([ADR-3](#gf-cdc-adr-3-welk-datamodel)).
- *Eén vraag voor alle beslissingen.* De bronhouder beslist zelf, ook bij een levering voor meerdere sub-doelen tegelijk.
- *Een eenvoudig register.* Het register bewaart en geeft terug, en laat alleen de vragende organisatie weg; het bevat geen beslislogica.

Daartegenover staat dat de bronhouder ziet welke andere zorgaanbieders de burger heeft uitgesloten of genoemd. Zo'n lijst kan gevoelig zijn, bijvoorbeeld als er een ggz-instelling op staat. De bronhouder heeft haar nodig om de keuze toe te passen, en toont haar niet aan de raadpleger.

**Toets aan de EHDS.** *"The fact that a natural person has restricted access … shall not be visible to healthcare providers"* (artikel 8). Een zorgaanbieder ziet niet wat de burger over hemzelf heeft gekozen: als bronhouder niet, omdat het register hem uit de consent laat, en als raadpleger niet, omdat een weigering op grond van de consent eruitziet als elke andere weigering. Een bronhouder die een beperking voor een andere zorgaanbieder toepast, kent die beperking; dat is nodig om haar toe te passen.

**Gevolgen.**
- Het register laat elke `actor` met de URA uit `sub` weg uit de uitzondering, en de hele uitzondering als er geen `actor` overblijft. De consent is dan een deelverzameling, en is gemarkeerd met `SUBSETTED`.
- De consent voor secundair gebruik noemt geen zorgaanbieders; het register geeft haar zonder weglatingen terug.
- De burgerinterface krijgt de hele consent ([GF-CDC-1](./citizen-data-control.html#transactions)).
- [GF Citizen Data Control](./citizen-data-control.html#primary-use) vraagt de bronhouder de consent te bewaren, en verbiedt hem de beperking aan de raadpleger te tonen.

## GF-CDC-ADR-11: Wat als het register niet bereikbaar is?

**Vraag.** Wat doet een bronhouder als hij de keuze van de burger niet kan ophalen?

**Opties.**
- *Fail open:* de standaardkeuzes toepassen, dus delen.
- *Fail closed:* niet delen.
- *De laatst bekende keuze:* een eerder opgehaalde consent of een zeggenschapstoken ([ADR-9](#gf-cdc-adr-9-hoe-kent-de-bronhouder-de-actuele-keuze)) gebruiken.

**Besluit.** De laatst bekende keuze. De bronhouder bewaart per patiënt de laatste uitkomst van [GF-CDC-3](./citizen-data-control.html#gf-cdc-3-search-consent): de consent, of dat er geen consent was. Kan hij het register of de PRS niet (op tijd) bereiken, dan past hij die uitkomst toe. Heeft hij voor de patiënt nog geen uitkomst, dan deelt hij niet (*fail closed*). Spoed valt buiten zeggenschap ([aanname 3](#aannames)); een storing van het register raakt spoed dus niet.

**Waarom.**
- *Een beperking blijft gelden.* De bewaarde consent bevat de beperkingen die de burger heeft vastgelegd. Met *fail open* zou een storing ze opheffen, op een moment dat de burger dat niet kan zien.
- *De zorg gaat door.* Met alleen *fail closed* legt een storing alle uitwisselingen stil, en is het register een *single point of failure*, precies het bezwaar tegen Mitz.
- *Bewaren mag.* De consent bevat geen keuzes over de bronhouder zelf ([ADR-10](#gf-cdc-adr-10-geeft-het-register-de-keuze-of-een-beslissing-terug)).
- *Geen nieuw mechanisme.* De bronhouder bewaart wat hij al krijgt; een zeggenschapstoken of abonnement is daarvoor niet nodig.
- *Bij twijfel weigeren.* Zonder bekende keuze weigert de bronhouder, zoals GF Authentication en GF Localization bij twijfel weigeren.

**Gevolgen.**
- Een wijziging die de burger vlak voor of tijdens een storing vastlegt, geldt bij een bronhouder pas als die het register weer bereikt.
- Voor een patiënt van wie de bronhouder nog geen uitkomst heeft, blijft het register een *single point of failure*. Het register en de PRS hebben daarom een hoge beschikbaarheid, monitoring en een SLA nodig.
- De bronhouder bewaart de consent bij zijn dossier van de patiënt, vervangt haar bij elke nieuwe uitkomst, en beveiligt haar zoals de andere gegevens van de patiënt.
- Een levering voor secundair gebruik is zelden dringend; een bronhouder kan haar bij een storing ook uitstellen.
- GF Localization kent nog geen terugval bij een storing van de NVI; die staat op de [roadmap](./localization.html#roadmap-for-gf-localization).

# Open punten

De tabel geeft wat nog open is: aannames die nog moeten worden bevestigd, en uitwerkingen die nog ontbreken.

| Onderwerp | In dit document | Nog open |
|---|---|---|
| Toestemming na een algemene beperking | Ja ([aanname 2](#aannames)) | De juridische uitwerking. |
| Vertegenwoordiging en ondersteuning | Aparte functies ([aanname 4](#aannames)) | De uitwerking. |
| Ruwe genetische gegevens | Alleen na een 'Ja' ([aanname 6](#aannames)) | Bevestigen dat Nederland artikel 51, lid 4, zo gebruikt, en welke gegevens als ruwe genetische gegevens gelden. |
| De overgang | Geen hergebruik van bestaande toestemmingen ([aanname 5](#aannames)) | Of toestemming en beperking tijdens de overgang naast elkaar bestaan, en welke registratie dan leidend is. |
| Centrale opslag | Centraal ([ADR-6](#gf-cdc-adr-6-centraal-of-decentraal-opslaan)) | Bevestigen, gezien de beschikbaarheid ([ADR-11](#gf-cdc-adr-11-wat-als-het-register-niet-bereikbaar-is)). |
| Pseudoniem | Alleen een pseudoniem ([ADR-7](#gf-cdc-adr-7-bsn-of-pseudoniem)) | De wetswijziging voor secundair gebruik. |


# Bijlage A: Bronnen

**Prototype**
- Prototype van de burgerinterface (geen echte dienst; niet gepubliceerd). Schermafbeeldingen staan bij de voorbeelden in [GF Citizen Data Control](./citizen-data-control.html#consent-for-primary-use).

**Wetgeving**
- Verordening (EU) 2025/327 betreffende de European Health Data Space: [eur-lex.europa.eu/eli/reg/2025/327/oj](https://eur-lex.europa.eu/eli/reg/2025/327/oj)
- Uitvoeringsverordening (EU) 2026/2099, bijlage 1: [eur-lex.europa.eu/eli/reg_impl/2026/2099/oj](https://eur-lex.europa.eu/eli/reg_impl/2026/2099/oj/eng#anx_1)
- Wet aanvullende bepalingen verwerking persoonsgegevens in de zorg (Wabvpz): [wetten.overheid.nl/BWBR0023864](https://wetten.overheid.nl/BWBR0023864)
- Wet kwaliteit, klachten en geschillen zorg (Wkkgz), hoofdstuk 2, paragraaf 3 (kwaliteitsregistraties), met artikel 11q zoals het geldt vanaf 1 januari 2027 (bezwaar tegen verstrekking): [wetten.overheid.nl/BWBR0037173/2027-01-01](https://wetten.overheid.nl/BWBR0037173/2027-01-01)
- Burgerlijk Wetboek Boek 7, artikelen 7:457 (beroepsgeheim) en 7:467 (onderzoek met anoniem lichaamsmateriaal): [wetten.overheid.nl/BWBR0005290](https://wetten.overheid.nl/BWBR0005290)
- Aanpassingen van het wetsvoorstel Wet zeggenschap lichaamsmateriaal (Wzl), 28 oktober 2025: [rijksoverheid.nl](https://www.rijksoverheid.nl/actueel/nieuws/2025/10/28/aanpassingen-wzl-zorgen-voor-zorgvuldige-en-toekomstgerichte-omgang-met-lichaamsmateriaal)

**Standaarden**
- HL7 Europe Patient Summary, Consent: Advance Directives (EPS): [build.fhir.org/ig/hl7-eu/eps](https://build.fhir.org/ig/hl7-eu/eps/en/StructureDefinition-consent-eu-eps.html)
- Informatiestandaard Proactieve Zorgplanning (PZP), FHIR R4 implementatiegids 1.0.0 (IKNL): [api.iknl.nl/docs/pzp/r4](https://api.iknl.nl/docs/pzp/r4/en/)
- HL7 FHIR R4 Consent: [hl7.org/fhir/R4/citizen-data-control.html](https://hl7.org/fhir/R4/citizen-data-control.html), met het voorbeeld [consent-example-notOrg](https://hl7.org/fhir/R4/consent-example-notOrg.json.html)
- HL7 v3 ActReason: [terminology.hl7.org](https://terminology.hl7.org/CodeSystem-v3-ActReason.html)
- IHE Privacy Consent on FHIR (PCF): [profiles.ihe.net/ITI/PCF](https://profiles.ihe.net/ITI/PCF/)

**Mitz**
- De kernfuncties van Mitz, factsheet voor XIS-leveranciers (VZVZ, 2023): [pdf](https://www.mitz-toestemming.nl/sites/default/files/2023-03/20230315%20Kernfuncties%20Mitz%20voor%20XIS-leveranciers%20v1.0.pdf)
- Mitz Afsprakenstelsel, Koppelvlakken (VZVZ): [vzvz.atlassian.net](https://vzvz.atlassian.net/wiki/spaces/MA11/pages/829655816/Koppelvlakken)
- FHIR-package `vzvz.fhir.mitz` 3.8.0: [packages.simplifier.net](https://packages.simplifier.net/vzvz.fhir.mitz/3.8.0)

**Gerelateerde documenten in deze gids**
- [GF Citizen Data Control](./citizen-data-control.html)
- [GF Identificatie voor Secundair Gebruik: ontwerpbeslissingen](./identification-su-adrs.html)
- [Vervolg harmonisatie: clientregistratie en machtiging](./authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html)
- [GF Authentication](./authentication.html), [GF Localization](./localization.html), [GF Pseudonymisation](./pseudonymisation.html)
