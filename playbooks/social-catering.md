# Siprego Catering: Social-Playbook (Instagram und Facebook)

Stand: 14.11.2026, angelegt vom Manager auf Damians Auftrag. Faktenquelle ist die Landingpage https://siprego.de/pizza-catering/ (gelesen 14.11.2026) plus Damians Angaben im Chat vom 14.11.2026. Bei Widerspruch gilt: nachfragen, nicht raten.

## Kanäle und Werkzeug

- Metricool-Marke "siprego.catering", Brand-ID 7408163, Zeitzone Europe/Berlin. Verbunden: Instagram siprego.catering, Facebook-Seite (ID 365850726614506). Kein TikTok.
- Nur der Agent `social-catering` schreibt in diese Marke. Der Agent `social` (Pizzeria, 7383922) und der Ads-Agent posten hier nie.
- Mediathek: WordPress siprego.de (Zugang social-agent, Platzhalter proxy-injected).

## Ziel und Zielgruppe (Damian, 14.11.2026)

- Regelmäßig Catering-Inhalte. "jeden tag ein beitrag wäre gut, aber nicht zwingend notwendig."
- "hohe qualität und top ästhetik, da unsere zielgruppe hochzeitspaare (=frauen) und entscheider in firmen sind."
- "ci kannst du von der landing page übernehmen."
- Fehlende Bilder: Damian erzeugt sie über ChatGPT, er braucht dafür "eine info welches bild benötigt wird mit einem prompt".

## Rhythmus und Freigabe

- Start: 4 Beiträge je Woche (Mo, Mi, Fr, So), Uhrzeit nach getBestTimeToPostByNetwork, sonst 18:30. Vorschlag des Managers, weil Qualität vor Menge geht und der Bildbestand klein ist; Steigerung auf täglich, sobald genug Material da ist.
- Freigabe-Phase bis auf Widerruf: alles als Entwurf, Damian gibt über den Manager frei.
- Lauf: donnerstags (zusammen mit dem Ads-Catering-Lauf) für die Folgewoche.

## CI (von der Landingpage)

- Farben: Creme #F3F1EB (Hintergrund), Dunkelbraun #2A1A10 (Text, dunkle Flächen), Braun #76503C (Nebentext, Linien, Akzent), Rot #B0241F (sparsam: ein Wort, Preis, Button; dunkler #A6201C, #801511), Hell #E6E1D6 und #EADFD2 (Karten, Flächen), Linie #DCD8CF, Weiß.
- Schriften der Seite (am 14.11.2026 im Browser gemessen, getComputedStyle auf der Live-Seite):
  - Überschriften (h1, h2, h3, Preise, große Zahlen, Menünamen): **Fraunces**, Gewicht 500, Laufweite minus 0,02 em (h1) bzw. minus 0,015 em (h2), Zeilenhöhe 0,98 bis 1,05, Farbe #5E3F2C. Betontes Wort in der Überschrift: Fraunces kursiv in Rot #B0241F (wie "Hochzeit" im Hero). Die Seite lädt Fraunces ohne optische Größe (kräftiger Schnitt), nicht den dünnen Display-Schnitt.
  - Fließtext, Listen, Buttons, Badges: **Karla**, 400, Zeilenhöhe 1,5 bis 1,6, Farbe #4D3823 (Lead) bzw. #42301C (Standard), Nebentext #6D573C. Figtree und Bricolage Grotesque gehören nur zu Kopf und Fuß der Seite (Pizzeria-Design), nicht zum Catering-Inhalt.
  - Gemessene Größen auf der Seite (Desktop): h1 64 px, h2 40 px, h3 22 px, Lead 17,5 px, Liste 13,5 bis 14,5 px.
- Textfarben wie gemessen: Überschrift #5E3F2C, Text #42301C, Lead #4D3823, Nebentext #6D573C. Linien #DCD8CF bzw. rgba(90,66,40,.28).
- Buttons: Hauptbutton Rot #B0241F, Text weiß, Karla 600, Radius 8 px, Höhe 52 px, Innenabstand 24 px, Pfeil am Ende. Paketbutton Braun #5E3F2C, Radius 8 px. Schluss-Abschnitt: Verlauf 165 Grad von #B0241F nach #801511, Button darauf in Creme #F3F1EB mit Text #5A4228.
- Karten: weiß, Radius 12 bis 14 px, Rand 1 px rgba(28,24,22,.12), Innenabstand 28 bis 32 px. Fotos mit Radius 18 px. Badge "Unsere Empfehlung": Rot, weiß, Karla 600, Versalien, Laufweite 1 px, Pille. Listen mit rotem Haken.
- Schriftdateien: `fonts/Fraunces-LP-normal.woff2`, `fonts/Fraunces-LP-italic.woff2`, `fonts/Karla-latin.woff2` (Ordner fonts/ ist nicht im Git; fehlen sie, neu laden: Karla von https://siprego.de/wp-content/uploads/siprego/karla-latin.woff2, Fraunces über https://fonts.googleapis.com/css2?family=Fraunces:ital,wght@0,400;0,500;0,600;1,400;1,500 mit Browser-User-Agent, die beiden latin-Dateien von fonts.gstatic.com).
- Slide-Vorlage: `scripts/catering_karussell.js` (HTML und CSS, Playwright, 1080x1350). Seit 19.11.2026 zusätzlich: coverInset (Titel mit Foto im Kasten für Fotos unter 1080 px Breite), coverType (Titel ohne Foto), figure (große Zahl mit Einheit), quote (Bewertung mit Sternen). Seit 26.11.2026: dishes (Liste mit Gericht und Zutaten) und die Beiträge pizzen, pasta, veganglutenfrei, cannoli. Seit 03.12.2026: coverFull (Titel mit Foto über die ganze Slide, Text hell auf dunklem Verlauf oben oder unten) und die Beiträge mindest, schritte. Seit 17.12.2026: tickList (Überschrift plus Hakenliste, senkrecht zentriert), preisRow (Paketname links, Preis rot rechts, in einer Karte) und der Beitrag festpreis. Bausteine: Titel mit Foto oben und Text unten, Paket-Slide mit hohem Foto (904x600, seit 14.11. spät), Schritt-Slide mit großer kursiver Zahl, Aussage-Slide, Rechenkarte, roter Schluss mit "Link im Profil". Seitenrand 88 px, Fußzeile mit Logo, "Siprego Catering" und Zähler. Logo: https://siprego.de/wp-content/uploads/2021/01/cropped-siprego-logomark-circ.png.
- Ton der Seite: "ihr" und "euch", ruhig, konkret, Festpreis und Zahlen, keine Übertreibung. Beispiele: "Drei Pakete mit Festpreis pro Person", "Preis in 2 Minuten berechnen", "Antwort in 48 h, unverbindlich".
- Handlungsaufruf: "Preis in 2 Minuten berechnen" bzw. "Jetzt unverbindlich anfragen", Link im Profil.

- CI geprüft am 10.12.2026 (nach dem Umbau der Seiten am 08.12.2026, im Browser gemessen): unverändert. h1 Fraunces 500, 64 px, #5E3F2C; h2 40 px; h3 22 px; Lead Karla 400, 17,5 px, #4D3823; Hauptbutton Rot #B0241F, Karla 600, Radius 8 px; Hintergrund #F3F1EB. Einzige sichtbare Abweichung: Das betonte Wort im Hero ("eure Hochzeit" im Wechsel mit "eure Privatfeier") steht jetzt aufrecht in Rot, nicht mehr kursiv. Der Konfigurator nutzt Karla, dunkle Buttons #42301C mit Radius 6 px, ausgewähltes Paket mit rotem Rand.
- Geschmack (Damian, 09.12.2026, zur Pizzeria, gilt als Hinweis auch hier): Karussell mit gezeichneten Querschnitten abgelehnt ("Die Illustrationen sind schlecht."), Karussell mit großer Schrift auf echten, abgedunkelten Fotos sofort freigegeben. Also: keine Zeichnungen, keine Icons, keine nachgebauten Diagramme; echte Fotos, große Schrift, klare Flächen.

## Fakten (Landingpage, 14.11.2026)

- Angebot: Italienisches Catering für Hochzeit, Privatfeier, Firmenevent (Sommerfest, Weihnachtsfeier, Team-Event). Pizza aus dem Steinofen (485 °C, Pizza Contemporanea), Antipasti, Pasta, Dolci, live vor den Gästen. Bayern und Baden-Württemberg, Standort Augsburg.
- "Über 140 Hochzeiten begleitet" / "140+ Paare". Events bis 500+ Gäste.
- Pakete, Festpreis pro Person inkl. MwSt.:
  - Nur Pizza Live Cooking: 60 €
  - Antipasti & Pizza: 75 € (Antipasti-Buffet mit 7 Variationen, klassisch oder komplett vegetarisch; Pizza Live Cooking, 5 Kreationen nach Wahl; Pizzabrot und Mitternachtssnack)
  - Antipasti, Pizza & Pasta: 95 €, "Unsere Empfehlung" (dazu Pasta im Parmesanlaib an der Live-Station: Fettuccine al Tartufo und Pasta al Limone; Bambus-Pastateller und Schälchen inklusive)
  - Antipasti, Pizza, Pasta & Dessert: 115 € (dazu Dessert nach Wahl: Tiramisu und Panna Cotta im Glas oder Cannoli Concierge; Gläser als Leihgabe)
- In jedem Paket: Steinofen mit Live-Cooking, bis zu 2 Pizzen à 26 cm pro Person, 5 Kreationen aus 22, Pizzabrot, betreutes Buffet mit Service-Team, Pavillon, Beleuchtung, Auf- und Abbau, Mitternachtssnack. Anfahrt bis 25 km ab Augsburg inklusive, darüber Anfahrtskosten.
- Mindestauftragswert statt Mindestgästezahl: Mai bis September 4.500 €, Oktober bis April 3.500 € (inkl. MwSt., ohne Anfahrt).
- Antipasti (7): Tris di Bruschetta, Prosciutto e Melone, Mozzarella-Caprese-Spieße, Olive e Verdure, Käseplatte mit Feigendip, Wurstplatte, Pane e Grissini.
- Cannoli Concierge: mobile Station, frisch gefüllt, Füllungen Pistazie, Schokolade, kandierte Früchte.
- Vegan und glutenfrei: glutenfreier Teig auf separatem Blech ohne Aufpreis, veganer Käse 4 € pro Person. Sonderwünsche direkt am Ofen. Reste werden frisch verpackt dagelassen.
- Ablauf in sechs Schritten: Anfrage im Konfigurator (3 Minuten, Preis sofort), Angebot in 48 h, Verkostung oder Videoberatung, Vertrag und Anzahlung, Detail-Check 7 Tage vorher (finale Gästezahl, Pizza-Auswahl, Ablauf), Eventtag.
- Verkostung: in der Pizzeria in Augsburg, ca. 90 Minuten, Wunschpaket probieren, nach dem ersten Angebot, unverbindlich. "Eine kleine Anerkennung für unser Team vor Ort ist dabei gerne gesehen." Videoberatung 20 bis 30 Minuten.
- Platzbedarf: mindestens 4x4 m Außenstation, mit Pasta-Station zusätzlich ca. 2x2 m; bei Schlechtwetter 2 Tische à 2,20 m innen.
- Anschlüsse laut Landingpage: Outdoor 2x 230 V Steckdosen, Indoor 400 V Starkstrom (16 A), "Wasser: kein Anschluss notwendig".
- Zeit: Aufbau ca. 2 Stunden vorher, Buffetzeit in der Regel 2 bis 4 Stunden, Abbau ca. 1 Stunde.
- Zugang: Transporter (Sprintergröße) bis zur Backstation, Parkplatz, fester ebener Untergrund (Wiese nur bei Trockenheit), Treppen oder Rampe nur nach Absprache.
- Geschirr: nicht im Paketpreis; auf Anfrage über Partner für Geschirr- und Besteckverleih (Kosten im Angebot, Gäste räumen ab und spülen grob vor, Verleiher holt ab) oder über die Location; kleine Dessertteller reichen.
- Bezahlung: Event in weniger als 6 Monaten 80 % Anzahlung bei Vertragsunterschrift, 20 % am Veranstaltungstag; mehr als 6 Monate 50 % und 50 %. 5 % Rabatt bei Vollzahlung (nur bei Events in mehr als 6 Monaten).
- Bewertungen auf der Seite (öffentlich, Google; Stand 19.11.2026 vier Hochzeitsbewertungen: Evi, Laura G., Carl Si., Sandra B.; dazu "5,0 bei Google"). Nur wörtlich und gekürzt zitieren, nur Vorname. Die Bewertung von Sandra enthält einen Gedankenstrich und einen Tippfehler, deshalb nicht verwendet.

## Fakten Firmen-Catering (https://siprego.de/firmen-catering/, gelesen 14.11.2026)

Die Firmen-Seite weicht von der Hochzeits-Landingpage ab. Für Firmen-Beiträge nur diese Zahlen verwenden:
- Anrede auf der Seite: "Sie". Preise netto, zzgl. 7 % MwSt. "ab 60 € pro Person netto".
- Vier Pakete: Pizza Live Cooking 60 € (5 Kreationen aus 22, bis zu 2 Pizzen à 26 cm pro Person, mobiler Steinofen); Antipasti & Pizza 75 € (dazu Antipasti-Buffet mit 7 Variationen, auch vegetarisch, Pizzabrot); Antipasti, Pizza & Dessert 95 €, "Bestseller" (dazu Dessert nach Wahl: Tiramisu & Panna Cotta oder Cannoli Concierge, Dessert-Service); Antipasti, Pizza, Trüffelpasta & Dessert 115 € (dazu Trüffelpasta live im Parmesanlaib, eigene Station).
- In jedem Paket: Steinofen mit Live-Cooking, Service-Team, betreutes Buffet, Auf- und Abbau. Außerdem auf der Seite: "Vollausstattung inklusive: Pavillon, Beleuchtung, Buffet-Präsentation". Kein Mitternachtssnack genannt.
- Anfahrt bis 60 km ab Augsburg inklusive (Hochzeit: 25 km). Zahlung auf Rechnung. Angebot in 48 h. Bis 500+ Gäste. Unter der Woche (Mo bis Mi) auch kurzfristig.
- Upgrades netto: Flying Antipasti Buffet plus 12 € pro Person, Geschirr und Besteck plus 8 € pro Person, Mietmobiliar auf Anfrage.
- Mindestauftragswert 4.500 € (Mai bis September) bzw. 3.500 € (Oktober bis April), jeweils netto, ohne Anfahrt.
- Bezahlung: 80 % Anzahlung bei Events in den nächsten 3 Monaten, sonst 50 %, Rest nach dem Event; 5 % Rabatt auf die Nettosumme bei Vollzahlung (Events in mehr als 3 Monaten). Storno: mehr als 60 Tage 25 %, 30 bis 60 Tage 50 %, unter 30 Tagen volle Summe.
- Indoor: 1x 400 V Starkstrom plus 2x 230 V. Outdoor 2x 230 V. Wasser: kein Anschluss notwendig.
- Anlässe: Sommerfest, Weihnachtsfeier, Team-Event und Offsite, Firmenjubiläum, Kundenevent und Eröffnung, Messe und Roadshow.

## Faktencheck 10.12.2026 (nach dem Umbau beider Landingpages am 08.12.2026)

Beide Seiten vollständig im Browser gelesen (sichtbarer Text, eingeklappte Abschnitte, FAQ) und den Konfigurator bis Schritt 5 durchgeklickt, nichts abgeschickt. Ergebnis: Alle Zahlen der beiden Fakten-Abschnitte oben stehen heute noch so auf den Seiten. Neu oder anders:

- Hero /pizza-catering/: "Italienisches Catering für eure Hochzeit" im Wechsel mit "eure Privatfeier", "ab 75 € pro Person" (das Paket Nur Pizza Live Cooking zu 60 € steht weiter als Zeile unter den drei Paketen), "5,0 bei Google", "Über 140 Hochzeiten begleitet", "Freie Termine verfügbar! Jetzt für 2026/27 anfragen."
- Konfigurator in 5 Schritten: Anlass, Gäste, Termin & Ort, Paket, Kontakt. Die Seite nennt weiter beides: Button "Preis in 2 Minuten berechnen" und in Schritt 01 des Ablaufs "in 3 Minuten". In Beiträgen nur "2 Minuten" (Button) oder keine Minutenangabe.
- NEU im Konfigurator (Pizza-Catering, nicht im Seitentext): "Montag bis Mittwoch feiert ihr 10 % günstiger. Die Tage sind im Kalender markiert." Geprüft: 50 Gäste mal 95 € an einem Montag im Juli 2027 = 4.750 € minus 475 € = 4.275 €, danach greift der Mindestauftragswert (plus 225 €, Gesamt 4.500 €). Im Firmen-Konfigurator gibt es diese Markierung nicht. Vor einem Beitrag dazu Damian fragen (steht nur im Konfigurator).
- NEU im Konfigurator: Dessert als Zusatz zu jedem Paket, "Je +20 € pro Person" (Tiramisu & Panna Cotta im Glas oder Cannoli Concierge). Reiter "Selbst zusammenstellen". "Kinder unter 6 Jahren essen kostenfrei und werden nicht mitgerechnet. Die genaue Anzahl lässt sich später anpassen." Schnellwahl 40, 80, 120, 200 Gäste. Individuelle Anfrage für "Großevents über 500 Gäste".
- Mindestauftragswert im Konfigurator (geprüft mit 40 Gästen mal 75 € = 3.000 €, Samstag im Juli 2027): Zeile "Mindestauftragswert Mai bis Sep: 4.500 €, +1.500 €", Gesamt 4.500 €, dazu der Vorschlag "Upgrade ohne Aufpreis: Antipasti, Pizza & Pasta" oder "Bei 4.500 € bleiben". Deckt sich mit dem FAQ-Satz. 50 Gäste mal 95 € an einem Samstag im Juli = 4.750 €, kein Aufschlag.
- Zeitlicher Ablauf, neu gelesen: "Früherer Aufbau, diskret vor Ankunft der Gäste, gegen Aufpreis möglich". Geschirr-FAQ: "Gläser für das Dessert im Glas und Bambus-Pastateller bringen wir ohnehin mit."
- Strom auf der Seite an drei Stellen unterschiedlich: "Ein 230-V-Anschluss genügt" (Abschnitt Mobiles Restaurant), "2× 230 V Steckdosen" (Anschlüsse und FAQ), Indoor 400 V (16 A). Für Beiträge gilt weiter Damians Angabe vom 14.11.2026.
- Bewertungen Hochzeit: unverändert vier (Evi, Laura G., Carl Si., Sandra B.).
- Firmen-Seite: Texte, vier Pakete, Upgrades, Anfahrt 60 km, Bezahlung, Storno unverändert. Neu gelesen: "Schlussrechnung spätestens 1 Woche nach dem Event", "Unter der Woche auch kurzfristig buchbar", "Dezember-Termine sind begrenzt, früh anfragen", drei Firmen-Bewertungen (öffentlich auf der Seite, zwei Personen mit vollem Namen und eine Firma; in Beiträgen nur wörtlich, gekürzt, Personen nur mit Vornamen).

Widersprüche auf den Seiten (Stand 10.12.2026, nicht in Beiträgen verwenden, bis geklärt):
- Veganer Käse: Seitentext und FAQ "4 € pro Person", Konfigurator "Preis auf Nachfrage".
- Firmen-Pakete: Seitentext 95 € = Antipasti, Pizza & Dessert ("Bestseller") und 115 € = Antipasti, Pizza, Trüffelpasta & Dessert. Der Konfigurator auf derselben Seite zeigt 95 € = Antipasti, Pizza & Pasta ("Unsere Empfehlung") und 115 € = Antipasti, Pizza, Pasta & Dessert, dazu die Zeile "Bitte wählt zuerst ein Paket." (ihr statt Sie).
- Konfigurator Pizza-Catering: "Du sparst 15 € pro Person gegenüber der Einzelbuchung." (du statt ihr).

## Angaben von Damian (Chat 14.11.2026), nicht auf der Landingpage

- Gästezahl (Präzisierung 14.11. spät): Es wird NICHT gezählt, wie viele Gäste am Eventtag tatsächlich kommen. Maßgeblich ist die Zahl, die eine Woche vor dem Event erfragt wird. Nie so formulieren, als würde am Tag gezählt.
- Gästezahl: geplante Gästezahl (Kinder unter 6 Jahren zählen nicht) minus 10 % (Krankheit, Absagen) = Mindestanzahl. Eine Woche vor dem Event wird die finale Zahl erfragt; liegt sie über der Mindestanzahl, wird die Differenz mit der Schlussrechnung nachberechnet.
- Teller: "tipp: kleine teller reichen 20-23cm", Gäste kommen mehrmals ans Buffet, bleiben in Bewegung, lockere Atmosphäre. Eigenes Besteck "aus logistischen gründen" nicht.
- Verkostung: "ihr probiert wofür ihr euch interessiert, ihr zahlt was es euch wert war = das geld geht an unser team".
- Gas bringt Siprego mit.
- Frühzeitig anfragen: "wir sind extrem schnell ausgebucht", je schneller die Zusage, desto sicherer der Termin.

## Offene Widersprüche (erst klären, dann posten)

- GEKLÄRT 14.11.2026 (Damian "A"): kein Wasseranschluss nötig, Landingpage stimmt.
- GEKLÄRT 14.11.2026 Strom (Damian wörtlich: "steckdosen 1x230V für pizza station, zusätzlich 2x230V für pasta (oder 1x400V)"): Pizza-Station 1x 230 V; mit Pasta-Station zusätzlich 2x 230 V oder stattdessen 1x 400 V. Diese Angabe gilt für Beiträge, die Landingpage (Outdoor 2x 230 V, Indoor 400 V 16 A) weicht ab, Damian weiß es. Gas bringt Siprego mit. Thema 7 "Anschlüsse" damit baubar.
- GEKLÄRT 14.11.2026 (Damian "A"): 5 % Rabatt bei Vollzahlung nur bei Events in mehr als 6 Monaten, wie auf der Landingpage. Thema 4 damit baubar.
- Vorlaufzeiten für "Wann musst du dich um dein Catering kümmern?" (Hochzeit, Weihnachtsfeier, Sommerfest): keine Monatsangaben vorhanden.

## Themenliste

Von Damian (14.11.2026):
1. Pakete als Karussell mit Preis pro Person
2. Voraussetzungen für euer italienisches Catering (Logistik: Platz, Zufahrt, Untergrund, Zeit)
3. Wie kalkulieren wir die Gästezahl?
4. So könnt ihr sparen (5 % bei Vollzahlung), erst nach Klärung
5. Teller und Besteck
6. Verkostung vor Ort
7. Anschlüsse, erst nach Klärung Wasser
8. Wann müsst ihr euch um euer Catering kümmern? erst nach Klärung der Vorlaufzeiten

Ergänzt vom Manager (aus der Landingpage belegt):
9. In sechs Schritten von der Anfrage zum Eventtag
10. Was in jedem Paket steckt (Pavillon, Beleuchtung, Service, Mitternachtssnack)
11. 22 Pizzen, ihr wählt 5 (und Sonderwünsche am Ofen)
12. Antipasti-Buffet mit sieben Variationen
13. Pasta im Parmesanlaib
14. Cannoli Concierge
15. Vegan und glutenfrei
16. Schlechtwetter: was passiert, wenn es regnet
17. Was eine Bewertung sagt (Zitat-Slide)
18. Einsatzgebiet und Anfahrt (25 km inklusive)
19. Firmenevent: Sommerfest, Weihnachtsfeier, Team-Event
20. Videoberatung in 20 bis 30 Minuten
21. Was passiert mit übrigen Pizzen
22. Mindestauftragswert einfach erklärt
23. Montag bis Mittwoch 10 % günstiger (steht seit 08.12.2026 nur im Konfigurator; erst nach Damians Bestätigung bauen)

Ideen für Titelbilder: Mediathek 5841 (Brautpaar am Antipasti-Buffet, Erlaubnis liegt vor) als ganzes Bild für den Titel eines späteren Beitrags, z. B. Thema 12 (Antipasti-Buffet) oder Thema 17 (Was eine Bewertung sagt).

## Bildbestand

Gesichtet am 14.11.2026 (Mediathek-Suche catering, hochzeit, pavillon, antipasti, parmesan, cannoli, steinofen, buffet, pasta, dessert, tiramisu, wedding, event; jede Datei angesehen). "Team" heißt: Mitarbeiter erkennbar, keine Gäste; vor Verwendung als Hauptmotiv einmal bei Damian nachfragen.

| ID | Größe | Motiv | Personen erkennbar | Verwendbar |
| --- | --- | --- | --- | --- |
| 5022 | 2000x1333 | Pizza im Steinofen, Flamme, nah | nein | ja, sehr gut (verwendet: Pakete Titel) |
| 5068 | 1500x1500 | wie 5022, quadratisch | nein | ja (verwendet: Eventtag Titel, 29.11.) |
| 5020 | 2000x1333 | Pizzen auf Edelstahl-Buffet, Basilikum, Schild | nein | ja (verwendet: Pizzen Titel 30.11., Ausschnitt x 640 bis 2000, y 230 bis 1130, ohne die Girlande am linken Rand) |
| 5066 | 1500x1500 | wie 5020, quadratisch | nein | ja (verwendet: Gästezahl Titel) |
| 5091 | 2000x1000 | wie 5020, Querformat | nein | ja, für 4:5 zu flach |
| 5021 | 2000x1333 | Öl und Gewürze auf dem Buffet, Pizzen dahinter | nein | ja (verwendet: Firmen Titel) |
| 5067 | 1500x1500 | wie 5021, quadratisch | nein | ja |
| 5023 | 2000x1333 | Pavillon mit Buffet, Gäste davor | ja, Gäste | nein |
| 5069 | 1500x1500 | Pavillon mit Buffet, Gäste davor | ja, Gäste | nein |
| 5019 | 1333x2000 | zwei Pizzabäcker am Ofen | ja, Team | nur nach Rückfrage |
| 5065 | 1500x1500 | wie 5019 | ja, Team | nur nach Rückfrage |
| 5024 | 2000x1333 | Pizzabäcker belegt Pizza, Profil | ja, Team | nur nach Rückfrage |
| 5064 | 1500x1500 | wie 5024 | ja, Team | nur nach Rückfrage |
| 5060 | 1500x1500 | Käsebrett mit Trauben, in der Pizzeria | nein | nur klein im Beitrag, nicht als Titel (gleiche Serie wie 5062) |
| 5061 | 1500x1500 | Bruschetta und Oliven auf Holzbrett, Pizzeria | nein | nur klein im Beitrag, nicht als Titel (gleiche Serie wie 5062) |
| 6282 | 1080x1350 | Drei Holzbretter mit Antipasti in der Pizzeria (vorn Schinken, Salami, Feigen, Grissini; hinten Bruschetta, Oliven, Käse, Trauben; grüner Stuhl, Ziegelwand). Quelle: eigener Instagram-Beitrag DAMH8ZZomrf von siprego.catering, erstes Bild | nein | ja, von Damian am 14.11.2026 ausdrücklich gewählt (verwendet: Verkostung Titel v3). Nicht breiter als 1080 px verwenden |
| 5062 | 1500x1500 | Wurstbrett mit Feigen und Grissini, Pizzeria | nein | nein als Titel (Damian 14.11.: gefällt nicht) |
| 5266 | 819x1024 | Hände mit Handschuhen am Antipasti-Buffet, Teller | nein (nur Hände) | ja, kleine Auflösung |
| 5267 | 819x1024 | zwei Mitarbeiter hinter dem Antipasti-Buffet | ja, Team | nur nach Rückfrage |
| 5268 | 819x1024 | Antipasti-Buffet in Holzkisten, Prosciutto e Melone, links künstliches Grün | nein | nicht für Catering-Beiträge, Kunstpflanze sichtbar (Damian 14.11.) |
| 5269 | 1024x683 | Antipasti-Buffet, Steinofen im Hintergrund | nein | ja, klein und quer |
| 5270 | 1024x683 | Bruschetta und Menükarte auf dem Buffet | nein | ja, klein und quer |
| 5271 | 819x1024 | Hand hält Cannolo, Cannoli-Schild, abends | nein (nur Hand) | ja (verwendet: Cannoli Titel 06.12., im Kasten 904x640, dafür 1,10-fach vergrößert) |
| 5272 | 1024x683 | Cannolo auf schwarzer Serviette, Zitronen | nein | Vorsicht: Zitronen und Blätter wirken wie Deko (Verdacht Kunstpflanze), am 26.11. nicht genommen |
| 5273 | 819x1024 | Cannoli Concierge füllt Cannolo am Bauchladen | ja, Team | nur nach Rückfrage (steht so auf der Landingpage) |
| 5274 | 1024x683 | Menükarte abends, Mitarbeiterin am Ofen unscharf | kaum | ja, klein und quer |
| 5275 | 819x1024 | Buffet mit Pizzen abends, Lichterkette, Ofen | nein | Vorsicht: Efeugirlande und Zitronenzweige im Bild (Verdacht Kunstpflanze), klein; am 19.11. nicht genommen |
| 5276 | 1024x767 | zwei Mitarbeiter unter dem Pavillon | ja, Team | nur nach Rückfrage |
| 5277 | 1024x873 | zwei Mitarbeiterinnen unter dem Pavillon | ja, Team | nur nach Rückfrage |
| 5753 | 1200x1600 | Pizzen vorn, Team am Ofen von hinten, Abendlicht (Hero der Landingpage) | nein (von hinten, unscharf) | ja, sehr gut (als Verkostung-Titel v2 gebaut, von Damian durch 6282 ersetzt; frei für andere Titel; verwendet: Vor-Ort Titel, 23.11.) |
| 5793 | 750x1000 | Pavillon mit Fähnchen, Buffet, Kind von hinten | Team seitlich, Kind von hinten | nein |
| 5825 | 720x900 | Standbild Hero-Video, Mitarbeiterin am Buffet | ja, Team | nur nach Rückfrage |
| 5824 | Video | Hero-Video Hochzeit (mp4) | noch nicht gesichtet | offen, vor Reel prüfen |
| 6313 | Video 1440x2560, 22,0 s, mit Ton | Catering-Video ohne Texte (Catering-Teveo-2026-11-15-NO-TITLES.mp4). Schnitte bei 1,33 / 3,07 / 4,10 / 4,97 / 6,43 / 7,50 / 8,33 / 9,17 / 10,37 / 12,67 / 15,23 / 17,73 / 18,73 / 19,87 s: Flamme, Pasta im Parmesanlaib, Gäste, Gäste am Buffet, Bruschetta, Antipasti-Platten, Pizza belegen, Mitarbeiterin reicht Pizza, Trüffel über Pasta-Schälchen, Brautpaar am Buffet, zwei Gäste, Team, Mitarbeiterin an der Pasta-Station | ja, Gäste, Brautpaar und Team | ja, Personen laut Damian freigegeben (über Manager 19.11.2026). Verwendet: Ausschnitt 6,43 bis 15,23 s (nur Essen, Hände, eine Mitarbeiterin) als Reel-Entwurf 25.11. (Mediathek 6336). Standbilder sind für Titel-Slides zu weich (Bewegungsunschärfe); am 26.11. für die Pasta-Szene (1,3 bis 3,0 s) noch einmal geprüft und verworfen |
| 6314 | Video 1080x1920, 19,2 s | Video der Catering-Anzeige (siprego-ad-catering-video-2026-11-neu-v3.mp4): Pasta im Parmesanlaib, Flamme im Ofen, Mitarbeiterin reicht Pizza in die Kamera, Antipasti-Buffet, Trüffel-Pasta, Gäste am Buffet, Brautpaar am Buffet; Texte eingebrannt, Musik im Video | ja, Gäste, Brautpaar und Team | ja: von Damian am 16.11.2026 abgenommen ("Top"), Erlaubnis der gezeigten Personen liegt laut Damian vor ("Ja, wir haben die Erlaubnis der Personen."). Verwendet: Reel vom 16.11.2026. Nicht neu schneiden |
| 5841 | 944x1500 | Hochzeit, Antipasti-Buffet im Freien: oben Brautpaar und zwei Teammitglieder erkennbar, unten Basilikumtopf, Grissini im Glas, Salami- und Schinkenplatte, grüne und schwarze Oliven. Von Damian am 14.11.2026 im Chat geschickt und freigegeben ("dieses bild kannst du nehmen"); dieselbe Datei wie das Paketfoto der Landingpage | ja, Brautpaar und Team | ja, ganzes Bild verwendbar: Erlaubnis von Paar und Team liegt laut Damian vor (14.11.2026, "wir haben die erlaubnis vom paar und team"). Verwendet (Stand 14.11. spät): Ausschnitt mit Brautpaar am Buffet (y 262 bis 888) in Pakete Hochzeit Slide 2; Buffet-Ausschnitt ohne Gesichter (y 850 bis 1476) in Firmen Slide 3. Jeweils volle Breite 944 px. Dazu Entwurf 22.11.: Titel Bewertungen, Foto im Kasten 904x640 (Brautpaar und Team am Buffet, nicht hochskaliert) |
| 5842 | 1178x1500 | Pizza-Buffet unter dem Pavillon, Mitarbeiterin von hinten, Ofen | nein (von hinten) | Vorsicht: Efeugirlande am Pavillon (Verdacht Kunstpflanze), am 19.11. deshalb nicht als Titel genommen |
| 5849 | 800x1000 | Pasta im Parmesanlaib, Pasta-Karte | nein | ja (verwendet: Paket 2; Pasta Titel 02.12., im Kasten 904x640, dafür 1,13-fach vergrößert), kleine Auflösung |
| 5872 | 800x1000 | Tiramisu und Panna Cotta im Glas | nein | ja (verwendet: Paket 3), kleine Auflösung |
| 4795 | 1920x1080 | Vorspeisen auf Tellern, älter | nein | eher nein, passt nicht zum heutigen Buffet |
| 4978 | 1280x720 | Brautpaar unter Schleier | ja | nein (Gäste bzw. Stockfoto) |
| 5149 | 500x500 | Brautpaar küsst sich | ja | nein (wirkt KI-erzeugt, zu klein) |
| 5445 | 1080x1080 | Geschäftsleute mit Pizzatellern | ja | nein (wirkt KI-erzeugt) |
| 5656 | 600x800 | Brautpaar mit Pizza | ja | nein (wirkt KI-erzeugt) |
| nicht in der Mediathek | 1493x2000 | Brautpaar mit Sonnenbrillen, beide mit einem Stück Pizza, mediterrane Location, Lichterkette (gleiches Motiv wie 5656, groß). Von Damian am 15.11.2026 im Chat geschickt für eine Static-Anzeige; die zweite Datei (images/7.jpg, natürlichere Farben, weniger überschärft) ist laut Damian das Original ("bild auswechseln. das ist das orginal."), nur diese verwenden | ja, vermutlich KI-erzeugte Personen | nur als Stimmungsbild (Anzeige, Entwürfe im Scratchpad catering-ad-brautpaar), nie als echtes Siprego-Event ausgeben, kein "unser Brautpaar", kein Ortsname |
| 5893, 6163 | | Antipasti-Platte der Pizzeria mit Preis | nein | nein (Pizzeria-Angebot) |
| 2112 bis 3881 | | Bilder von 2019 (Theme-Material, Burger, Churros, Tacos) | | nein |
| 6082 bis 6144, 6191 bis 6196 | | fertige Catering-Anzeigen (Statics) | | nein, nur Ads |
| 6254 bis 6281 | 1080x1350 | Slides der Musterbeiträge vom 14.11.2026 (6271 bis 6274 geänderte Slides, 6275 bis 6281 Firmen-Variante; 6260, 6257, 6258, 6266 sind überholt) | nein | eigene Beiträge |
| 6332 bis 6355 | 1080x1350, 6336 Video 1080x1920 | Slides und Reel des Laufs vom 19.11.2026 für 22.11. bis 29.11. (Zuordnung in der Tabelle der Beiträge) | 6332 Brautpaar und Team (aus 5841), 6336 eine Mitarbeiterin | eigene Beiträge |
| 6376 bis 6399 | 1080x1350 | Slides des Laufs vom 26.11.2026 für 30.11. bis 06.12. (6376 bis 6382 Pizzen, 6383 bis 6388 Pasta, 6389 bis 6393 vegan und glutenfrei, 6394 bis 6399 Cannoli) | nein | eigene Beiträge |
| 6459 bis 6473 | 1080x1350, 6473 Video 1080x1920 | Slides und Reel des Laufs vom 03.12.2026 für 09.12. bis 13.12. (6459 bis 6464 Mindestauftragswert, 6465 bis 6472 sechs Schritte, 6473 Reel) | 6465 Brautpaar und Team (aus 5841), 6473 Brautpaar, Gäste und Mitarbeiterin (aus 6313) | eigene Beiträge |
| 6620 | Video 720x1280, 11,9 s, mit Musik | Reel "Pasta im Parmesanlaib" vom 12.08./02.10.2026, unverändert aus Instagram geladen (Repost-Entwurf 22.12.) | ja, ab 9 s Gäste in Weiß und eine Mitarbeiterin | ja, zweimal veröffentlicht (gilt laut Damian 17.12. als freigegeben). Musik der Erstveröffentlichung, Herkunft unbekannt |
| 6613 bis 6619 | 1080x1350 | Slides des Laufs vom 17.12.2026, "Was steckt in eurem Festpreis?" (6613 Titel aus 5022 über die ganze Slide, auf 1350 px Höhe skaliert, Ausschnitt bei 58 % waagrecht) | nein | eigene Beiträge |

Verwendung im Lauf 03.12.2026: 5753 als Titel über die ganze Slide (1200x1600 auf 1080x1440 verkleinert, oben bündig, unten 90 px abgeschnitten, Text oben auf dunklem Verlauf). 5841 als Titel über die ganze Slide (944x1500 auf 1080x1716, 1,14-fach vergrößert, oben bündig, Text unten auf dunklem Verlauf). Aus Video 6313 sind jetzt alle Szenen außer 4,10 bis 6,43 s und 17,73 bis 19,87 s in Reels verwendet.

Lücken im Bestand (Bild gesucht, Stand 14.11.2026): hochauflösende Hochformat-Fotos von Antipasti-Buffet, Pasta im Parmesanlaib und Dessert (vorhanden nur 800 bis 819 px breit), Pavillon mit Beleuchtung am Abend ohne Personen, gedeckter Tisch oder Stimmung für Titel-Slides, Motiv für Videoberatung.

## Bereits geplante oder veröffentlichte Beiträge

Musterlauf 14.11.2026, nach Damians Änderungen am 15.11.2026 fest eingeplant (draft false, autoPublish true), Instagram und Facebook, jeweils 19:00:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Mo 16.11.2026 19:00 | Thema 1, Pakete Hochzeit. Titel seit 14.11. spät: "Was kostet italienisches Catering für eure Hochzeit?" | Karussell, 6 Slides | 428418036 | -4351427074396372338 | 6271 (Titel v2), 6290 (Slide 2 v5, Brautpaar am Buffet aus 5841), 6291, 6292 (Paket-Slides im hohen Layout), 6264, 6265 | FEST GEPLANT (draft false), freigegeben von Damian 15.11.2026 ("passt") |
| 2 | Mi 18.11.2026 19:00 | Thema 3, Wie kalkulieren wir die Gästezahl? (Beispiel 104, 4 Kinder, 100, Mindestanzahl 90; eine Woche vorher 94 genannt, 4 nachberechnet) | Karussell, 6 Slides | 428418120 | -4601885445321831632 | 6254 bis 6256, 6272 (Slide 4 v2), 6273 (Slide 5 v2), 6259 | FEST GEPLANT (draft false), freigegeben von Damian 15.11.2026 ("passt") |
| 3 | Fr 20.11.2026 19:00 | Thema 6, Verkostung vor der Buchung (Titelfoto 6282, von Damian gewählt) | Karussell, 5 Slides | 428418192 | 8645212795312491167 | 6283 (Titel v3), 6267 bis 6270 | FEST GEPLANT (draft false), freigegeben von Damian 15.11.2026 ("passt") |
| 4 | Mo 07.12.2026 19:00 | Thema 1 Variante Firmen: "Was kostet italienisches Catering für euer Firmenevent?", vier Pakete netto laut Firmen-Seite | Karussell, 7 Slides | 428418280 | -6949295604068892181 | 6275, 6293, 6294 (Slide 3 v4, Buffet-Ausschnitt aus 5841 ohne Gesichter), 6295, 6296, 6280, 6281 | FEST GEPLANT (draft false), freigegeben von Damian 15.11.2026 ("passt") |
| 5 | Mo 16.11.2026 11:02 | Reel "Hochzeit oder Event in Bayern & BaWü?" (Video der Catering-Anzeige, 19,2 s, Texte und Musik im Video; Cover bei 1,0 s, Pasta im Parmesanlaib mit Hook-Karte). Auf Damians Auftrag vom 16.11.2026 sofort fest gepostet, wird vom Ads-Agenten beworben | Reel 1080x1920, Instagram und Facebook | 429816539 | 5401625533804792304 | 6314 (Video) | VERÖFFENTLICHT 16.11.2026 11:02. Instagram https://www.instagram.com/reel/DfzGbNxjBUL/ (Shortcode DfzGbNxjBUL), Facebook https://facebook.com/reel/937482995969296 (ID 937482995969296) |

Lauf 19.11.2026 (KW48 plus So 22.11.), am 19.11.2026 nach Damians Freigabe ("Sonst passt.") fest eingeplant (draft false, autoPublish true), Instagram und Facebook, jeweils 19:00:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 6 | So 22.11.2026 19:00 | Thema 17, "Was sagen Brautpaare über unser Catering?" (drei Google-Bewertungen von der Landingpage: Evi, Laura, Carl; Titelfoto 5841 im Kasten) | Karussell, 5 Slides | 433884475 | 4704576834787427922 | 6332, 6337 bis 6340 | FEST GEPLANT (draft false), freigegeben von Damian 19.11.2026 ("Sonst passt.") |
| 7 | Mo 23.11.2026 19:00 | Thema 2 und 7, "Was braucht ihr vor Ort für euer Catering?" (4 × 4 m, mit Pasta plus ca. 2 × 2 m; Strom nach Damian: 1 × 230 V, mit Pasta zusätzlich 2 × 230 V oder 1 × 400 V, Gas bringen wir mit; kein Wasser; Zufahrt, Untergrund; bei Regen 2 Tische à 2,20 m innen; Titelfoto 5753) | Karussell, 7 Slides | 433884611 | -4021476797612210463 | 6333, 6341 bis 6346 | FEST GEPLANT (draft false), freigegeben von Damian 19.11.2026 ("Sonst passt.") |
| 8 | Mi 25.11.2026 19:00 | Stimmung: Reel "Bruschetta, Antipasti, Pizza, Trüffelpasta", Ausschnitt 6,43 bis 15,23 s aus Video 6313 (ohne Text, Originalton mit Ein- und Ausblendung, 8,8 s, Cover bei 7,4 s: Trüffel über Pasta) | Reel 1080x1920 | 433884674 | 2200595672103734380 | 6336 | FEST GEPLANT (draft false), freigegeben von Damian 19.11.2026 ("Sonst passt.") |
| 9 | Fr 27.11.2026 19:00 | Thema 4, "Wie könnt ihr bei eurem Catering sparen?" (5 % bei Vollzahlung, nur bei Festen in mehr als 6 Monaten; Beispiel 100 Gäste mal 75 € = 7.500 €, Rabatt 375 €, zu zahlen 7.125 €, ohne Anfahrt; Titel typografisch) | Karussell, 5 Slides | 433884796 | -5237554676097466228 | 6334, 6347 bis 6350 | FEST GEPLANT (draft false), freigegeben von Damian 19.11.2026 ("Sonst passt.") |
| 10 | So 29.11.2026 19:00 | Ablauf am Eventtag, "Wie läuft der Eventtag mit uns ab?" (Aufbau ca. 2 Stunden vorher, Buffetzeit 2 bis 4 Stunden, Abbau ca. 1 Stunde, Reste frisch verpackt; Titelfoto 5068) | Karussell, 6 Slides | 433884899 | -5523402093647607045 | 6335, 6351 bis 6355 | FEST GEPLANT (draft false), freigegeben von Damian 19.11.2026 ("Sonst passt.") |

Lauf 26.11.2026 (KW49, Mo 30.11. bis So 06.12.), am 26.11.2026 nach Damians Freigabe ("Ja" auf die Freigabe-Frage, A = alle vier) fest eingeplant (draft false, autoPublish true), Instagram und Facebook, jeweils 19:00:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 11 | Mo 30.11.2026 19:00 | Thema 11, "Welche Pizzen gibt es bei eurem Catering?" (5 aus 22, acht beliebte Pizzen mit Zutaten, 14 Klassiker mit Namen, Änderungen bis eine Woche vorher, Sonderwünsche am Ofen; Titelfoto Ausschnitt aus 5020) | Karussell, 7 Slides | 442856987 | -7974700382106333293 | 6376 bis 6382 | FEST GEPLANT (draft false), freigegeben von Damian 26.11.2026 ("Ja") |
| 12 | Mi 02.12.2026 19:00 | Thema 13, "Kennt ihr schon unsere Pasta aus dem Parmesanlaib?" (Fettuccine al Tartufo, Pasta al Limone, beide inklusive, Pakete 95 € und 115 €, Bambus-Pastateller und Schälchen inklusive, zusätzlich ca. 2 × 2 m; Titelfoto 5849 im Kasten) | Karussell, 6 Slides | 442857113 | -8465074948557421173 | 6383 bis 6388 | FEST GEPLANT (draft false), freigegeben von Damian 26.11.2026 ("Ja") |
| 13 | Fr 04.12.2026 19:00 | Thema 15, "Was ist mit veganen und glutenfreien Gästen?" (glutenfreier Teig auf separatem Blech ohne Mehlkontakt, ohne Aufpreis; veganer Käse 4 € pro Person; Antipasti auf Wunsch komplett vegetarisch; Titel typografisch) | Karussell, 5 Slides | 442857185 | -5558822185511138573 | 6389 bis 6393 | FEST GEPLANT (draft false), freigegeben von Damian 26.11.2026 ("Ja") |
| 14 | So 06.12.2026 19:00 | Thema 14, "Kennt ihr schon unseren Cannoli Concierge?" (mobile Station, frisch gefüllt, drei Füllungen, Dessert-Option im Paket zu 115 €, bis 500+ Personen; Titelfoto 5271 im Kasten) | Karussell, 6 Slides | 442857297 | 2989771399466995364 | 6394 bis 6399 | FEST GEPLANT (draft false), freigegeben von Damian 26.11.2026 ("Ja") |

Lauf 03.12.2026 (KW50, Mo 07.12. bis So 13.12.), ENTWÜRFE (draft true, autoPublish true), Instagram und Facebook, jeweils 19:00. Montag 07.12. ist mit Beitrag 4 (Firmen, 428418280, fest geplant) belegt:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 15 | Mi 09.12.2026 19:00 | Stimmung: Reel "Pasta aus dem Parmesanlaib, Feuer, Buffet" aus Video 6313, fünf Szenen neu gereiht (Pasta 1,33 bis 3,07 s, Flamme 0 bis 1,33 s, Brautpaar am Buffet 15,23 bis 17,73 s, Gäste 3,07 bis 4,10 s, Pasta-Station 19,87 s bis Ende), voller Ausschnitt ohne Zoom, Originalton der ersten 8,75 s, Cover bei 0,9 s (Pasta im Parmesanlaib) | Reel 1080x1920, 8,75 s | 452127186 | 6740498053171858148 | 6473 | ENTWURF, wartet auf Damians Freigabe |
| 16 | Fr 11.12.2026 19:00 | Thema 22, "Gibt es bei uns eine Mindestgästezahl?" (nein, Mindestauftragswert 4.500 € Mai bis September, 3.500 € Oktober bis April, inkl. MwSt., ohne Anfahrt; Beispiel 50 Gäste mal 95 € = 4.750 €, im Juli erreicht; Konfigurator schlägt bei kleineren Gesellschaften das Paket für denselben Betrag vor; Titelfoto 5753 über die ganze Slide) | Karussell, 6 Slides | 452127287 | 5580007559383895989 | 6459 bis 6464 | ENTWURF, wartet auf Damians Freigabe |
| 17 | So 13.12.2026 19:00 | Thema 9, "Wie bucht ihr euer Catering für 2027?" (sechs Schritte wörtlich nach der Landingpage, ohne die Minutenangabe in Schritt 1 und ohne Geschirr in Schritt 6; Titelfoto 5841 über die ganze Slide) | Karussell, 8 Slides | 452127401 | 2134354448298821352 | 6465 bis 6472 | ENTWURF, wartet auf Damians Freigabe |

Lauf 10.12.2026 (KW51, Mo 14.12. bis So 20.12.), ENTWÜRFE (draft true, autoPublish true), Instagram und Facebook, jeweils 19:00. Die Freigabe-Frage für KW50 blieb ohne Antwort, die drei Entwürfe vom 03.12. sind nicht rausgegangen und wurden nach dem Faktencheck vom 10.12. auf KW51 verschoben (gleiche uuid, neue IDs). Die Zeilen 15 bis 17 oben sind damit überholt:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 15 | Mi 16.12.2026 19:00 | Reel "Pasta aus dem Parmesanlaib, Feuer, Buffet" (unverändert, 8,75 s, Cover bei 0,9 s). Zeigt erkennbar Brautpaar, Gäste und eine Mitarbeiterin aus Video 6313; am Pavillon ist eine Efeugirlande zu sehen | Reel 1080x1920 | 461994400 | 6740498053171858148 | 6473 | ENTWURF, Damian muss die gezeigten Personen ausdrücklich freigeben |
| 16 | Fr 18.12.2026 19:00 | Thema 22, "Gibt es bei uns eine Mindestgästezahl?" (Slides unverändert, alle Zahlen am 10.12. auf der Seite und im Konfigurator bestätigt; Caption jetzt "für ein Fest an einem Samstag im Juli", weil Montag bis Mittwoch im Konfigurator 10 % günstiger ist) | Karussell, 6 Slides | 461994426 | 5580007559383895989 | 6459 bis 6464 | ENTWURF, wartet auf Damians Freigabe |
| 17 | So 20.12.2026 19:00 | Thema 9, "Wie bucht ihr euer Catering für 2027?" (Slides und Caption unverändert, sechs Schritte am 10.12. wörtlich auf der Seite bestätigt) | Karussell, 8 Slides | 461994457 | 2134354448298821352 | 6465 bis 6472 | ENTWURF, wartet auf Damians Freigabe |

Lauf 17.12.2026 (KW52, Mo 21.12. bis So 27.12., Weihnachtswoche), ENTWÜRFE (draft true, autoPublish true), Instagram und Facebook, jeweils 19:00. Die KW51-Entwürfe hat Damian bis zur Frist 15.12. 12:00 nicht freigegeben, nichts davon ist rausgegangen; Zeilen 16 und 17 wurden auf KW52 verschoben (gleiche uuid, neue IDs), Zeile 15 (Reel) bleibt unverändert als Entwurf am 16.12. stehen. Empfehlung: drei Beiträge, keiner an Heiligabend und den Feiertagen 24. bis 26.12.:

| Nr. | Termin | Thema | Format | Metricool-ID | uuid | Mediathek | Stand |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 15 | (Mi 16.12.2026 19:00, abgelaufen) | Reel "Pasta aus dem Parmesanlaib, Feuer, Buffet", erkennbar Brautpaar, Gäste, eine Mitarbeiterin | Reel 1080x1920 | 461994400 | 6740498053171858148 | 6473 | ENTWURF, nicht verschoben; nur mit Damians ausdrücklicher Freigabe der gezeigten Personen neu terminieren |
| 16 | Mo 21.12.2026 19:00 | Thema 22, "Gibt es bei uns eine Mindestgästezahl?" (Slides und Caption unverändert, Zahlen am 17.12. per curl auf der Seite bestätigt) | Karussell, 6 Slides | 472469347 (vorher 472391388) | 5580007559383895989 | 6459 bis 6464 | FEST GEPLANT (draft false), freigegeben von Damian 17.12.2026 ("Catering KW52 frei") |
| 18 | Mi 23.12.2026 19:00 | Thema 10, "Was steckt in eurem Festpreis?" (drei Pakete 75 / 95 / 115 € inkl. MwSt.; bis zu 2 Pizzen à 26 cm pro Person; Steinofen mit Live-Cooking, 5 aus 22, Pizzabrot, Mitternachtssnack; betreutes Buffet mit Service-Team, Pavillon und Beleuchtung, Auf- und Abbau, Anfahrt bis 25 km; nicht drin: Teller und Besteck auf Anfrage über Verleihpartner, Anfahrt über 25 km; alles wörtlich nach /pizza-catering/ vom 17.12.; Titelfoto 5022 über die ganze Slide, Text oben) | Karussell, 7 Slides | 472470050 (vorher 472391855) | -2367135758128231370 | 6613 bis 6619 | FEST GEPLANT (draft false), freigegeben von Damian 17.12.2026 ("Catering KW52 frei") |
| 17 | So 27.12.2026 19:00 | Thema 9, "Wie bucht ihr euer Catering für 2027?" (Slides unverändert; Caption beginnt jetzt mit "Frisch verlobt oder schon mitten in der Planung für 2027?", Rest unverändert) | Karussell, 8 Slides | 472470080 (vorher 472391834) | 2134354448298821352 | 6465 bis 6472 | FEST GEPLANT (draft false), freigegeben von Damian 17.12.2026 ("Catering KW52 frei") |
| 19 | Di 22.12.2026 19:00 | Repost Reel "Pasta im Parmesanlaib" (erschienen 12.08.2026 Db8jHTplLcF und 02.10.2026 Dd_x0EUFFWe, Reichweite 3.063 und 2.025, bester Catering-Reel). Datei unverändert aus Instagram (720x1280, 11,9 s, Schriftzug "PASTA im Parmesanlaib", Musik der Erstveröffentlichung, Herkunft unbekannt). 0 bis 8,9 s nur Pasta und Hände, 9 bis 12 s Gäste in Weiß erkennbar und eine Mitarbeiterin, Efeugirlande am Pavillon. Cover bei 1,0 s. Neue Caption: "Pasta im Parmesanlaib, live geschwenkt." | Reel, Instagram und Facebook | 472470035 (vorher 472466464) | -2185270858762269170 | 6620 | FEST GEPLANT (draft false), freigegeben von Damian 17.12.2026 ("Catering KW52 frei") |
| 20 | Sa 26.12.2026 19:00 | Repost Reel Nr. 8 vom 25.11. "Bruschetta, Antipasti, Pizza, Trüffelpasta" (8,8 s, Originalton, Cover bei 7,4 s wie beim ersten Mal; eine Mitarbeiterin erkennbar; glänzende Blätter an der Wurstplatte bei 1 bis 3 s, Verdacht Kunstpflanze). Neue Caption: "Was erwartet eure Gäste an unserem Buffet?" | Reel, Instagram und Facebook | 472470067 (vorher 472466484) | 7333103005100296792 | 6336 | FEST GEPLANT (draft false), freigegeben von Damian 17.12.2026 ("Catering KW52 frei") |

Freigabe 17.12.2026 (Damian über Manager, wörtlich: "Catering KW52 frei"): alle fünf Beiträge der KW52 (Nr. 16 bis 20) fest eingeplant, nur draft auf false gesetzt (autoPublish true), Inhalt, Medien, Caption, Alt-Texte, Cover, Termin und Kanäle unverändert; zurückgelesen, alle fünf draft false. Reel Nr. 15 (461994400) bleibt Entwurf.

Reels ergänzt am 17.12.2026 auf Damians Wunsch ("bei catering insta bitte auch videos posten. gerne auch ältere reposten"): KW52 hat damit fünf Beiträge, je Tag höchstens einer, nichts am 24. und 25.12. Reihenfolge Mo Karussell, Di Reel, Mi Karussell, Sa Reel, So Karussell. Geprüft und NICHT genommen (Texte im Video veraltet): 28.04.2026 DXsX7-PjOWS (Reichweite 4.902; "Echte Pizza Napoletana", "3-Gänge inkl. Cannoli ab 95 €"), 19.04.2026 DXUtAHCjaZV (3.391; Napoletana, "Ab 95 €/Person", "2026/2027 fast ausgebucht", Brautpaar am Anfang wirkt KI-erzeugt), 03.12.2025 DRy3080jYV3 (3.504; "90 % der Hochzeiten bereuen", "3-Gänge-Menü nur 75 €"), 14.09.2026 DdQ4dYmt09E (2.884; "Pizza Napoletana", "Ab 50 Gästen"), 23.06.2026 DZ7YrvvNdJE (2.707; "Jetzt für 2026/2027 anfragen", Kind im Bild), 30.09.2026 Dd6uP21DtnF (2.036; nur Gäste mit Handys in Nahaufnahme, Spruchtext). Reel 16.11. (6314, 654) nicht genommen, weil er seit 16.11. als Catering-Anzeige läuft und mit derselben Pasta-Szene beginnt wie Nr. 19. Ältere Reels lädt der Meta-Connector (ads_get_ig_media, Konto 301514571034752, Instagram 17841466926290824) mit media_url, Auflösung nur 720x1280.

Zahlen Reels Instagram (Metricool, Abruf 17.12.2026, organisch; Reichweite / Aufrufe / Likes / gespeichert / geteilt / in den ersten 3 s weitergewischt): 25.11. Buffet (6336) 557 / 774 / 6 / 3 / 3 / 75 %; 16.11. Anzeigenvideo (6314) 654 / 869 / 7 / 2 / 2 / 72 %; 26.10. 996 / 1.349; 21.10. 1.292 / 1.886; 08.10. 956 / 1.215; 02.10. Parmesan 2.025 / 2.565 / 22 / 3 / 6 / 54 %; 30.09. 2.036 / 2.761; 14.09. 2.884 / 3.842; 12.08. Parmesan 3.063 / 3.947; 23.06. 2.707 / 3.686; 28.04. 4.902 / 6.740; 19.04. 3.391 / 4.555; 08.12.2025 3.521 / 4.116; 03.12.2025 3.504 / 4.672. Lehre: Reels erreichen ein Vielfaches der Karussells (seit 30.11. 190 bis 424).

Zahlen Instagram (Metricool, Abruf 17.12.2026 morgens, Konto, 10.12. bis 16.12.; kein eigener Beitrag seit 07.12.): Aufrufe 23.659, Reichweite je Tag 1.770 bis 2.369 (vermutlich überwiegend aus den Catering-Anzeigen), interagierende Konten 85, Follower 3.364 auf 3.361 (plus 8, minus 12). Feed-Beiträge organisch, Stand 17.12. (Reichweite / Aufrufe / Likes / gespeichert / geteilt): Firmen 07.12. 350 / 899 / 3 / 2 / 6; Cannoli 06.12. 301 / 681 / 2 / 0; vegan und glutenfrei 04.12. 252 / 619 / 2 / 0; Pasta 02.12. 334 / 740 / 2 / 0 / 2; Eventtag 29.11. 411 / 1.039 / 3 / 1 / 2; Sparen 27.11. 424 / 1.007 / 3 / 1 / 1. Facebook (10.12. bis 16.12.): 155 Follower unverändert, 12.994 Aufrufe von Seiteninhalten, 12 Seitenaufrufe, kein Beitrag.

Zahlen Instagram (Metricool, Abruf 10.12.2026 morgens, organisch; Reichweite, Aufrufe, Likes, gespeichert, geteilt): Sparen 27.11. 401 / 964 / 3 / 1 / 1; Eventtag 29.11. 380 / 989 / 2 / 1 / 2; Pizzen 30.11. 240 / 614 / 0 / 2 / 0; Pasta 02.12. 272 / 624 / 2 / 0 / 2; vegan und glutenfrei 04.12. 190 / 486 / 2 / 0 / 0; Cannoli 06.12. 221 / 537 / 1 / 0 / 0; Firmen 07.12. (nach rund 2,5 Tagen) 195 / 528 / 1 / 1 / 3. Kein Kommentar, kein neuer Follower aus einem Beitrag. Follower 3.362 (26.11.) auf 3.367 (09.12.), plus 5 in 14 Tagen (in den 14 Tagen davor plus 14). Facebook: Metricool meldet für alle sieben Beiträge 0 organische Reichweite. Lehre: Seit dem 30.11. liegen alle Karussells bei 190 bis 270 Reichweite, Preis- und Rechenthemen (Sparen 401, Eventtag 380) weiter vorn, Produkt-Slides hinten. Vom 08.12. bis 13.12. lief kein Beitrag.

Zahlen Instagram (Metricool, Abruf 03.12.2026 morgens, organisch; Reichweite, Aufrufe, gespeichert, geteilt): Karussells Pakete 16.11. 1.033 / 2.926 / 17 / 15; Gästezahl 18.11. 656 / 1.847 / 6 / 2; Verkostung 20.11. 312 / 807 / 0 / 0; Bewertungen 22.11. 278 / 670 / 0 / 1; Vor Ort 23.11. 263 / 705 / 2 / 0; Sparen 27.11. 335 / 836 / 1 / 1; Eventtag 29.11. 316 / 829 / 0 / 2; Pizzen 30.11. 181 / 473 / 2 / 0; Pasta 02.12. (nach rund 14 Stunden) 115 / 239 / 0 / 2. Reels: 16.11. 645 / 858 / 2 / 2; 25.11. 480 / 682 / 3 / 1 (in den ersten 3 Sekunden weitergewischt: 72 % bzw. 77 %). Lehre: Seit dem 20.11. liegen die Karussells bei 260 bis 340 Reichweite, der Reel vom 25.11. mit 480 darüber. Preis- und Rechenthemen (Pakete, Gästezahl, Sparen) liegen vor reinen Produkt-Slides ("Kennt ihr schon ..."). Deshalb ab KW50: je Woche ein Reel, je Woche ein Preis- oder Rechenthema, Titel-Slide mit Foto über die ganze Slide statt Foto im Kasten.

Erste Zahlen Instagram (Metricool, Abruf 26.11.2026 morgens, organisch): Pakete Hochzeit 16.11. Reichweite 992, Aufrufe 2.837, 16 Likes, 17 gespeichert, 15 geteilt. Gästezahl 18.11. Reichweite 595, Aufrufe 1.683, 6 gespeichert. Verkostung 20.11. Reichweite 244. Bewertungen 22.11. Reichweite 209. Vor Ort 23.11. Reichweite 187, 1 gespeichert. Reel 16.11. Reichweite 605, Aufrufe 812. Reel 25.11. (nach rund 13 Stunden) Reichweite 307, Aufrufe 420. Lehre: Preise und Rechenbeispiele werden am häufigsten gespeichert und geteilt.

Hinweis: Nach jedem updateScheduledPost ändert sich die Metricool-ID, die uuid bleibt.

## Notizen von Damian
- 17.12.2026 (über Manager, wörtlich): "bei catering insta bitte auch videos posten. gerne auch ältere reposten". Ab sofort enthält jeder Wochenplan neben Karussells auch Reels; bereits veröffentlichte Catering-Reels (z. B. Nr. 5 vom 16.11., Nr. 8 vom 25.11.) dürfen erneut gepostet werden, mit neuer Caption und frühestens 3 Wochen nach dem letzten Erscheinen. Ein Reel, das schon veröffentlicht war, gilt für die darin gezeigten Personen als freigegeben; ein noch nie veröffentlichtes Video mit erkennbaren Gästen braucht weiter Damians ausdrückliche Freigabe. Freigabe-Phase bleibt: alles als Entwurf.

- 14.11.2026 (über Manager): Auftrag wie oben. Fehlende Bilder liefert Damian über ChatGPT nach Prompt.
- 14.11.2026 spät (über Manager, zu den Musterkarussells): Titel-Slide als Frage, "Was kostet Italienisches Catering für eure Hochzeit?", ein paar Wochen später Variante "Was kostet Italienisches Catering für euer Firmenevent?". Lehre: Titel-Slides als Frage der Zielgruppe formulieren, je Zielgruppe (Hochzeit, Firma) eine eigene Variante.
- 14.11.2026 spät, zweite Antwort: Für die Verkostung will Damian das erste Bild aus dem eigenen Instagram-Beitrag DAMH8ZZomrf ("nimm dieses bild"), Mediathek 6282. Lehre: Bei Antipasti und Verkostung das Gesamtbild mit allen drei Brettern zeigen, nicht nur einen engen Ausschnitt; eigene Instagram-Beiträge von siprego.catering sind eine Bildquelle.
- 14.11.2026 spät, vierte Antwort: Foto vom Antipasti-Buffet mit Brautpaar geschickt (Mediathek 5841), "dieses bild kannst du nehmen." und "wir haben die erlaubnis vom paar und team." Damit ist 5841 ganz verwendbar.
- 15.11.2026 (über Manager): Zur Wahl A oder B bei Pakete Hochzeit Slide 2: "B." (Brautpaar am Buffet). Zur festen Einplanung der vier Beiträge (Mo 16.11., Mi 18.11., Fr 20.11., Mo 07.12., jeweils 19:00): "passt". Die Freigabe-Phase für weitere Beiträge gilt weiter (alles zuerst als Entwurf).
- 26.11.2026 (über Manager, auf die Freigabe-Frage zu den vier Karussells für 30.11. bis 06.12.): "Ja" (A = alle vier fest einplanen). Die Freigabe-Phase für weitere Beiträge gilt weiter. Offen bleibt die Frage zum veganen Käse ("4 € pro Person", Wortlaut der Landingpage).
- 19.11.2026 (über Manager, auf die Vorlage der fünf Beiträge für 22.11. bis 29.11.): "Ungeschnitten früher posten. Sonst passt." Der erste Satz betrifft die Pizzeria, "Sonst passt" gibt die fünf Catering-Beiträge frei. Die Freigabe-Phase für weitere Beiträge gilt weiter.
- 16.11.2026 (über Manager): "Zu den catering ads: poste das neue Video als reel und bewirb es anschließend". Freigabe nur für diesen einen Reel (Mediathek 6314), sofort fest gepostet. Die Freigabe-Phase für alle anderen Beiträge gilt weiter.
- 14.11.2026 spät, fünfte Antwort, zum flachen Ausschnitt 904x384 aus 5841: "schlechter ausschnitt". Lehre: Paket-Slides mit hohem Bildkasten (904x600), Name links und Preis rechts darunter, zwei Zeilen; Fotos als Bild wirken lassen, keine engen Streifen aus Hochformat-Fotos.
- 14.11.2026 spät, dritte Antwort: "zu 1. slide 2 - anders bild nehmen. man sieht dass es eine plastipflanze ist" (Foto 5268). Lehre: Vor jeder Verwendung prüfen, ob künstliche Pflanzen oder Deko im Bild sind; solche Fotos nicht nehmen. Verdacht auch bei 5266, 5269, 5270 (Zitronenzweige, Grün auf dem Buffet) und bei den Efeuranken am Pavillon (5020, 5021, 5066, 5067, 5023, 5069).
- 14.11.2026 spät: Titelfoto der Verkostung (5062, Antipasti-Brett in der Pizzeria) "bild ist scheiße. nimm ein anderes." Lehre: Handyfotos aus der Pizzeria (5060, 5061, 5062) nicht als Titelbild. Für Titel nur die professionellen Aufnahmen (5022, 5068, 5020, 5066, 5021, 5067, 5753).
