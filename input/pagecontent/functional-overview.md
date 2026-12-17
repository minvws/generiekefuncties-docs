Deze pagina beschrijft in het kort alle generieke functies: welke vraag elke functie beantwoordt, hoe ze samenwerken, en wat u als zorgaanbieder of IT-dienstverlener moet doen. De details staan in de handboeken en de technische specificaties.
{: .ig-lead}

> **Let op:** de generieke functies zijn niet allemaal even ver uitgewerkt. Adressering is het verst, gevolgd door Authenticatie en Lokalisatie.  
Zeggenschap, Autorisatie en Logging zijn nog in concept.


### Waarom generieke functies?

Zorgaanbieders wisselen steeds meer gegevens digitaal uit, meestal via de systemen van hun IT-dienstverleners. Daarbij spelen steeds dezelfde vragen: over welke patiënt gaat het, met wie wissel ik uit, waar is die bereikbaar, wie heeft gegevens, en mag ik die krijgen?

De generieke functies geven daarop één landelijk antwoord, voor alle uitwisselingen. Het ministerie van VWS legt ze vast als onderdeel van het gezondheidsinformatiestelsel (GIS): het landelijke stelsel van afspraken en voorzieningen voor gegevensuitwisseling in de zorg. Een generieke functie legt vast **wat** er nodig is en **hoe** het moet werken: in een functionele beschrijving en in technische specificaties, zoals die in deze Implementation Guide (IG). Landelijke voorzieningen en de systemen van IT-dienstverleners voeren die specificaties uit. Zo hoeft u niet per uitwisseling of platform opnieuw adresgegevens in te voeren, koppelingen te registreren of afspraken te maken.


### Afbakening: transmurale datauitwisseling voor zorgprocessen

De generieke functies in dit document zijn gericht op de *datauitwisseling tussen organisaties voor zorgprocessen*: het gebruik van gezondheidsgegevens voor de zorg aan de patiënt (primair gebruik). Voor andere toepassingen zijn aanvullende functies en voorzieningen nodig:

- **Toegang voor burgers**, bijvoorbeeld om hun eigen gegevens in te zien: onder meer een Vertrouwde Authenticatie Dienst (VAD), waarmee burgers inloggen, en een app voor Mijn Gezondheidsoverzicht (MGO) of een persoonlijke gezondheidsomgeving (PGO).
- **Onderzoek en ander secundair gebruik**: onder meer een Dataset Catalogus, een Data Access Application Management System (DAAMS) voor het aanvragen en verlenen van toegang tot gegevens, en Secure Processing Environments (SPE): beveiligde omgevingen waarin onderzoekers de gegevens verwerken.

Een deel van de generieke functies wordt ook daar gebruikt. Burgers leggen hun keuzes voor Zeggenschap vast via een VAD en een MGO- of PGO-app, ook voor secundair gebruik. Pseudonimisering wordt ook gebruikt om deelnemers aan onderzoek te koppelen; zie [Identificatie voor Secundair Gebruik](identification-su.html).


### De generieke functies in één oogopslag


| Generieke functie | Welke vraag beantwoordt zij? | Hoe werkt het, in het kort? | Landelijke voorziening |
|---|---|---|---|
| Identificatie | Over welke patiënt, zorgverlener of organisatie gaat het? | Iedereen gebruikt dezelfde nummers, elk uit één bron: het BSN (patiënt), het UZI-nummer (zorgverlener), het URA-nummer (zorgaanbieder) en het KvK-nummer (andere organisaties). **Pseudonimisering:** verschillende typen datahouders kennen het BSN niet of mogen het niet verwerken. De PRS zet het per voorziening om in een pseudoniem. | De Pseudonym Registration Service (PRS) en bestaande registers, zoals de Basisregistratie Personen (BRP), Dezi-register en het KvK Handelsregister |
| Authenticatie | Is de andere organisatie wie zij zegt te zijn, en handelt haar IT-dienstverlener echt namens haar? | De zorgaanbieder machtigt zijn IT-dienstverleners met zijn UZI-servercertificaat. Bij elke transactie tussen organisaties controleren zij elkaars certificaat, machtiging en doel. | Bestaande voorzieningen; het UZI-register en erkende PKIoverheid-leveranciers geven de certificaten uit |
| Autorisatie | Welke gegevens mag de datagebruiker krijgen? Mag een applicatie dit verzoek doen namens de zorgaanbieder? | De datahouder beslist per verzoek en het doel. | Een document met, per type verzoek en doel, een vastgestelde set autorisatieregels.   |
| Zeggenschap | Wat heeft de patiënt bepaald over het delen van zijn gegevens? | Burgers leggen hun keuzes op één plek vast. De datahouder raadpleegt die keuzes voordat hij gegevens beschikbaar stelt. | Zeggenschapsregister |
| Lokalisatie | Welke zorgaanbieders hebben gegevens over deze patiënt? | Datahouders melden hun patiënten onder een pseudoniem aan bij de NVI. Een zorgverlener zoekt daarin, en ziet alleen de datahouders die hem toegang geven. | Nationale Verwijs Index (NVI) |
| Adressering | Welke zorgaanbieder of zorgdienst past bij een zorgvraag, en op welk digitaal adres is die bereikbaar? | Zorgaanbieders leggen hun zorgdiensten en digitale adressen één keer vast in het LRZa. Systemen zoeken in een kopie daarvan. | Landelijk Register Zorgaanbieders (LRZa) |
| Logging | Wie heeft welke gegevens geraadpleegd of uitgewisseld, wanneer en waarom? | Beide kanten leggen elke uitwisseling vast, zodat die samen achteraf te herleiden is. | Geen |
{: .grid}


### Hoe werken ze samen?

*Voorbeeld:* een medisch specialist wil weten welke andere zorgaanbieders gegevens hebben over zijn patiënt, en die gegevens inzien.

1. **Vooraf.** Zorgaanbieders hebben hun zorgdiensten en digitale adressen in het LRZa gezet (**Adressering**), hun patiënten bij de NVI aangemeld (**Lokalisatie**), en hun IT-dienstverleners gemachtigd (**Autorisatie**). Voor elke transactie naar elke voorziening of datahouder, moet een toegangsbewijs aangevraagd worden. In die aanvraag wordt, zowel vanuit de vragende als de antwoordende partij, het certificaat, machtiging en doel gecontroleerd (**Authenticatie**).
1. **Inloggen.** De specialist logt in bij het EPD (het systeem van de datagebruiker in dit voorbeeld). Zijn ziekenhuis heeft hem met DEZI geauthenticeerd, en de patiënt met zijn BSN geïdentificeerd (**Identificatie**).
1. **Zoeken.** De specialist opent een scherm met het dossier van de patiënt waarop gegevens van andere datahouders getoond moeten worden. Het EPD laat het BSN bij de PRS omzetten in een pseudoniem (**Identificatie**), en zoekt daarmee in de NVI (**Lokalisatie**). De NVI vraagt elke datahouder of de datagebruiker mag weten dat zij bepaalde data heeft (**Autorisatie**); de datahouder weegt de keuzes van de patiënt mee (**Zeggenschap**). De NVI noemt alleen de datahouders die ja zeggen.
1. **Adres vinden.** Het EPD zoekt in zijn kopie van het LRZa het digitale adres van elke datahouder (**Adressering**).
1. **Data opvragen.** Het EPD vraagt de data op die nodig is voor de specialist.
1. **Leveren.** De datahouder beoordeelt welke gegevens geleverd kunnen worden volgens de autorisatieregels (**Autorisatie**), weegt (opnieuw) de keuzes van de patiënt mee (**Zeggenschap**), en levert ze rechtstreeks aan het EPD.
1. **Vastleggen.** Beide kanten leggen de uitwisseling vast (**Logging**).

```mermaid
flowchart LR
    ZV(["Zorgverlener"]) --> EPD["Systeem van de<br/>datagebruiker"]
    EPD -- "pseudoniem" --> PRS[("PRS")]
    EPD -- "wie heeft<br/>gegevens?" --> NVI[("NVI")]
    NVI -- "toegang?" --> BRON["Systeem van de<br/>datahouder"]
    BRON -. "keuzes van<br/>de patiënt" .-> ZR[("Zeggenschaps-<br/>register")]
    EPD -- "digitaal adres" --> LRZA[("LRZA<br/>(lokale kopie)")]
    EPD -- "machtiging en doel,<br/>gegevens" --> BRON
```

Bij een verwijzing of overdracht, zoals bij de BgZ en eOverdracht, weet de datahouder al wie de datagebruiker is. Hij stuurt een seintje (notificatie) naar het digitale adres van de datagebruiker uit het LRZa, waarna die de gegevens ophaalt. Lokalisatie is dan niet nodig.


### Uitgangspunten

- **Ieder blijft verantwoordelijk voor zijn eigen domein** (federatief vertrouwensmodel). Iedere zorgaanbieder authenticeert en autoriseert zijn eigen medewerkers en systemen. Over de organisatiegrens heen stellen de generieke functies alleen vast met welke organisatie wordt uitgewisseld, en met welk doel (zie [Authenticatie in het vertrouwensmodel](authentication-functional.html#authenticatie-in-het-vertrouwensmodel-van-het-gezondheidsinformatiestelsel)).
- **Gegevens blijven bij de datahouder.** Ze gaan rechtstreeks van de datahouder naar de datagebruiker. De landelijke voorzieningen bevatten geen gegevens uit het dossier: het LRZa bevat adresgegevens, de NVI alleen welke datahouder gegevens over een patiënt heeft (onder een pseudoniem), en het zeggenschapsregister de keuzes van burgers (onder een pseudoniem).
- **De datahouder beslist.** Een machtiging, een vermelding in de NVI of een toestemming geeft zelf geen toegang. De datahouder neemt per verzoek het besluit.
- **Eén machtiging voor alle functies.** Een IT-dienstverlener gebruikt dezelfde machtiging van u bij andere zorgaanbieders en bij het LRZa, de NVI en de PRS. De [machtigingscode](authentication-functional.html#machtigingscodes) bepaalt waarvoor, bijvoorbeeld `TREAT-user` om voor de behandeling gegevens op te vragen, of `HSYSADMIN-custodian` om uw adresgegevens in het LRZa te beheren.


### Wat doet u als zorgaanbieder?

Begin met een inventarisatie: welke systemen en IT-dienstverleners gebruikt u, en welke rol vervullen zij voor u? Leg de afspraken daarover vast. Per functie doet u het volgende:

| Generieke functie | Wat doet u? |
|---|---|
| Identificatie | Controleer uw URA-nummer in het Dezi-register en uw gegevens in het KvK Handelsregister. Identificeer patiënten met hun BSN, en vraag alleen gegevens op voor patiënten met wie u een behandelrelatie heeft. |
| Authenticatie | Zorg voor een UZI-servercertificaat en wijs een vertrouwde dienstverlener aan, die namens u machtigingen uitgeeft. Uw medewerkers loggen in op eIDAS-betrouwbaarheidsniveau hoog. Zie het [Handboek Authenticatie](authentication-functional.html). |
| Adressering | Leg uw zorgdiensten vast, en koppel digitale adressen aan uw organisatie en zorgdiensten. Zie het [Handboek Adressering](csd-handbook.html). |
| Lokalisatie | Laat uw IT-dienstverlener uw patiënten aanmelden bij de NVI, zodat anderen u als datahouder kunnen vinden. |
| Autorisatie | Keur de machtigingen van uw IT-dienstverleners goed, met alleen de machtigingscodes die zij nodig hebben (zie [Machtigen van IT-dienstverleners](authentication-functional.html#machtigen-van-it-dienstverleners)). Zorg dat uw systemen als datahouder elk verzoek beoordelen volgens de vastgestelde autorisatieregels voor dat type verzoek en doel; deze regels worden nog uitgewerkt. Bepaal binnen uw eigen organisatie welke medewerkers gegevens bij andere datahouders mogen opvragen. |
| Zeggenschap | Laat uw systemen de keuzes van de patiënt raadplegen voordat u gegevens beschikbaar stelt. |
| Logging | Zorg dat uw systemen elke uitwisseling vastleggen, ook welke medewerker die startte (NEN 7513). |
{: .grid}

U blijft verantwoordelijk voor de juistheid van uw gegevens en voor het gebruik van uw certificaten, ook als een IT-dienstverlener het werk voor u doet.


### Wat doet u als IT-dienstverlener?

U implementeert de technische rollen van de generieke functies; welke, hangt af van wat uw systeem doet. Voor alle rollen geldt:

- u gebruikt uw eigen certificaat: een PKIoverheid-servercertificaat met uw KvK-nummer of OIN, of een UZI-servercertificaat;
- vraagt uw systeem gegevens op of verstuurt het notificaties (OAuth-client), dan publiceert u één keer uw gegevens als client in het [Client ID Metadata Document](authentication.html#client-id-metadata-document);
- stelt uw systeem gegevens beschikbaar of ontvangt het notificaties (resource server), dan publiceert u per digitaal adres de [Protected Resource Metadata](authentication.html#gf-autn-3-get-protected-resource-metadata) (PRM), met uw autorisatieservers en de machtigingen van de zorgaanbieders die u daar bedient. Zo kan de andere kant controleren dat u namens hen optreedt;
- u vraagt per zorgaanbieder een machtiging aan bij diens vertrouwde dienstverlener, met alleen de codes die u nodig heeft, en vernieuwt die automatisch;
- u legt elke uitwisseling vast, met de kenmerken waarmee de logs van beide kanten te koppelen zijn.

| Generieke functie | Technische rollen | Wat doet u? |
|---|---|---|
| Identificatie | Pseudonymization Client | Gebruik de nummers uit de authentieke bronnen. Laat het BSN bij de PRS omzetten in een pseudoniem voor elke aanmelding of zoekvraag bij de NVI of het zeggenschapsregister; het BSN zelf gaat niet naar die voorzieningen. |
| Authenticatie | Authorization Client, Authorization Server, Resource Server; Mandate Issuer als u vertrouwde dienstverlener bent | Controleer vóór elk verzoek de machtiging van de andere kant. Controleer namens de datahouder bij elk verzoek het certificaat, de machtiging en het doel. |
| Adressering | Data Source, Update Client, Query Client | Registreer de digitale adressen van uw systemen in het LRZa. Werk namens zorgaanbieders hun adresgegevens bij. Houd een kopie van het LRZa bij, en zoek daarin. |
| Lokalisatie | Localization Registration Client, Localization Search Client, Custodian Server | Meld patiënten aan bij de NVI. Zoek in de NVI. Beantwoord namens de datahouder de toegangsvragen van de NVI. |
| Zeggenschap | Consent Query Client | Raadpleeg de keuzes van de patiënt in het zeggenschapsregister voordat u gegevens beschikbaar stelt. |
{: .grid}

De eisen per rol staan in de technische specificaties (zie [Status en meer informatie](#status-en-meer-informatie)).


### Afsprakenstelsels en informatiestandaarden

De generieke functies staan niet op zichzelf:

- **Informatiestandaarden**, zoals de BgZ, eOverdracht en Medicatieoverdracht, beschrijven *welke* gegevens worden uitgewisseld. Een deel ervan is onder de Wegiz verplicht.
- **Het Landelijk Afsprakenstelsel** regelt o.a. de technische afspraken (TA's) voor bijvoorbeeld verwijzen, notificeren en gegevens opvragen. Die TA's gebruiken de generieke functies.


### Status en meer informatie

| Generieke functie | Status in deze IG | Voor zorgaanbieders | Technische specificatie | Ontwerpdocumenten |
|---|---|---|---|---|
| Identificatie | Concept; Pseudonimisering: FO/TO Lokalisatie 0.9.0 | | [Identification](identification.html), [Pseudonymisation](pseudonymisation.html) | Pseudonimisering: [generiekefuncties.nl/lokalisatie](https://www.generiekefuncties.nl/lokalisatie) |
| Authenticatie | Concept | [Handboek Authenticatie](authentication-functional.html) | [Authentication](authentication.html) | [Notitie harmonisatie](authenticatie-en-autorisatie-eOverdracht-BgZ-vMT-DICIO-20260818.html), [vervolgnotitie](authenticatie-en-autorisatie-vervolg-mandaat-clientregistratie.html) |
| Autorisatie | Nog niet uitgewerkt | | | |
| Zeggenschap | Concept | | [Citizen Data Control](citizen-data-control.html) | [Ontwerpbeslissingen](citizen-data-control-adrs.html) |
| Lokalisatie | Concept (FO/TO 0.9.0) | | [Localization](localization.html) | [generiekefuncties.nl/lokalisatie](https://www.generiekefuncties.nl/lokalisatie) |
| Adressering | Trial use (FO/TO 1.0.0) | [Handboek Adressering](csd-handbook.html) | [Care Service Directory](csd.html) | [generiekefuncties.nl/adressering](https://www.generiekefuncties.nl/adressering) |
| Logging | Nog niet uitgewerkt; de eisen staan nu per functie, zoals in [Logging](authentication.html#logging) | | | |
{: .grid}

Een concept kan nog flink veranderen. De wijzigingen per versie staan in de [Release Notes](release-notes.html).
