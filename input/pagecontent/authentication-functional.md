Dit handboek helpt zorgaanbieders op weg met de generieke functie Authenticatie (Engels: GF Authentication). Het beschrijft wat Authenticatie is, welke rol het speelt in het vertrouwensmodel van het gezondheidsinformatiestelsel, hoe de rollen tussen u en uw IT-dienstverleners verdeeld zijn en welke stappen u zet zodat uw IT-dienstverleners namens u gegevens kunnen uitwisselen.
{: .ig-lead}

> **Let op:** dit handboek is een concept. Het is gebaseerd op de conceptspecificatie [GF Authentication](authentication.html) en op de notities [*Harmonisatie van authenticatie en autorisatie voor de gegevensuitwisselingen BgZ en eOverdracht*](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html) (versie 0.95, geaccordeerd door MT DICIO op 18 augustus 2026) en [*Vervolg harmonisatie: clientregistratie en machtiging*](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html) (versie 0.6.0, concept). De werkwijze wordt nog beproefd met de systemen van pilotdeelnemers. Ervaringen daaruit kunnen tot aanpassingen leiden.


### Doel van dit handboek

Dit handboek ondersteunt zorgaanbieders bij het voorbereiden en inrichten van de generieke functie Authenticatie: het aanwijzen van een vertrouwde dienstverlener en het machtigen van IT-dienstverleners. Het is bedoeld voor medewerkers die bij de implementatie betrokken zijn, zoals projectleiders, informatiemanagers, informatiebeveiligers, functioneel beheerders en ICT-specialisten.

#### Wat staat waar?

| Onderwerp | Waar vindt u het? |
|---|---|
| Alle generieke functies in het kort: hoe ze samenwerken en wat u per functie doet | [Generieke functies in het kort](functional-overview.html) |
| Wat Authenticatie is, de rol in het vertrouwensmodel, welke rol u en uw IT-dienstverleners hebben en welke stappen u zet | Dit handboek |
| Technische specificatie: actoren, transacties, controles, gegevensformaten en voorbeelden | De technische handleidingen in deze Implementation Guide (IG): [GF Authentication](authentication.html), [Obtaining a mandate](authentication-mandate.html) en [Authentication for BgZ and eOverdracht](authentication-bgz-eoverdracht.html) |
| Juridisch kader, eisen en ontwerpbeslissingen, met de onderbouwing daarvan | De notities [*Harmonisatie van authenticatie en autorisatie*](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html) en [*Vervolg harmonisatie: clientregistratie en machtiging*](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html) |
{: .grid}

Dit handboek herhaalt de technische specificatie en de ontwerpbeslissingen niet, maar verwijst ernaar waar dat helpt. Hoe u een machtiging concreet goedkeurt, hangt af van de applicatie van uw vertrouwde dienstverlener. Raadpleeg daarvoor de handleiding van die applicatie.


### Generieke functies

Authenticatie is een van de generieke functies: zorgbrede afspraken van het ministerie van VWS voor veilige en betrouwbare digitale gegevensuitwisseling. Wat de generieke functies zijn, hoe ze samenwerken en wat u per functie doet, leest u in [Generieke functies in het kort](functional-overview.html).

Dit handboek gaat over het deel **authenticatie van organisaties**: hoe zorgaanbieders en hun IT-dienstverleners elkaar over de organisatiegrens heen herkennen. Met welke nummers patiënten, zorgverleners en organisaties worden geïdentificeerd, staat in [Identification](identification.html). Hoe Authenticatie samenhangt met de andere functies, leest u in [Relatie met andere functies en voorzieningen](#relatie-met-andere-functies-en-voorzieningen).


### De generieke functie Authenticatie

#### Waarom Authenticatie?

Authenticatie is het controleren van een beweerde identiteit: is een persoon of organisatie echt wie hij zegt te zijn?

Verstrekt u gegevens van een patiënt of cliënt aan een andere zorgaanbieder, dan moet u met zekerheid weten aan wie. Op die gegevens rust het medisch beroepsgeheim, en de wet vraagt passende beveiliging. Andersom wilt u, als u gegevens opvraagt of ontvangt, zeker weten dat ze van de juiste zorgaanbieder komen.

Zorgaanbieders wisselen gegevens meestal niet zelf uit, maar via de systemen van hun IT-dienstverleners: een EPD-leverancier, een SaaS-platform of een knooppunt. Daarbij liepen zorgaanbieders en IT-dienstverleners tegen het volgende aan:

- de afspraken verschillen per uitwisseling. Zo gebruikten de BgZ en eOverdracht elk een eigen methode, waardoor vergelijkbare voorzieningen dubbel moesten worden ingericht;
- een IT-dienstverlener beheert vaak de sleutel van het UZI-servercertificaat van de zorgaanbieder, en treedt daarmee op alsof hij de zorgaanbieder zelf is. Wie namens wie handelt, is dan niet te zien;
- systemen moeten elkaar vaak vooraf, per uitwisselingspartner, met de hand registreren. Dat werkt niet in een netwerk met duizenden zorgaanbieders.

GF Authenticatie geeft daarvoor één werkwijze, die voor alle uitwisselingen gelijk is.

#### Wat levert Authenticatie?

Bij elke uitwisseling stelt GF Authenticatie vast:

1. **Met welke zorgaanbieder** wordt uitgewisseld, aan beide kanten, op basis van het URA-nummer.
1. **Welke IT-dienstverlener namens die zorgaanbieder handelt**, en of de zorgaanbieder hem daarvoor heeft gemachtigd.
1. **Voor welk doel en in welke richting** de IT-dienstverlener optreedt: voor bijvoorbeeld behandeling of spoedeisende behandeling, en als datagebruiker (die gegevens opvraagt of ontvangt) of als datahouder (die gegevens over de patiënt heeft en beschikbaar stelt). De datahouder beoordeelt het verzoek daarmee volgens de autorisatieregels voor dat doel.
1. **Dat dit achteraf te herleiden is**, doordat beide kanten de uitwisseling vastleggen.

Voor u als zorgaanbieder betekent dat:

- u machtigt elke IT-dienstverlener één keer, voor alle uitwisselingspartners en alle uitwisselingen met hetzelfde doel;
- uw IT-dienstverleners hoeven zich niet bij elke uitwisselingspartner apart te laten registreren;
- u houdt zelf de regie: u bepaalt welke IT-dienstverlener namens u optreedt, en waarvoor.

#### Hoe werkt het, in het kort?

1. U wijst een vertrouwde dienstverlener aan. Die geeft namens u machtigingen uit, ondertekend met de sleutel van uw UZI-servercertificaat. Dat kan ook uw eigen IT-afdeling zijn.
1. Uw IT-dienstverleners vragen bij de vertrouwde dienstverlener een machtiging aan. U keurt elke machtiging één keer goed: welke IT-dienstverlener, voor welk doel en aan welke kant van de uitwisseling. Zolang uw goedkeuring geldt, wordt de machtiging elke drie maanden automatisch vernieuwd.
1. Voordat uw IT-dienstverlener gegevens opvraagt of verstuurt, controleert hij de machtiging van de andere zorgaanbieder, die de IT-dienstverlener aan de andere kant bij zijn digitale adres publiceert. Zo weet hij dat het adres echt bij die zorgaanbieder hoort.
1. Hij vraagt toegang met uw machtiging en het doel. De IT-dienstverlener van de datahouder controleert zijn certificaat, uw machtiging en het doel, en geeft pas dan toegang.

Uw zorgverleners merken hier niets van. Zij loggen in bij hun eigen systeem; de rest gaat automatisch. Meer hierover leest u in [Architectuur](#architectuur).

*Voorbeeld:* Ziekenhuis Weidevelde draagt een patiënt over aan de wijkverpleging van Zorggroep Duinzicht (eOverdracht). Een wijkverpleegkundige van Duinzicht opent de overdracht in het ECD van Duinzicht, geleverd door Zorgsoftware Midden. Het ECD controleert dat het systeem van ZorgICT Noord echt namens Weidevelde optreedt. Daarna vraagt het toegang, met de machtiging van Duinzicht en het doel 'behandeling'. ZorgICT Noord controleert dat Duinzicht Zorgsoftware Midden daarvoor heeft gemachtigd, en levert de gegevens van de overdracht. Beide IT-dienstverleners leggen de uitwisseling vast.


### Authenticatie in het vertrouwensmodel van het gezondheidsinformatiestelsel

De generieke functies zijn bouwstenen van het gezondheidsinformatiestelsel (GIS): het landelijke stelsel van afspraken en voorzieningen voor gegevensuitwisseling in de zorg. Dit hoofdstuk beschrijft welke rol GF Authenticatie speelt in het vertrouwen binnen dat stelsel, en welke verantwoordelijkheden bij u blijven.

#### Federatief vertrouwensmodel

Het GIS gaat uit van een **federatief vertrouwensmodel**. Dat volgt uit de wet (WGBO, AVG en Wabvpz; zie het [juridisch kader](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#4-juridisch-kader) in de notitie):

- **Iedere zorgaanbieder authenticeert en autoriseert zijn eigen zorgverleners en systemen**, binnen zijn eigen domein. Hij is daar als zelfstandig verwerkingsverantwoordelijke zelf verantwoordelijk voor.
- **Over de organisatiegrens heen worden alleen de identiteit van de andere zorgaanbieder en het doel van de uitwisseling vastgesteld.** De identiteit is het URA-nummer, dat wettelijk is verankerd in het UZI-register. De datahouder hoeft de authenticatie van de zorgverleners van de datagebruiker niet over te doen, en mag afgaan op diens verklaring.

```mermaid
flowchart LR
    subgraph DA ["Domein van zorgaanbieder A (datagebruiker)"]
        ZV(["Zorgverlener"]) -- "logt in<br/>(eIDAS hoog)" --> SA["Systeem van<br/>IT-dienstverlener A"]
    end
    subgraph DB ["Domein van zorgaanbieder B (datahouder)"]
        SB["Systeem van<br/>IT-dienstverlener B"] --> DOS[("Dossier")]
    end
    SA -- "GF Authenticatie:<br/>zorgaanbieder A (URA),<br/>machtiging en doel" --> SB
```

Dat vertrouwen is niet vrijblijvend. Het wordt geborgd vóór, tijdens en na de uitwisseling:

| Moment | Hoe wordt het vertrouwen geborgd? | Rol van GF Authenticatie |
|---|---|---|
| Vooraf | Wettelijk verplichte normen (NEN 7510, NEN 7512 en NEN 7513), en certificaten die het UZI-register en PKIoverheid pas na controle uitgeven. Het GIS Veilig Netwerk wordt het middel om te controleren wie deelnemer van het netwerk is. | Gebruikt deze certificaten. U machtigt uw IT-dienstverleners vooraf. |
| Tijdens de uitwisseling | Technische controle van de partijen en het doel, bij elk verzoek. | **De kern van GF Authenticatie:** vaststellen met welke zorgaanbieder wordt uitgewisseld, welke IT-dienstverlener namens hem handelt, of die daartoe is gemachtigd, en met welk doel. |
| Achteraf | Logging (NEN 7513), het inzagerecht van de patiënt (Wabvpz), audits, toezicht en aansprakelijkheid. | Beide kanten leggen elke uitwisseling vast, met kenmerken waarmee de logs aan elkaar te koppelen zijn. |
{: .grid}

GF Authenticatie vervangt dus niet uw eigen beveiliging. Het maakt over de organisatiegrens heen technisch controleerbaar wat de wet en de normen van u vragen.

#### Uitgangspunten uit de architectuur van het stelsel

GF Authenticatie volgt de uitgangspunten van de Gezondheidsinformatiestelsel-Architectuur (GISA; zie [Eisen aan de technische implementatie](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html#5-eisen-aan-de-technische-implementatie) in de notitie):

- **Vertrouwen in de verbinding en vertrouwen in de uitwisseling zijn gescheiden.** De beveiligde verbinding loopt tussen de systemen van de IT-dienstverleners, met hun eigen certificaten. Het vertrouwen tussen de zorgaanbieders zit in de uitwisseling zelf: in de machtiging, ondertekend met het UZI-servercertificaat van de zorgaanbieder.
- **Toegang op basis van meegestuurde kenmerken.** Elk verzoek bevat de zorgaanbieder en het doel. De datahouder beoordeelt het verzoek op basis daarvan, volgens de vastgestelde autorisatieregels.
- **Bestaande, internationale standaarden.** GF Authenticatie gebruikt OAuth 2.0 en verwante standaarden, zodat IT-dienstverleners bestaande producten kunnen gebruiken.
- **Voorbereid op de toekomst:** op het GIS Veilig Netwerk, en op de European Business Wallet (EBW).

#### Wie authenticeert wat?

| Partij | Geïdentificeerd met | Geauthenticeerd met | Gecontroleerd door |
|---|---|---|---|
| Zorgaanbieder | URA-nummer | Een machtiging, ondertekend met de sleutel van zijn UZI-servercertificaat | De IT-dienstverlener aan de andere kant van de uitwisseling |
| IT-dienstverlener | KvK-nummer of OIN uit zijn PKIoverheid-servercertificaat, of URA-nummer uit zijn UZI-servercertificaat | Zijn eigen certificaat, bij de verbinding en bij elk verzoek om toegang | De IT-dienstverlener aan de andere kant van de uitwisseling |
| Zorgverlener of andere gebruiker | Zijn identiteit binnen de eigen organisatie, bij voorkeur het UZI-nummer | Inloggen bij het eigen systeem, op eIDAS-betrouwbaarheidsniveau hoog | De eigen zorgaanbieder |
| Systemen en verbinding | Het certificaat van de IT-dienstverlener | Een wederzijds beveiligde verbinding (mTLS) | Beide IT-dienstverleners |
{: .grid}

**Zorgaanbieder.** U wordt geïdentificeerd met uw URA-nummer. Over de organisatiegrens heen toont uw IT-dienstverlener met een machtiging aan dat hij namens u handelt. De machtiging is ondertekend met de sleutel van uw UZI-servercertificaat, waarin uw URA-nummer staat. Iedere partij kan die handtekening controleren, zonder contact op te nemen met u of met uw vertrouwde dienstverlener. Andersom controleert uw IT-dienstverlener de machtiging van de andere zorgaanbieder, voordat hij gegevens opvraagt of verstuurt.

**IT-dienstverlener.** Een IT-dienstverlener heeft een eigen identiteit: zijn PKIoverheid-servercertificaat, met zijn KvK-nummer of OIN, of een UZI-servercertificaat. Daarmee zet hij de beveiligde verbinding op en ondertekent hij elk verzoek om toegang. Het toegangsbewijs dat hij krijgt, werkt alleen met dat certificaat. Hij hoeft zich niet vooraf bij elke uitwisselingspartner te laten registreren. Vraagt zijn systeem gegevens op of verstuurt het notificaties, dan publiceert hij zijn gegevens één keer op een vast internetadres (het Client ID Metadata Document). Stelt zijn systeem gegevens beschikbaar of ontvangt het notificaties, dan publiceert hij per digitaal adres de Protected Resource Metadata (PRM), met zijn autorisatieservers en de machtigingen van de zorgaanbieders die hij daar bedient. Beheert u uw systemen zelf, dan bent u uw eigen IT-dienstverlener, en kunt u daarvoor uw eigen UZI-servercertificaat gebruiken.

**Zorgverlener en andere gebruikers.** Uw zorgverleners en andere medewerkers loggen in bij uw eigen systemen. U authenticeert hen zelf, op eIDAS-betrouwbaarheidsniveau hoog (NEN 7510, NEN 7512). Bij de BgZ en eOverdracht gaat de identiteit van de gebruiker niet mee met het verzoek. Bij sommige andere uitwisselingen, zoals zoeken in de NVI ([Lokalisatie](localization.html#authentication-and-authorization)), stuurt uw systeem wel mee namens welke zorgverlener het zoekt. Dat is een verklaring van uw organisatie, geen authenticatie: de andere partij vertrouwt op uw eigen authenticatie. U legt wel vast welke medewerker een uitwisseling startte, zodat dat achteraf te herleiden is.

**Systemen en verbinding.** De systemen van IT-dienstverleners maken alleen verbinding met certificaten van de vertrouwenslijst van het GIS: PKIoverheid-servercertificaten en UZI-servercertificaten. Persoonlijke certificaten en UZI-passen worden geweigerd. Bij elke verbinding wordt gecontroleerd of het certificaat niet is ingetrokken. Later kan het GIS Veilig Netwerk andere eisen aan de verbinding stellen.

#### Verantwoordelijkheden

- **U bent verantwoordelijk voor uw eigen domein.** U zorgt voor passende beveiliging van de gegevens die u verwerkt, en voor een betrouwbare authenticatie van uw eigen medewerkers en systemen.
- **Als datahouder beoordeelt u elk verzoek volgens de vastgestelde autorisatieregels voor dat type verzoek en doel.** GF Authenticatie levert u daarvoor de identiteit van de datagebruiker, de IT-dienstverlener die namens hem handelt, en het doel. U bent niet verantwoordelijk voor de authenticatie van de zorgverleners van de datagebruiker.
- **U blijft verantwoordelijk voor het gebruik van uw UZI-servercertificaat**, ook als een IT-dienstverlener de sleutel voor u beheert. Gaat het mis, dan laat u het certificaat intrekken.
- **U legt afspraken vast met uw IT-dienstverleners.** GF Authenticatie stelt geen eigen eisen aan hoe IT-dienstverleners hun sleutels beschermen en hun processen inrichten. Die eisen volgen uit de voorwaarden van het UZI-register en PKIoverheid, uit de wet, en uit uw afspraken met uw IT-dienstverleners (zie [Responsibility of the care provider](authentication.html#responsibility-of-the-care-provider)).

#### Vereisten en invulling

| Vereiste | Wie is verantwoordelijk? | Invulling in GF Authenticatie |
|---|---|---|
| Zorgaanbieders moeten elkaars identiteit met zekerheid kunnen vaststellen. | Beide zorgaanbieders | Het URA-nummer, aangetoond met een machtiging die is ondertekend met het UZI-servercertificaat van de zorgaanbieder. De datahouder controleert de machtiging van de datagebruiker bij elk verzoek om toegang. De datagebruiker controleert de machtiging van de datahouder in diens PRM voordat hij toegang vraagt. Dit werkt ook als IT-dienstverleners of knooppunten namens de zorgaanbieders optreden. |
| Vastgesteld wordt welke IT-dienstverlener namens een zorgaanbieder handelt. | Beide zorgaanbieders, via hun IT-dienstverleners | Het eigen certificaat van de IT-dienstverlener. De machtiging noemt de IT-dienstverlener, en het toegangsbewijs werkt alleen met zijn certificaat. |
| Gegevens komen niet bij de verkeerde partij terecht. | De datahouder | Wie gegevens opvraagt of een seintje (notificatie) verstuurt, controleert eerst de machtiging van de andere kant. De datahouder levert alleen aan de vastgestelde zorgaanbieder, via de gemachtigde IT-dienstverlener. |
| Het doel van de uitwisseling is bekend. | De datagebruiker geeft het doel; de datahouder beoordeelt het verzoek | Elk verzoek om toegang bevat één doel. De machtiging moet een code voor dat doel bevatten. De datahouder beoordeelt het verzoek volgens de autorisatieregels voor dat doel. |
| Zorgverleners en andere gebruikers worden betrouwbaar geauthenticeerd. | Iedere zorgaanbieder, voor zijn eigen gebruikers | Valt buiten GF Authenticatie. Iedere zorgaanbieder authenticeert zijn eigen gebruikers op eIDAS-betrouwbaarheidsniveau hoog (NEN 7510, NEN 7512). De datahouder vertrouwt op die authenticatie. |
| Achteraf is te herleiden wie welke gegevens heeft opgevraagd. | Beide zorgaanbieders | Beide IT-dienstverleners leggen elke uitwisseling vast, met kenmerken waarmee hun logs te koppelen zijn. De datagebruiker legt vast welke medewerker of welk systeem de uitwisseling startte (NEN 7513). |
| De uitgewisselde gegevens zijn ondertekend (NEN 7512). | De verzender | Deels. Elk verzoek om toegang is ondertekend door de IT-dienstverlener. Het ondertekenen van de gegevens zelf valt buiten GF Authenticatie. |
{: .grid}

#### Betrouwbaarheid

Hoe betrouwbaar een authenticatie is, hangt af van de koppeling tussen de identiteit en de organisatie, het uitgifteproces van het middel, het beheer ervan, de techniek, en de inrichting van het authenticatieproces (zie ook [5.2 Vertrouwen: Authenticatie](https://afsprakenstelsel.twiin.nl/normatief/ta200/5-2-vertrouwen-authenticatie) in het Landelijk Afsprakenstelsel).

Voor zorgverleners geldt eIDAS-betrouwbaarheidsniveau hoog. Voor organisaties en hun systemen is dat niveau niet concreet ingevuld: eHerkenning op het hoogste niveau vraagt altijd een persoon, en werkt daarom niet voor systemen die zelfstandig gegevens uitwisselen. GF Authenticatie gebruikt daarom de middelen die er wel zijn:

- het UZI-servercertificaat van de zorgaanbieder, dat het UZI-register pas uitgeeft na controle van de organisatie en van de aanvrager;
- het PKIoverheid- of UZI-servercertificaat van de IT-dienstverlener;
- een machtiging in een formaat dat ook in de Europese digitale identiteitswallet wordt gebruikt (SD-JWT VC), ondertekend met het UZI-servercertificaat.

Het beheer van de sleutels bepaalt dus voor een belangrijk deel de betrouwbaarheid. Wie de sleutel van uw UZI-servercertificaat heeft, kan namens u machtigingen ondertekenen. Wie de sleutel van het certificaat van een IT-dienstverlener heeft, kan als die IT-dienstverlener optreden. Daarom zijn uw keuze voor een vertrouwde dienstverlener en uw afspraken met uw IT-dienstverleners belangrijk (zie [stap 2](#stap-2-wijs-uw-vertrouwde-dienstverlener-aan)).

#### Ontwikkelingen

- **Wet DIAZ en het Dezi-stelsel.** Na de inwerkingtreding van de Wet identificatie en authenticatie in de zorg (Wet DIAZ) gebruikt u het Dezi-stelsel voor de authenticatie van uw zorgverleners. Dat verandert hoe uw zorgverleners inloggen, maar niet de verdeling van verantwoordelijkheden. GF Authenticatie blijft daarom gelijk.
- **NEN 7518.** Er is een norm in ontwikkeling over identificatie en authenticatie in de zorg.
- **European Business Wallet (EBW).** De machtiging kan meegroeien naar de EBW. Het formaat kan gelijk blijven; de ondertekenaar wordt dan de wallet van de zorgaanbieder.
- **GIS Veilig Netwerk.** Het GIS Veilig Netwerk wordt het middel om te controleren wie deelnemer van het netwerk is, en kan later andere eisen stellen aan de certificaten voor de verbinding.
- **Andere uitwisselingen en doelen.** Bijvoorbeeld het opvragen van gegevens zonder voorafgaande verwijzing. Welke aanvullende eisen daarvoor gelden, wordt per toepassing uitgewerkt.


### Relatie met andere functies en voorzieningen

#### Andere generieke functies

Hoe de generieke functies samenwerken, staat in [Generieke functies in het kort](functional-overview.html#hoe-werken-ze-samen). Voor Authenticatie is vooral van belang:

- **Authenticatie en Autorisatie.** De machtiging authenticeert namens welke zorgaanbieder, voor welk doel en in welke richting (als datagebruiker of als datahouder) een IT-dienstverlener optreedt. De antwoordende partij (de server) autoriseert daarmee of de vragende zorgaanbieder, als verwerkingsverantwoordelijke, deze IT-dienstverlener (de client) heeft gemachtigd. In [Generieke functies in het kort](functional-overview.html) valt het machtigen daarom onder Autorisatie. Welke gegevens de datahouder levert, beoordeelt hij volgens de vastgestelde autorisatieregels voor dat type verzoek en doel; die regels worden nog uitgewerkt. Daarbij weegt hij de keuzes van de patiënt mee (Zeggenschap). Een machtiging geeft dus zelf geen toegang tot gegevens.
- Uw IT-dienstverleners gebruiken dezelfde machtiging om uw adresgegevens in het LRZa bij te werken (zie [Machtigen van IT-dienstverleners](csd-handbook.html#machtigen-van-it-dienstverleners) in het Handboek Adressering), en om patiënten bij de NVI aan te melden en daarin te zoeken ([Localization](localization.html#authentication-and-authorization)). In het LRZa kunt u ook uw vertrouwde dienstverlener vindbaar maken.
- Beide kanten leggen elke uitwisseling vast, met kenmerken waarmee de logs aan elkaar te koppelen zijn (zie [Logging en herleidbaarheid](#logging-en-herleidbaarheid)).

#### Gegevensuitwisselingen en het Landelijk Afsprakenstelsel

GF Authenticatie is eerst uitgewerkt voor de **BgZ** en **eOverdracht**, twee uitwisselingen die onder de Wegiz verplicht zijn. Bij beide stuurt de datahouder eerst een seintje (notificatie) aan de datagebruiker, die daarna de gegevens ophaalt. In beide stappen controleren de IT-dienstverleners elkaar met GF Authenticatie. De datahouder levert alleen de gegevens die bij de verwijzing of overdracht horen. Zie [Authentication for BgZ and eOverdracht](authentication-bgz-eoverdracht.html).

Ook de landelijke voorzieningen van de generieke functies gebruiken GF Authenticatie, met dezelfde machtiging: het LRZa (Adressering), de NVI (Lokalisatie), en de PRS (Pseudonym Registration Service; zie [Pseudonymisation](pseudonymisation.html#authentication-and-authorization)). Andere uitwisselingen en doelen kunnen later worden toegevoegd, zonder dat u uw machtigingen opnieuw hoeft in te richten, zolang het doel gelijk blijft.

Het Landelijk Afsprakenstelsel kan GF Authenticatie opnemen in zijn technische afspraken (zie [Afsprakenstelsels en informatiestandaarden](functional-overview.html#afsprakenstelsels-en-informatiestandaarden)). Het stelt nu dat de identiteit van zorgaanbieders nog niet (altijd) op een hoog niveau kan worden geauthenticeerd; alleen het aangesloten systeem van de IT-dienstverlener wordt met een PKIoverheid-servercertificaat geauthenticeerd ([5.2 Vertrouwen: Authenticatie](https://afsprakenstelsel.twiin.nl/normatief/ta200/5-2-vertrouwen-authenticatie)). GF Authenticatie vult dat in met de machtiging, die iedere partij in de keten kan controleren. Vraag uw IT-dienstverleners of hun systemen GF Authenticatie ondersteunen.

#### Wat GF Authenticatie niet is

- **Geen inlogmiddel.** Uw zorgverleners loggen in met de middelen van uw eigen organisatie, zoals een UZI-pas of straks een Dezi-middel. Patiënten loggen in met hun eigen middelen, zoals DigiD. GF Authenticatie gaat over organisaties en hun systemen.
- **Geen besluit over welke gegevens worden geleverd.** Dat beoordeelt de datahouder per verzoek, volgens de vastgestelde autorisatieregels voor dat type verzoek en doel.
- **Geen centraal register van machtigingen.** Een machtiging staat bij de gemachtigde IT-dienstverlener. Het LRZa vertelt alleen waar een IT-dienstverlener een machtiging kan aanvragen, en geeft geen rechten.
- **Geen controle van deelname aan het netwerk.** GF Authenticatie controleert niet bij elke uitwisseling of de andere partij deelnemer van het netwerk is. Het GIS Veilig Netwerk wordt daarvoor het middel.


### Identiteiten, certificaten en machtigingen

GF Authenticatie werkt met de volgende begrippen:

| Begrip | Wat is het? | Wie beheert het? |
|---|---|---|
| URA-nummer | Het identificerende nummer van uw organisatie als zorgaanbieder. | Het CIBG. Uw URA-nummer staat in het Dezi-register. |
| UZI-servercertificaat | Een certificaat met een geheime sleutel, waarin uw URA-nummer staat. Met deze sleutel worden namens u machtigingen ondertekend. | U bent abonnee bij het UZI-register (CIBG). De sleutel wordt beheerd door uw vertrouwde dienstverlener of uw eigen IT-afdeling. |
| Certificaat van de IT-dienstverlener | Een PKIoverheid-servercertificaat met het KvK-nummer of OIN van de IT-dienstverlener, of een UZI-servercertificaat. Het is de eigen identiteit van de IT-dienstverlener. | De IT-dienstverlener. |
| Vertrouwde dienstverlener | De partij die namens u machtigingen uitgeeft, met de sleutel van uw UZI-servercertificaat. Dat kan ook uw eigen IT-afdeling zijn. | U wijst hem aan. |
| Machtiging | Een ondertekende verklaring dat een IT-dienstverlener namens u mag optreden, voor een of meer machtigingscodes. Ten hoogste drie maanden geldig. | U keurt goed; de vertrouwde dienstverlener geeft uit; de gemachtigde IT-dienstverlener bewaart en gebruikt haar. |
| Machtigingscode | Wat de IT-dienstverlener namens u mag: een doel en een rol, bijvoorbeeld `TREAT-user`. | Vastgelegd in deze IG; zie [Machtigingscodes](#machtigingscodes). |
| Doel | Het doel van een verzoek, zoals behandeling (`TREAT`). Een verzoek heeft precies één doel. | Uw systeem geeft het doel bij elk verzoek mee. |
{: .grid}

#### Wat staat er in een machtiging?

*Voorbeeld:* de machtiging van Zorggroep Duinzicht voor Zorgsoftware Midden, de leverancier van het ECD:

| Gegeven | Waarde |
|---|---|
| Zorgaanbieder | Zorggroep Duinzicht (URA-nummer 11044044) |
| Gemachtigde IT-dienstverlener | Zorgsoftware Midden B.V. (KvK-nummer 08013836) |
| Machtigingscodes | `TREAT-user` en `TREAT-custodian`: gegevens opvragen én beschikbaar stellen voor de behandeling van patiënten |
| Geldig | 90 dagen; automatisch vernieuwd zolang de goedkeuring van Duinzicht geldt |
| Ondertekend | Door de vertrouwde dienstverlener Zorgdata Zuid, met de sleutel van het UZI-servercertificaat van Zorggroep Duinzicht |
{: .grid}

De technische uitwerking staat in [Mandate](authentication.html#mandate).

Een machtiging bevat **geen** patiëntgegevens en geen gegevens van medewerkers, alleen gegevens van organisaties. Zij noemt ook geen zorgtoepassing (zoals BgZ of eOverdracht), maar een doel. Zo hoeft u uw machtigingen niet aan te passen als er een nieuwe uitwisseling met hetzelfde doel bijkomt. Welke gegevens worden uitgewisseld, beoordeelt de datahouder per verzoek volgens de autorisatieregels.

#### Machtigingscodes

Een machtigingscode bestaat uit een doel en een rol:

- het **doel** is de reden van de uitwisseling, zoals behandeling of onderzoek;
- de **rol** zegt aan welke kant van de uitwisseling de IT-dienstverlener namens u staat: `user` als datagebruiker, die gegevens opvraagt of ontvangt, en `custodian` als datahouder. De rol zegt niet of de IT-dienstverlener gegevens leest of schrijft. Wie als datahouder een seintje (notificatie) verstuurt, heeft bijvoorbeeld de rol `custodian`.

| Doel | Code | Met `<code>-user` mag de IT-dienstverlener namens u… | Met `<code>-custodian` mag de IT-dienstverlener namens u… |
|---|---|---|---|
| Behandeling | `TREAT` | gegevens opvragen voor de behandeling van patiënten, zoals de BgZ, eOverdracht, Medicatieoverdracht, geboortezorg en de European Patient Summary, en daarvoor zoeken in de NVI. | gegevens beschikbaar stellen voor de behandeling van patiënten, daarvoor de keuzes van de patiënt raadplegen (Zeggenschap), en patiënten aanmelden bij de NVI. |
| Spoedeisende behandeling | `ETREAT` | gegevens opvragen voor de spoedeisende behandeling van patiënten, zoals in de acute zorg, en daarvoor zoeken in de NVI. | gegevens beschikbaar stellen voor de spoedeisende behandeling van patiënten. |
| Op verzoek van de patiënt | `PATRQT` | gegevens opvragen op verzoek van de patiënt, en daarvoor zoeken in de NVI. | gegevens beschikbaar stellen op verzoek van de patiënt, bijvoorbeeld aan diens persoonlijke gezondheidsomgeving (PGO), en daarvoor patiënten aanmelden bij de NVI. |
| Onderzoek | `HRESCH` | gegevens opvragen voor (medisch-wetenschappelijk) onderzoek, en daarvoor zoeken in de NVI. | gegevens leveren voor onderzoek, datasetbeschrijvingen bijwerken in de catalogus van de Health Data Access Body (EHDS), de keuzes van de patiënt over secundair gebruik raadplegen, en patiënten aanmelden bij de NVI. |
| Kwaliteitsverbetering | `HQUALIMP` | gegevens opvragen om de kwaliteit van zorg te meten en te verbeteren, bijvoorbeeld voor een kwaliteitsregistratie, en daarvoor zoeken in de NVI. | gegevens leveren om de kwaliteit van zorg te meten en te verbeteren, bijvoorbeeld aan een kwaliteitsregistratie, de keuzes van de patiënt over secundair gebruik raadplegen, en patiënten aanmelden bij de NVI. |
| Beheer | `HSYSADMIN` | een kopie van het LRZa maken, en de eigen digitale adressen van de IT-dienstverlener in het LRZa beheren. | uw adresgegevens in het LRZa beheren. |
{: .grid}

De volledige en actuele lijst staat in [Mandate codes](authentication.html#mandate-codes). Let op:

- **Een code geldt alleen voor dat ene doel.** `TREAT` dekt geen spoedeisende behandeling (`ETREAT`). Wilt u een IT-dienstverlener voor behandeling én spoed machtigen, geef dan beide codes.
- **Welke doelen een uitwisseling accepteert, bepaalt de zorgtoepassing.** De BgZ en eOverdracht accepteren alleen behandeling (`TREAT`).
- **Geef een IT-dienstverlener alleen de codes die hij nodig heeft.** Een fout of inbraak bij die IT-dienstverlener raakt dan alleen die rol.

Veelvoorkomende combinaties:

| Systeem | Machtigingscodes |
|---|---|
| EPD, ECD of HIS dat gegevens opvraagt én beschikbaar stelt | `TREAT-user` en `TREAT-custodian` |
| Viewer of portaal dat alleen gegevens opvraagt | `TREAT-user` |
| Archief of PACS dat alleen gegevens beschikbaar stelt | `TREAT-custodian` |
| Systeem voor de acute zorg | `ETREAT-user`, eventueel met `TREAT-user` |
| Systeem dat gegevens aanlevert aan een kwaliteitsregistratie | `HQUALIMP-custodian` |
| Adresboekapplicatie of EPD dat uw adresgegevens in het LRZa beheert | `HSYSADMIN-custodian` |
| Systeem dat een kopie van het LRZa maakt of zijn eigen digitale adressen registreert | `HSYSADMIN-user` |
{: .grid}


### Architectuur

#### Rollen

IT-dienstverleners implementeren de technische rollen van Authenticatie; zie [Actors](authentication.html#actors) in de technische handleiding. U hoeft de techniek niet te kennen, maar u moet wel weten welke dienstverlener welke rol voor u vervult.

| Rol | Wat doet deze rol? | Technische rol | Voorbeelden |
|---|---|---|---|
| Zorgaanbieder | Wijst een vertrouwde dienstverlener aan. Keurt machtigingen van IT-dienstverleners goed, of trekt de goedkeuring in. Authenticeert zijn eigen medewerkers. Blijft verantwoordelijk voor het gebruik van zijn UZI-servercertificaat. | | |
| Vertrouwde dienstverlener | Geeft namens u machtigingen uit, na uw goedkeuring, ondertekend met de sleutel van uw UZI-servercertificaat. Vernieuwt ze automatisch zolang uw goedkeuring geldt. | Mandate Issuer | Uw hostingpartij of EPD-leverancier, een stelselpartij, of uw eigen IT-afdeling |
| IT-dienstverlener van de datagebruiker | Vraagt namens u gegevens op. Controleert eerst de machtiging van de datahouder in diens Protected Resource Metadata (PRM), en toont bij elk verzoek uw machtiging en het doel. | Authorization Client | Uw EPD, ECD, HIS, viewer of knooppunt |
| IT-dienstverlener van de datahouder | Stelt namens u gegevens beschikbaar. Publiceert uw machtiging in de PRM van zijn digitale adres, controleert de datagebruiker, en geeft een toegangsbewijs (access token). | Authorization Server en Resource Server | Uw EPD, ECD, HIS, archief of knooppunt |
| UZI-register (CIBG) | Geeft UZI-servercertificaten uit aan zorgaanbieders, en publiceert welke certificaten zijn ingetrokken. | | |
| LRZa | Maakt uw vertrouwde dienstverlener vindbaar voor uw IT-dienstverleners. | Care Service Directory | |
{: .grid}

Eén IT-dienstverlener kan meerdere rollen vervullen. Uw EPD-leverancier staat bijvoorbeeld meestal aan beide kanten: hij vraagt namens u gegevens op en stelt uw gegevens beschikbaar. Hij krijgt dan beide codes in één machtiging. Ook uw vertrouwde dienstverlener kan tegelijk uw EPD-leverancier zijn.

```mermaid
flowchart LR
    ZA(["Zorgaanbieder"]) -- "wijst aan en<br/>keurt machtigingen goed" --> VD["Vertrouwde dienstverlener<br/>(Mandate Issuer)"]
    VD -- "ondertekende<br/>machtiging" --> DV1["IT-dienstverlener<br/>van de datagebruiker"]
    VD -- "ondertekende<br/>machtiging" --> DV2["IT-dienstverlener<br/>van de datahouder"]
```

#### Machtigen van IT-dienstverleners

**Goedkeuren.** Een IT-dienstverlener vraagt een machtiging aan bij uw vertrouwde dienstverlener. Een bevoegde medewerker van uw organisatie keurt die één keer goed: de IT-dienstverlener, de machtigingscodes, en de periode waarin de goedkeuring geldt. Hoe dat gaat, bijvoorbeeld in een webapplicatie, bepaalt de vertrouwde dienstverlener. Is uw IT-dienstverlener zelf uw vertrouwde dienstverlener, dan geeft hij de machtiging aan zichzelf uit, maar ook dan pas na uw goedkeuring.

**Vernieuwen.** Een machtiging is ten hoogste drie maanden geldig, en nooit langer dan het UZI-servercertificaat waarmee zij is ondertekend. Zolang uw goedkeuring geldt, geeft de vertrouwde dienstverlener tijdig een nieuwe machtiging uit, zonder dat u opnieuw hoeft goed te keuren.

**Intrekken.** Trekt u uw goedkeuring in, dan wordt de machtiging niet meer vernieuwd. Zij verloopt dan aan het einde van haar looptijd, dus binnen drie maanden. Eerder intrekken kan niet. Wilt u direct ingrijpen, bijvoorbeeld bij misbruik, dan kan dat alleen door uw UZI-servercertificaat te laten intrekken. Dat maakt alle machtigingen ongeldig die ermee zijn ondertekend, uiterlijk ongeveer 48 uur na uw verzoek. Zie [Validity and renewal](authentication.html#validity-and-renewal).

**Vindbaar maken.** Uw IT-dienstverleners moeten weten bij wie ze een machtiging kunnen aanvragen. Vertel het hun, en publiceer uw vertrouwde dienstverlener bij voorkeur in het LRZa. De vertrouwde dienstverlener registreert daarvoor het digitale adres waarop hij machtigingen uitgeeft, en u koppelt dat adres aan uw organisatie, net als bij Adressering (zie [stap 3](csd-handbook.html#stap-3-koppel-digitale-adressen-aan-uw-organisatie-en-zorgdiensten) van het Handboek Adressering). De publicatie geeft geen rechten. De technische uitwerking staat in [Publication in the LRZa](authentication-mandate.html#publication-in-the-lrza).

> **Let op:** uw vertrouwde dienstverlener kan technisch ook zichzelf en andere IT-dienstverleners machtigen. Het vertrouwen dat u in hem stelt, is daarmee even groot als nu, nu een IT-dienstverlener vaak de sleutel van uw UZI-servercertificaat beheert. Wilt u dat uitsluiten, vul de rol dan zelf in, bijvoorbeeld met uw eigen IT-afdeling. Bedenk ook dat iedere partij die de sleutel van een van uw UZI-servercertificaten beheert, technisch een geldige machtiging kan maken. Het aanwijzen van een vertrouwde dienstverlener maakt hem vindbaar, maar beperkt niet wie kan ondertekenen.

#### Een uitwisseling, stap voor stap

Het voorbeeld uit [Hoe werkt het, in het kort?](#hoe-werkt-het-in-het-kort), vereenvoudigd. Ziekenhuis Weidevelde heeft Zorggroep Duinzicht met een seintje laten weten dat er een overdracht klaarstaat.

```mermaid
sequenceDiagram
    autonumber
    actor ZV as Wijkverpleegkundige (Duinzicht)
    participant A as ECD van Duinzicht<br/>(Zorgsoftware Midden)
    participant B as Systeem van Weidevelde<br/>(ZorgICT Noord)

    ZV->>A: Logt in en opent de overdracht
    A->>B: Haalt de PRM op met de machtiging van Weidevelde
    B-->>A: Machtiging van Weidevelde voor ZorgICT Noord
    A->>A: Ondertekend met het UZI-servercertificaat van Weidevelde?<br/>Afgegeven aan ZorgICT Noord? Nog geldig?
    A->>B: Verzoek om toegang namens Duinzicht, doel behandeling,<br/>met de machtiging van Duinzicht
    B->>B: Certificaat van Zorgsoftware Midden geldig?<br/>Machtiging ondertekend met het UZI-servercertificaat van Duinzicht,<br/>afgegeven aan Zorgsoftware Midden, voor behandeling?
    B-->>A: Toegangsbewijs, kort geldig
    A->>B: Haalt de gegevens van de overdracht op
    B->>B: Hoort het verzoek bij de overdracht aan Duinzicht?
    B-->>A: Gegevens van de overdracht
    A-->>ZV: Toont de gegevens
```

Bij het seintje vooraf controleren de IT-dienstverleners elkaar op dezelfde manier, in omgekeerde richting: ZorgICT Noord controleert eerst de machtiging van Duinzicht voor Zorgsoftware Midden, voordat het seintje wordt verstuurd. De technische uitwerking van dit voorbeeld staat in [Example: notification and retrieval](authentication-bgz-eoverdracht.html#example-notification-and-retrieval).

#### Logging en herleidbaarheid

Beide IT-dienstverleners leggen elke uitwisseling vast: namens welke zorgaanbieder, welke IT-dienstverlener met welk certificaat, en met welke machtiging. Kenmerken in beide logs maken het mogelijk ze aan elkaar te koppelen. Uw eigen systeem legt vast welke medewerker of welk systeem de uitwisseling startte. Zo kunt u samen achteraf herleiden wie welke gegevens heeft opgevraagd, bijvoorbeeld als een patiënt daarom vraagt.

Uw vertrouwde dienstverlener legt vast welke medewerker van uw organisatie een machtiging goedkeurde. Hij verwerkt die gegevens namens u.

#### Status

GF Authenticatie is een conceptspecificatie. Twee punten worden nog uitgewerkt (zie [Open issues](authentication.html#open-issues)):

- een testsuite, waarmee IT-dienstverleners kunnen aantonen dat hun systemen de controles goed uitvoeren;
- een test met de producten van pilotdeelnemers. Enkele gebruikte standaarden zijn nog in ontwikkeling.

Of uw IT-dienstverleners GF Authenticatie al ondersteunen, verschilt per IT-dienstverlener.


### Stappenplan

De stappen hieronder richten zich op wat u als zorgaanbieder doet. De technische uitvoering ligt bij uw IT-dienstverleners.

#### Voorbereiding

- **Wijs verantwoordelijken aan.** Wie mag namens uw organisatie machtigingen goedkeuren? Wie beheert de afspraken over uw certificaten? En wie is het aanspreekpunt bij een incident, bijvoorbeeld een gelekte sleutel?
- **Inventariseer uw UZI-servercertificaten.** Welke UZI-servercertificaten heeft u, wie beheert de sleutels, en wanneer verlopen ze? Iedere partij die zo'n sleutel beheert, kan namens u machtigingen ondertekenen.
- **Inventariseer uw systemen en IT-dienstverleners.** Welke systemen wisselen namens u gegevens uit, aan welke kant (opvragen of beschikbaar stellen), en voor welk doel? Ondersteunen ze GF Authenticatie?
- **Controleer uw gegevens.** Kloppen uw naam en URA-nummer in het Dezi-register?

Voorbeeld van een inventarisatie:

| Systeem | IT-dienstverlener | Rol | Machtigingscodes |
|---|---|---|---|
| ECD | Zorgsoftware Midden | Vraagt gegevens op en stelt gegevens beschikbaar (BgZ, eOverdracht); werkt de adresgegevens bij in het LRZa | `TREAT-user`, `TREAT-custodian`, `HSYSADMIN-custodian` |
| Hosting en sleutelbeheer | Zorgdata Zuid | Vertrouwde dienstverlener; beheert de sleutel van het UZI-servercertificaat | Geen; geeft machtigingen uit |
| Beeldviewer | Leverancier C | Vraagt alleen beelden op | `TREAT-user` |
{: .grid}

#### Stap 1: Zorg voor een UZI-servercertificaat

- Heeft u nog geen UZI-servercertificaat, vraag het dan aan bij het [UZI-register](https://www.uziregister.nl/servercertificaat/vraag-een-uzi-servercertificaat-aan). Het UZI-register controleert daarbij uw organisatie en de aanvrager.
- De sleutel wordt aangemaakt door de partij die hem gaat beheren: uw vertrouwde dienstverlener of uw eigen IT-afdeling. Hij hoort die omgeving niet te verlaten.
- U kunt uw IT-dienstverlener bij het UZI-register machtigen om het certificaat namens u aan te vragen. Dat is een machtiging van het UZI-register, niet de machtiging uit dit handboek. U blijft abonnee, en verantwoordelijk voor het gebruik van het certificaat.
- Houd bij wanneer het certificaat verloopt, en vernieuw het tijdig. Een machtiging is nooit langer geldig dan het certificaat waarmee zij is ondertekend.

#### Stap 2: Wijs uw vertrouwde dienstverlener aan

- Kies wie namens u machtigingen uitgeeft. Dat kan uw eigen IT-afdeling zijn, de partij die nu al de sleutel van uw UZI-servercertificaat beheert, zoals uw hostingpartij of EPD-leverancier, of een stelselpartij.
- Vult u de rol zelf in, dan kan geen IT-dienstverlener zichzelf namens u machtigen. U heeft dan wel zelf een voorziening nodig die machtigingen uitgeeft.
- U kunt meer dan één vertrouwde dienstverlener aanwijzen, bijvoorbeeld één per UZI-servercertificaat.
- Leg de afspraken met uw vertrouwde dienstverlener schriftelijk vast, onder meer over:
  - wie bij u machtigingen mag goedkeuren, en hoe de vertrouwde dienstverlener controleert dat een goedkeuring van u komt;
  - dat hij alleen machtigingen uitgeeft na uw goedkeuring, en vastlegt wie wat goedkeurde;
  - hoe de sleutel van uw UZI-servercertificaat wordt beschermd, en wie er toegang toe heeft;
  - wat er gebeurt als de samenwerking eindigt;
  - de verwerking van gegevens van uw medewerkers, in een verwerkersovereenkomst.
- Laat uw IT-dienstverleners weten wie uw vertrouwde dienstverlener is, en publiceer hem bij voorkeur in het LRZa (zie [Machtigen van IT-dienstverleners](#machtigen-van-it-dienstverleners)).

*Voorbeeld:* Zorggroep Duinzicht wijst haar hostingpartij Zorgdata Zuid aan als vertrouwde dienstverlener. Zorgdata Zuid beheert al de sleutel van het UZI-servercertificaat van Duinzicht.

#### Stap 3: Keur de machtigingen van uw IT-dienstverleners goed

- Bepaal per IT-dienstverlener welke machtigingscodes hij nodig heeft (zie [Machtigingscodes](#machtigingscodes)). Geef niet meer dan nodig.
- Vergeet de kant van de datahouder niet. Heeft de IT-dienstverlener die uw gegevens beschikbaar stelt geen `custodian`-code, dan kunnen andere zorgaanbieders uw gegevens niet opvragen.
- Uw IT-dienstverlener vraagt de machtiging aan; u keurt haar goed bij uw vertrouwde dienstverlener.
- Controleer goed wat u goedkeurt: is het de juiste IT-dienstverlener (naam en KvK-nummer), en zijn het de juiste codes? Keur geen verzoek goed dat u niet verwacht.

*Voorbeeld:* Zorggroep Duinzicht keurt een machtiging goed voor Zorgsoftware Midden (ECD) met `TREAT-user`, `TREAT-custodian` en `HSYSADMIN-custodian`, en voor leverancier C (beeldviewer) met alleen `TREAT-user`.

#### Stap 4: Zorg dat uw eigen domein op orde is

- Uw medewerkers loggen in bij uw systemen op eIDAS-betrouwbaarheidsniveau hoog (NEN 7510, NEN 7512).
- U bepaalt welke medewerkers gegevens bij andere zorgaanbieders mogen opvragen, en voor welk doel.
- Uw systemen leggen vast welke medewerker of welk systeem een uitwisseling startte (NEN 7513).
- Uw afspraken met IT-dienstverleners regelen hoe zij hun sleutels beschermen en hun systemen inrichten.

#### Stap 5: Test, controleer en onderhoud

- Test met een ketenpartner of een uitwisseling werkt, bijvoorbeeld een overdracht of een BgZ.
- Controleer regelmatig welke IT-dienstverleners een machtiging van u hebben, en of die nog nodig is.

| Gebeurtenis | Wat doet u? |
|---|---|
| Nieuwe IT-dienstverlener | Keur een machtiging goed met de codes die hij nodig heeft. |
| IT-dienstverlener heeft andere codes nodig | Keur een machtiging met de nieuwe codes goed, en trek de oude goedkeuring in. |
| Samenwerking met een IT-dienstverlener stopt | Trek uw goedkeuring in bij uw vertrouwde dienstverlener. De machtiging verloopt dan binnen drie maanden. Houd daar rekening mee bij het plannen van de overstap. |
| Wisseling van vertrouwde dienstverlener | Wijs een nieuwe vertrouwde dienstverlener aan, die de sleutel van een (nieuw) UZI-servercertificaat van u beheert, en werk de publicatie in het LRZa bij. Bestaande machtigingen blijven geldig tot ze verlopen. Beheert de oude vertrouwde dienstverlener nog een sleutel, laat dat certificaat dan intrekken. |
| UZI-servercertificaat verloopt | Vernieuw het tijdig. Machtigingen die ermee zijn ondertekend, verlopen uiterlijk tegelijk met het certificaat. |
| Vermoeden van misbruik, zoals een gelekte sleutel of een machtiging die u niet heeft goedgekeurd | Laat het UZI-servercertificaat direct intrekken bij het UZI-register. Alle machtigingen die ermee zijn ondertekend, worden dan uiterlijk ongeveer 48 uur later ongeldig. Vraag daarna een nieuw certificaat aan, keur de machtigingen opnieuw goed, en informeer uw IT-dienstverleners. |
| Medewerker die machtigingen goedkeurt, vertrekt | Regel bij uw vertrouwde dienstverlener wie dit overneemt. |
| Fusie of overname | Controleer uw URA-nummer, uw UZI-servercertificaten, uw vertrouwde dienstverlener en uw machtigingen. Een machtiging geldt voor één URA-nummer. |
{: .grid}

#### Checklist

- ☐ Bevoegde medewerker(s) voor het goedkeuren van machtigingen, en een aanspreekpunt bij incidenten, zijn aangewezen.
- ☐ Uw UZI-servercertificaten, wie de sleutels beheert en wanneer ze verlopen, zijn geïnventariseerd.
- ☐ Een vertrouwde dienstverlener is aangewezen, en de afspraken met hem zijn schriftelijk vastgelegd.
- ☐ Uw IT-dienstverleners weten wie uw vertrouwde dienstverlener is; bij voorkeur staat hij in het LRZa.
- ☐ Elke IT-dienstverlener heeft een machtiging met alleen de codes die hij nodig heeft, als datagebruiker én als datahouder.
- ☐ Uw medewerkers loggen in op eIDAS-betrouwbaarheidsniveau hoog, en uw systemen leggen vast wie een uitwisseling startte.
- ☐ Een uitwisseling is met een ketenpartner getest.
- ☐ Er is een werkwijze voor het intrekken van goedkeuringen en, bij misbruik, van uw UZI-servercertificaat.


### Begrippen

| Begrip | Betekenis |
|---|---|
| Access token (toegangsbewijs) | Een kort geldig bewijs dat de IT-dienstverlener van de datahouder afgeeft na de controles, en waarmee de datagebruiker gegevens kan ophalen. Het werkt alleen met het certificaat van de IT-dienstverlener van de datagebruiker. |
| Authorization Client | De technische rol van de IT-dienstverlener van de datagebruiker. |
| Authorization Server | De technische rol van de IT-dienstverlener van de datahouder die toegangsbewijzen afgeeft. |
| Client ID Metadata Document | Het document waarin een IT-dienstverlener zijn gegevens als OAuth-client op een vast internetadres publiceert, zodat hij zich niet bij elke uitwisselingspartner apart hoeft te registreren. |
| Datagebruiker | Een zorgaanbieder die gegevens over een patiënt of cliënt opvraagt of ontvangt, met de IT-dienstverlener die dat namens hem doet. Rol `user` in de machtigingscode. |
| Datahouder | Een zorgaanbieder die gegevens over een patiënt of cliënt in zijn dossier heeft, met de IT-dienstverlener die ze namens hem beschikbaar stelt. Rol `custodian` in de machtigingscode. |
| Dezi-register | Register van het CIBG waarin onder meer het URA-nummer van zorgaanbieders staat. |
| Doel | De reden van een uitwisseling, zoals behandeling (`TREAT`) of onderzoek (`HRESCH`). In het Engels: *purpose of use*. |
| eIDAS-betrouwbaarheidsniveau hoog | Het hoogste betrouwbaarheidsniveau voor elektronische identificatie volgens de Europese eIDAS-verordening. Vereist voor de authenticatie van zorgverleners. |
| Federatief vertrouwensmodel | Model waarin iedere zorgaanbieder zelf zijn eigen gebruikers en systemen authenticeert en autoriseert, en zorgaanbieders over de organisatiegrens heen alleen elkaars identiteit en het doel vaststellen. |
| Generieke functie | Zorgbrede afspraak over wat er nodig is en hoe het moet werken voor veilige, betrouwbare en gestandaardiseerde gegevensuitwisseling, vastgelegd in een functionele beschrijving en technische specificaties, zoals Authenticatie of Adressering. |
| GIS | Gezondheidsinformatiestelsel: het landelijke stelsel van afspraken en voorzieningen voor gegevensuitwisseling in de zorg. |
| GIS Veilig Netwerk | Het beveiligde netwerk van het GIS, dat het middel wordt om te controleren wie deelnemer van het netwerk is. |
| GISA | Gezondheidsinformatiestelsel-Architectuur: de architectuur met de principes en keuzes voor het GIS. |
| IT-dienstverlener | Een organisatie die technische systemen levert en beheert voor zorgaanbieders, zoals een EPD-leverancier, SaaS-platform of knooppunt. Heeft een eigen certificaat. In de technische handleiding: *service provider*. |
| Landelijk Afsprakenstelsel | Afspraken voor gegevensuitwisseling in de zorg, met onder meer de technische afspraken (TA's) voor bijvoorbeeld verwijzen, notificeren en gegevens opvragen. |
| LRZa | Landelijk Register Zorgaanbieders: het landelijke adresboek van Adressering, beheerd door het CIBG. |
| Machtiging | Een ondertekende verklaring waarmee een zorgaanbieder een IT-dienstverlener toestaat namens hem te handelen, voor een of meer machtigingscodes. Ten hoogste drie maanden geldig, en vernieuwd zolang de goedkeuring geldt. In de technische handleiding: *mandate*. |
| Machtigingscode | De reikwijdte van een machtiging: een doel en een rol, bijvoorbeeld `TREAT-user`. |
| Mandate Issuer | De technische rol van de vertrouwde dienstverlener: machtigingen uitgeven. |
| mTLS | Een wederzijds beveiligde verbinding, waarbij beide systemen zich met een certificaat bekendmaken. |
| PKIoverheid-servercertificaat | Een certificaat voor systemen, uitgegeven onder het stelsel van PKIoverheid, met het KvK-nummer of OIN van de organisatie. |
| Protected Resource Metadata (PRM) | Het document dat een IT-dienstverlener per digitaal adres publiceert, met zijn autorisatieservers en de machtigingen van de zorgaanbieders die hij daar bedient. Zo kan de andere kant controleren dat hij namens die zorgaanbieders optreedt. |
| Resource Server | De technische rol van het systeem van de datahouder dat de gegevens levert. |
| URA-nummer | UZI-Register Abonneenummer: het identificerende nummer van een zorgaanbieder, vastgelegd in het Dezi-register. |
| UZI-register | Register van het CIBG dat UZI-middelen uitgeeft, waaronder UZI-servercertificaten. |
| UZI-servercertificaat | Een certificaat voor systemen van een zorgaanbieder, uitgegeven door het UZI-register, met het URA-nummer van de zorgaanbieder. Met de sleutel ervan worden machtigingen ondertekend. |
| Vertrouwde dienstverlener | De partij die namens een zorgaanbieder machtigingen uitgeeft, met de sleutel van zijn UZI-servercertificaat. Dat kan ook de eigen IT-afdeling van de zorgaanbieder zijn. |
{: .grid}
