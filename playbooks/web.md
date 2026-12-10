# Playbook Web (siprego.de)

Stand: 08.12.2026 (angelegt vom Manager auf Damians Auftrag: "richte den web dev / web design agenten auf und ziehe die lokale sitzung [SIPREGO CATERING KONFIGURATOR 1.5 - 2026-09] in die cloud um damit ich von überall, die seite verändern kann.")

Dieses Repo ist öffentlich. Hier steht nur Unkritisches. Alles Technische und Sicherheitsrelevante (Server, Pfade, Regeln, Vorfälle, Auslieferung im Detail) gehört in das private Repo `damianrofficial/siprego-website`, Ordner `docs/`.

## Zuständigkeit

- Agent `web` (Datei `.claude/agents/web.md`), Modi PRUEFUNG, ENTWURF, AENDERUNG, AUSROLLEN. Nur der Manager ruft ihn auf.
- Code der Website: privates Repo `damianrofficial/siprego-website` (am 08.12.2026 noch leer, wartet auf die Übergabe der lokalen Sitzung). In der Cloud-Sitzung liegt es unter `/home/user/siprego-website`.
- Bisher gepflegt von der lokalen Claude-Code-Sitzung "[SIPREGO CATERING KONFIGURATOR 1.5 - 2026-09]" auf Damians PC (Projektordner `siprego-konfigurator`). Sie hat Zugang zum Server, die Cloud nicht.
- Inhalte im WordPress-Backend (Seiten im Editor, Plugins, Benutzer) ändert weiter Damian oder die lokale Sitzung, bis dafür ein Weg aus der Cloud eingerichtet ist.

## Seiten

| Seite | Zweck | Hinweis |
| --- | --- | --- |
| https://siprego.de/ | Pizzeria, Link in den orderu-Shop | Shop selbst läuft bei orderu, nicht in WordPress |
| https://siprego.de/pizza-catering/ | Landingpage Hochzeiten und private Feiern, Konfigurator, Anfrageformular | Ziel der Meta- und Google-Anzeigen Catering |
| https://siprego.de/firmen-catering/ | Landingpage Firmen, Konfigurator | Ziel von Anzeigen und Social Catering |
| https://siprego.de/datenschutzerklaerung/ | Datenschutz | `/datenschutz/` leitet seit 08.12.2026 hierher um |
| https://siprego.de/impressum/ | Impressum | |

Weitere Seiten laut lokaler Sitzung (08.12.2026): Jobs, Firmenbestellung, Teigrechner (mit PIN). Genaue Adressen stehen nach der Übergabe im privaten Repo.

Technik, soweit von außen sichtbar: WordPress, Cache-Plugin WP Rocket, Yoast SEO, Formulare über Fluent Forms (Anfragen gehen ins Google Sheet "Siprego Catering Anfragen" und über Zapier als Offline-Conversion an Meta, siehe playbooks/ads.md).

## Aufbau, von außen gesehen (Web-Agent, 08.12.2026)

- Catering-Konfigurator: eigene React-Anwendung (React 18), kein eingebettetes Fremdformular. Einhängepunkt `#siprego-wizard-root` im Abschnitt `#anfragen`, Dateien im Mediathek-Ordner `uploads/siprego/`: `siprego-wizard-v7.min.js` (Stand 08.12.: `?v=19`, intern v7.0.0), `siprego-konfigurator-v7.min.css`, dazu `siprego-landing.min.css` (`?v=13`) für die Landingpage. Nach einer Änderung muss die Versionsnummer in der Adresse hochgezählt werden, sonst liefert der Cache die alte Datei.
- 5 Schritte: Anlass, Gäste, Termin und Ort, Paket, dann der Abschluss (Schritte 4 und 5 am 08.12. nicht geöffnet). Die Anfrage ist der letzte Schritt des Konfigurators, ein separates Formular steht nicht auf der Seite. Versand an Fluent Forms, danach Weiterleitung auf `/danke-catering/` bzw. `/danke-firmencatering/`.
- Beide Catering-Seiten nutzen denselben Konfigurator. Pizza-Catering: Ansprache "ihr", Preise inkl. MwSt., Anfahrt ab 25 km. Firmen-Catering: Ansprache "Sie", Preise netto zzgl. 7 % MwSt., Anfahrt ab 60 km (Wortlaut der Seite).
- Kopf und Fuß aller Seiten: eigene Datei `uploads/siprego/kopf-fuss/kopf-fuss-<Zeitstempel>.js` plus CSS (Stand 08.12.2026 11:49). Darunter liegt weiter das gekaufte Theme, die sichtbaren Inhalte kommen aus den eigenen Dateien.
- Schriften: Catering-Seiten Fraunces und Karla (Fraunces von Google Fonts, Karla lokal), Kopf und Fuß Figtree, Startseite Bricolage Grotesque und Figtree. Passt zur CI in playbooks/social-catering.md.
- Bilder werden erst beim Scrollen nachgeladen (Lazy Load von WP Rocket). Bildschirmfotos der ganzen Seite deshalb erst nach echtem Scrollen mit dem Mausrad aufnehmen, sonst bleiben Flächen leer. Elemente mit Höhe in Bildschirmhöhe (Hero der Startseite) wirken im Ganzseitenfoto gestreckt, das ist kein Fehler der Seite.
- Messung: Google Tag Manager lädt CookieScript (Einwilligung), Google Analytics, Google Ads, Meta Pixel und TikTok Pixel. Neu am 08.12.2026: Messpixel für ChatGPT Ads (im Seitenkopf als `sip-oai-pixel`, misst nur mit Einwilligung "Marketing", steht in der Datenschutzerklärung Stand Dezember 2026). Bekannte fremde Quellen damit: googletagmanager.com, cookie-script.com, Google (Analytics, Ads), facebook.net, tiktok.com, openai.com, orderu.shop, calendly.com (nur als Link).
- Die Cookie-Einwilligung lässt sich aus der Cloud NICHT prüfen: Der Container steht außerhalb der EU, CookieScript zeigt dort kein Banner und gibt alles frei. Ob das Banner erscheint und vor der Zustimmung nichts misst, kann nur jemand mit deutschem Anschluss sehen (Damian, privates Fenster).

## Prüfung von außen

- `bash scripts/web_check.sh`: Seiten mit und ohne Cache, Schnittstelle, Formular-Endpunkt (leerer Aufruf, legt nichts an), Login-Seite, fremde Skripte, Shop. Ändert nichts. Erster Lauf 08.12.2026 20:30: alles OK.
- Der Manager lässt das Skript in jedem Morgenlauf mitlaufen (manager/ablauf.md, Stichproben). Bei FEHLER: WARNUNG an Damian in der ersten Zeile des Berichts, Uploads der Agenten sperren (playbooks/social.md), Agent `web` im Modus PRUEFUNG aufrufen.
- Eine echte Testanfrage über das Formular schickt nur Damian.

## Übergabe der lokalen Sitzung (ERHALTEN 08.12.2026 20:40, vom Manager geprüft 09.12.2026 08:35)

- Der Code liegt im privaten Repo `damianrofficial/siprego-website`, Branch main (166 Dateien, rund 5 MB): Konfigurator (React 18, esbuild) in `src/`, `test/`, `dist/`; alle selbst gebauten Seiten und Plugins in `wordpress/`; Entwurf für das Ausrollen in `server/` und `ausrollen.txt`.
- Dort zuerst lesen: `CLAUDE.md` (Arbeitsregeln, feste Regeln), `docs/UEBERGABE.md` (Zuordnung, Bauen, Serverwissen, Vorfälle, offene Punkte, nicht anfassen), `docs/BERICHT-AN-MANAGER.md`, `DEPLOY.md`, `BRIEFING.md`.
- In der Cloud geprüft (Node 22): `npm ci`, `npm run build` und `npm test` laufen durch, alle 7 Testdateien bestanden. Der Build ändert `dist/siprego-wizard-v7.min.js` auch ohne Quelländerung leicht; `dist/` deshalb nur committen, wenn `src/` geändert wurde.
- Keine Geheimnisse im Repo gefunden (eigene Suche des Managers nach Schlüsseln und Passwörtern ohne Treffer).
- Vorschau der lokalen Sitzung: Test-Seite oder Schalter in der Adresse; live erst, wenn Damian "live" schreibt. Das deckt sich mit den Regeln des Web-Agenten.

## Auslieferung (Stand 09.12.2026: vorbereitet, in Plesk noch NICHT eingerichtet)

- Empfehlung der lokalen Sitzung und des Managers: Plesk-Git. Der Server holt sich das Repo selbst (nur lesender Deploy-Schlüssel, den Plesk erzeugt) und führt danach ein vorbereitetes Skript aus. Ausgelöst wird ein Lauf durch eine Zeile in `ausrollen.txt` (Auftrags-ID, Bereich, Modus trocken, vorschau oder live). Bereiche: konfigurator, jobs, firmenbestellung, kopf-fuss. Startseite, Rechtstexte, Sicherheits-Plugins und Server-Regeln bleiben Handarbeit der lokalen Sitzung.
- Einrichten muss Damian in Plesk und GitHub (sieben Schritte, wörtlich in `docs/UEBERGABE.md`, Abschnitt 6, im privaten Repo). Danach ein Testauftrag im Modus trocken.
- Alte Notizen dazu:

- Der Cloud-Container hat kein SSH und kein SFTP (Port 22 nach außen ist zu, Schlüssel lassen sich in der Cloud nicht hinterlegen). Die lokale Sitzung liefert bisher per SSH vom PC aus.
- Geplant ist ein Weg über GitHub: Der Agent ändert den Code im privaten Repo, der Server holt sich den Stand (Plesk-Git mit nur lesendem Deploy-Schlüssel und Webhook) oder ein GitHub-Actions-Workflow kopiert ihn hin. Was zur Ordnerstruktur passt, beurteilt die lokale Sitzung in der Übergabe. Empfehlung Manager: Plesk-Git, weil dabei kein Schlüssel für den Server den PC verlässt.
- Bis das steht, kann der Agent prüfen (PRUEFUNG), entwerfen (ENTWURF) und nach der Übergabe im Repo bauen (AENDERUNG), aber nicht ausrollen. Ausrollen macht bis dahin die lokale Sitzung.

## Regeln (Kurzfassung, ausführlich in der Agent-Datei)

- Nichts geht ohne Damians Freigabe live. Vorschau als Bildschirmfotos Desktop und Handy, vorher und nachher.
- Eine Änderung auf einmal, jede einzeln rückholbar.
- Design der Catering-Seiten: CI in playbooks/social-catering.md. Fakten nur aus Playbooks, Shop, bestehendem Seiteninhalt.
- Rechtstexte, Cookie-Einwilligung und Tracking nur auf ausdrücklichen Auftrag.
- Cache nie leeren, solange WordPress nicht nachweislich arbeitet.
- Nicht Freitag bis Sonntag abends ausrollen.

## Verlauf

- 02.12.2026: Sicherheitsvorfall auf siprego.de, von Damian am selben Tag als beseitigt gemeldet. Details nicht hier.
- 08.12.2026, etwa 02:40 bis 11:50: WordPress antwortete auf alle nicht zwischengespeicherten Aufrufe leer, Formular-Endpunkt ohne Antwort; Seiten kamen nur aus dem Cache. Laut Damian hat die lokale Sitzung in dieser Zeit die Website überarbeitet. Meta-Catering war 4 Minuten pausiert. Seit 12:05 wieder in Ordnung.
- 08.12.2026 abends: Web-Agent angelegt, Übergabe der lokalen Sitzung angefragt (Text in manager/uebergabe-website.md).

## Entscheidungen von Damian

- 08.12.2026: Web-Agent einrichten, lokale Sitzung in die Cloud umziehen, damit er die Seite von überall ändern kann.

## Offene Wünsche und Punkte

- Widersprüche auf den Catering-Seiten, gefunden 10.12.2026 (Social-Catering-Agent, vom Manager am Bildschirmfoto und im Code geprüft). Welche Angabe gilt, entscheidet Damian; danach ist das eine Änderung für den Web-Agenten oder die lokale Sitzung:
  1. Firmen-Catering: Der Seitentext nennt 95 € mit Dessert und 115 € mit Trüffelpasta und Dessert, der Konfigurator zeigt 95 € Antipasti, Pizza & Pasta und 115 € Antipasti, Pizza, Pasta & Dessert. Dazu "Bitte wählt zuerst ein Paket." auf der Sie-Seite und ein Hochzeitsfoto im ersten Paket.
  2. Veganer Käse: Seite 4 € pro Person, Konfigurator "Preis auf Nachfrage".
  3. Konfigurator Pizza-Catering: "Du sparst 15 € pro Person" statt ihr.
  4. "in 3 Minuten" (Schritt 01) gegen "Preis in 2 Minuten berechnen" (Button).
  5. Stromanschluss an drei Stellen verschieden angegeben.
- Seit dem Umbau vom 08.12.2026 kommt keine neue Zeile im Google Sheet der Catering-Anfragen an (letzter Eingang 07.12. 22:35, geprüft 10.12. 08:39). Ob Anfragen in Fluent Forms und Pipedrive ankommen, prüft Damian. Wenn ja: Übergabe ans Sheet neu verbinden.

- Überschrift /pizza-catering/ trennt mitten im Wort ("Italienisches Cate-ring" am Desktop, "Ca-tering" am Handy), gesehen 08.12.2026. Erste Änderung für den Web-Agenten, sobald Code und Auslieferung stehen (Silbentrennung für die Überschrift abschalten).
- Nur am Handy: Messaufruf von WP Rocket wird mit 403 abgewiesen (Konsolenfehler, für Besucher unsichtbar). Für die lokale Sitzung: Regel anpassen oder Messung abschalten.
- Cookie-Einwilligung: Damian prüft einmal im privaten Fenster, ob das Banner kommt (aus der Cloud nicht prüfbar).
- Testanfrage über den Konfigurator nach dem Umbau: nur Damian.

- ERLEDIGT 08.12.2026 20:40: Übergabe der lokalen Sitzung ist im privaten Repo.
- Auslieferung einrichten (Entscheidung und Freigabe von Damian an seinem PC).
- Laut lokaler Sitzung offen bei Damian: eine Datenschutz-Meldung mit Frist 11.12.2026 und eine neue WordPress-Anmeldung. Das liegt bei Damian und der lokalen Sitzung.
