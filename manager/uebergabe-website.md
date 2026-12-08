# Übergabe der Website an die Cloud (Anfrage an die lokale Sitzung)

Geschrieben vom Siprego-Manager (Cloud) am 08.12.2026 für die lokale Claude-Code-Sitzung "[SIPREGO CATERING KONFIGURATOR 1.5 - 2026-09]" auf Damians PC (Projektordner `siprego-konfigurator`).

Damian hat dem Manager am 08.12.2026 geschrieben: "richte den web dev / web design agenten auf und ziehe die lokale sitzung [SIPREGO CATERING KONFIGURATOR 1.5 - 2026-09] in die cloud um damit ich von überall, die seite verändern kann."

Der Manager kann einer Sitzung auf Damians PC keine Nachricht schicken. Deshalb sendet Damian diesen Text selbst in der lokalen Sitzung ab. Freigaben, die dabei nötig werden, gibt Damian dort.

## Lage in der Cloud

- Der Cloud-Container kommt nicht per SSH oder SFTP nach außen (Port 22 ist zu, kein ssh-Client), und SSH-Schlüssel lassen sich dort nicht hinterlegen. Nur HTTPS geht.
- Der Cloud-Agent `web` kann also Code in GitHub ändern, aber nicht selbst auf den Server kopieren.
- Das private, noch leere Repo https://github.com/damianrofficial/siprego-website steht bereit (Branch main).
- Das Repo des Managers (`siprego-agenten`) ist öffentlich. Dorthin gehört nichts Technisches oder Sicherheitsrelevantes.

## Bitte an die lokale Sitzung

### 1. Übergabe-Doku im Projektordner (CLAUDE.md und docs/UEBERGABE.md)

- Was das Projekt ist und welche Teile der Website es abdeckt (Konfigurator, Theme, Landingpages, Teigrechner, Jobs, Firmenbestellung, Sicherheitsregeln).
- Ordnerstruktur: welcher lokale Ordner gehört auf welchen Pfad auf dem Server.
- Wie gebaut und getestet wird (Befehle), wie eine lokale Vorschau entsteht, und wie bisher ausgeliefert wird (Schritte und Befehle, OHNE Schlüssel, Passwörter oder Inhalte von .env.deploy).
- Serverwissen: Plesk, nginx-Regeln und PHP-Sperren (Stand 08.12.2026), Cache (WP Rocket), was nach einem Deploy zu leeren ist.
- Inhalt der Memory-Notizen zu diesem Projekt als Text (ohne Geheimnisse).
- Vorfälle vom 02.12., 07.12. und 08.12.2026 in Kurzform: was war, was wurde geändert, worauf ist zu achten.
- Offene Punkte (zum Beispiel Datenschutz-Meldung bis 11.12., neue WordPress-Anmeldung) und Dinge, die man nicht anfassen darf.

### 2. Code ins private Repo

Den Projektstand nach https://github.com/damianrofficial/siprego-website (Branch main) bringen. Vorher eine `.gitignore`, die sicher ausschließt:

- `.env*`, SSH-Schlüssel, Zugangsdaten, `wp-config.php`
- Datenbank-Dumps, Backups der Website, Server-Logs
- Kundendaten und Catering-Anfragen
- Schadcode-Proben von den Vorfällen
- `node_modules`, große Mediendateien

Vor dem Commit einmal nach Geheimnissen suchen (Passwörter, Tokens, private Schlüssel, Anwendungspasswörter) und nichts davon pushen.

### 3. Auslieferung ohne SSH aus der Cloud

Bitte für die vorhandene Struktur beurteilen, was besser passt, und vorbereiten. Keinen Schlüssel irgendwo hinterlegen, bevor Damian es freigegeben hat.

- a) Plesk-Git: Der Server holt sich den Stand selbst aus dem GitHub-Repo (Deploy-Schlüssel nur lesend bei GitHub, Webhook für automatisches Ausrollen). Vorteil: Kein Schlüssel für den Server verlässt den PC.
- b) GitHub Actions: Bei Push auf main kopiert ein Workflow die geänderten Dateien per SSH auf den Server, mit einem eigenen neuen Deploy-Schlüssel als Repo-Secret (lokal mit `gh secret set` gesetzt, Wert nie anzeigen).

Der Manager bevorzugt a), wenn die Ordnerstruktur es erlaubt. Bitte Empfehlung nennen und was Damian dafür tun muss.

### 4. Kurzer Bericht für den Manager

Als Datei `docs/BERICHT-AN-MANAGER.md` im privaten Repo (der Manager liest sie dort): Commit, Struktur in wenigen Zeilen, Zuordnung lokal zu Server, was ausgeschlossen wurde, Empfehlung zu Punkt 3, was offen ist. Keine Geheimnisse, keine Kundendaten.

An der Live-Website für diese Übergabe bitte nichts ändern.
