# Web-Log

Ein Abschnitt je Lauf des Web-Agenten. Nur Unkritisches (dieses Repo ist öffentlich), Technisches steht im privaten Repo siprego-website.

### 2026-12-08 20:30 | Manager | Einrichtung
- Agent `web` angelegt (.claude/agents/web.md), Playbook playbooks/web.md, Prüfskript scripts/web_check.sh.
- Erster Lauf des Prüfskripts: 13 von 13 Prüfungen OK (Seiten mit und ohne Cache, Schnittstelle, Formular-Endpunkt, Login-Seite, Skripte, Shop).
- Privates Repo damianrofficial/siprego-website der Sitzung hinzugefügt, es ist noch leer.
- Übergabe der lokalen Sitzung angefragt (manager/uebergabe-website.md). Auslieferung aus der Cloud noch nicht eingerichtet.

### 2026-12-08 20:45 | PRUEFUNG | Erster Lauf nach dem Umbau
- Prüfskript 20:33: 13 von 13 OK.
- Sichtprüfung Startseite, /pizza-catering/, /firmen-catering/ je Desktop 1440 und Handy: alle Status 200, keine Weiterleitung, alle eigenen CSS-, JS-, Schrift- und Bilddateien geladen (30, 8 und 13 Bilder ohne Ausfall), kein 404 auf eigene Adressen.
- Konfigurator auf beiden Catering-Seiten und beiden Geräten bedient bis Schritt 3 (Anlass, 80 Gäste, Termin und Ort), Kalkulation zählt mit. Nichts abgeschickt.
- Auffällig, unkritisch: auf dem Handy lehnt der Server einen Messaufruf des Cache-Plugins ab (ein Konsolenfehler, für Besucher unsichtbar). Überschrift der Pizza-Catering-Seite trennt "Cate-ring" (Desktop) bzw. "Ca-tering" (Handy).
- Neu gesehen: Messpixel für ChatGPT Ads, in der Datenschutzerklärung beschrieben. Cookie-Banner aus der Cloud nicht prüfbar (Container außerhalb der EU).
- Privates Repo weiter leer, nichts gebaut. Aufbau in playbooks/web.md ergänzt.

### 2026-12-09 08:35 | Manager | Übergabe geprüft
- Privates Repo siprego-website hat seit 08.12. 20:40 den Projektstand (zwei Commits). In der Cloud ausgecheckt, `npm ci`, Build und alle Tests bestanden.
- Auslieferung: Plesk-Git ist vorbereitet, Einrichtung in Plesk und GitHub liegt bei Damian. Bis dahin baut der Web-Agent Vorschauen, ausrollen kann nur die lokale Sitzung.
- Prüfskript 08:31: OK.
