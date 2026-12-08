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

## Prüfung von außen

- `bash scripts/web_check.sh`: Seiten mit und ohne Cache, Schnittstelle, Formular-Endpunkt (leerer Aufruf, legt nichts an), Login-Seite, fremde Skripte, Shop. Ändert nichts. Erster Lauf 08.12.2026 20:30: alles OK.
- Der Manager lässt das Skript in jedem Morgenlauf mitlaufen (manager/ablauf.md, Stichproben). Bei FEHLER: WARNUNG an Damian in der ersten Zeile des Berichts, Uploads der Agenten sperren (playbooks/social.md), Agent `web` im Modus PRUEFUNG aufrufen.
- Eine echte Testanfrage über das Formular schickt nur Damian.

## Auslieferung (Stand 08.12.2026: NICHT eingerichtet)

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

- Übergabe der lokalen Sitzung (Code ins private Repo, Doku, Vorschlag zur Auslieferung): angefragt 08.12.2026, Damian muss den Text in der lokalen Sitzung absenden.
- Auslieferung einrichten (Entscheidung und Freigabe von Damian an seinem PC).
- Laut lokaler Sitzung offen bei Damian: eine Datenschutz-Meldung mit Frist 11.12.2026 und eine neue WordPress-Anmeldung. Das liegt bei Damian und der lokalen Sitzung.
