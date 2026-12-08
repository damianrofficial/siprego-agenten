#!/bin/bash
# web_check.sh: prüft siprego.de von außen. Ändert nichts, schickt keine Formulardaten ab.
# Aufruf: bash scripts/web_check.sh
# Ausgabe: je Prüfung eine Zeile "OK" oder "FEHLER", am Ende "ERGEBNIS: OK" oder "ERGEBNIS: FEHLER (n)".
# Entstanden nach der Störung vom Di 08.12.2026 (WordPress antwortete leer, nur der Cache lieferte Seiten).

UA="Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1"
TMP=$(mktemp -d)
T=$(date +%s)
FEHLER=0

zeile() { # status text
  printf "%-7s %s\n" "$1" "$2"
  [ "$1" = "FEHLER" ] && FEHLER=$((FEHLER+1))
}

seite() { # name url mindestgroesse
  local out code size
  out=$(curl -sS -m 30 -L -A "$UA" -o "$TMP/p" -w "%{http_code} %{size_download}" "$2" 2>/dev/null)
  code=${out%% *}; size=${out##* }
  if [ "$code" = "200" ] && [ "${size:-0}" -ge "$3" ]; then
    zeile OK "$1: $code, $size Byte"
  else
    zeile FEHLER "$1: Status $code, $size Byte (erwartet 200 und mindestens $3 Byte) $2"
  fi
}

echo "siprego.de von außen, $(TZ=Europe/Berlin date '+%F %H:%M')"

# 1. Seiten, wie Besucher sie sehen (meist aus dem Cache)
seite "Startseite" "https://siprego.de/" 20000
seite "Pizza-Catering" "https://siprego.de/pizza-catering/" 20000
seite "Firmen-Catering" "https://siprego.de/firmen-catering/" 20000
seite "Datenschutz" "https://siprego.de/datenschutzerklaerung/" 5000
seite "Impressum" "https://siprego.de/impressum/" 5000

# 2. Dieselben Seiten am Cache vorbei: zeigt, ob WordPress selbst arbeitet
seite "Startseite ohne Cache" "https://siprego.de/?webcheck=$T" 20000
seite "Pizza-Catering ohne Cache" "https://siprego.de/pizza-catering/?webcheck=$T" 20000
seite "Pizza-Catering mit Werbe-Parametern" "https://siprego.de/pizza-catering/?utm_source=meta&utm_medium=paid&fbclid=webcheck$T" 20000

# 3. Schnittstelle (Uploads der Agenten, Mediathek)
out=$(curl -sS -m 30 -A "$UA" -o "$TMP/j" -w "%{http_code} %{content_type}" "https://siprego.de/wp-json/" 2>/dev/null)
case "$out" in
  "200 application/json"*) zeile OK "wp-json: liefert JSON" ;;
  *) zeile FEHLER "wp-json: $out (erwartet 200 application/json). Kein Upload, keine Mediathek-Abfrage, bis das wieder stimmt." ;;
esac

# 4. Formular-Endpunkt: leerer Aufruf ohne Daten, legt keine Anfrage an.
#    Lebt Fluent Forms, kommt JSON zurück (422 "No corresponding form found" ist die erwartete Antwort).
out=$(curl -sS -m 30 -A "$UA" -e "https://siprego.de/pizza-catering/" -H "X-Requested-With: XMLHttpRequest" \
  -o "$TMP/f" -w "%{http_code} %{size_download}" --data "action=fluentform_submit&form_id=0&data=" \
  "https://siprego.de/wp-admin/admin-ajax.php" 2>/dev/null)
size=${out##* }
if [ "${size:-0}" -gt 0 ] && grep -q '"errors"\|"success"\|"data"' "$TMP/f" 2>/dev/null; then
  zeile OK "Formular-Endpunkt: antwortet (${out%% *})"
else
  zeile FEHLER "Formular-Endpunkt: Status ${out%% *}, $size Byte, keine JSON-Antwort. Catering-Anfragen kommen vermutlich nicht an."
fi

# 5. Login-Seite (nur Erreichbarkeit, keine Anmeldung)
out=$(curl -sS -m 30 -A "$UA" -o /dev/null -w "%{http_code} %{size_download}" "https://siprego.de/wp-login.php" 2>/dev/null)
size=${out##* }
if [ "${size:-0}" -gt 1000 ]; then zeile OK "Login-Seite: erreichbar"; else zeile FEHLER "Login-Seite: ${out%% *}, $size Byte"; fi

# 6. Fremde Skripte in der Startseite (Hinweis auf eingeschleusten Code)
curl -sS -m 30 -A "$UA" "https://siprego.de/" 2>/dev/null | grep -o -i '<script[^>]*src="[^"]*"' | grep -o 'src="[^"]*"' \
  | sed 's/src="//;s/"$//' | awk -F/ '{print $3}' | sort -u > "$TMP/hosts"
fremd=$(grep -v -E '^(siprego\.de|www\.siprego\.de|www\.googletagmanager\.com|siprego\.orderu\.shop|)$' "$TMP/hosts" | tr '\n' ' ')
if [ -z "$fremd" ]; then zeile OK "Skripte der Startseite: nur bekannte Quellen"; else zeile FEHLER "Skripte der Startseite: unbekannte Quelle(n): $fremd(prüfen, ob gewollt; dann hier in die Liste aufnehmen)"; fi

# 7. Shop (läuft bei orderu, unabhängig von WordPress)
seite "Shop orderu" "https://siprego.orderu.shop/store/pfersee/menu" 20000

rm -rf "$TMP"
if [ "$FEHLER" -eq 0 ]; then echo "ERGEBNIS: OK"; else echo "ERGEBNIS: FEHLER ($FEHLER)"; fi
exit 0
