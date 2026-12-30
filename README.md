# alexander-weber.com

Startseite (Deutsch, Englisch) und Kacheln zu sechs Simulationen. Das Element-Labor liegt als fertige HTML-Datei hier, die anderen fünf kommen live aus eigenen Repos von `MatrixWeber`. Kein Build für die Startseite, kein Tracking, keine Cookies.

## Ansehen

```sh
python3 -m http.server 8137 --bind 127.0.0.1   # http://127.0.0.1:8137
```

## Simulationen aktualisieren

```sh
./aktualisieren.sh                # alle testen und neu bauen
./aktualisieren.sh wolfsrudel     # nur eine
```

Die Quellprojekte liegen neben diesem Ordner. Einen anderen Ort gibt `SIMULATIONEN=/pfad` an.

## Neue Simulation ergänzen

1. In `aktualisieren.sh` unter `projekte` eintragen und das Skript ausführen.
2. Vorschaubild als `vorschau/<ordner>.webp` ablegen, etwa 1100 × 730 Pixel.
3. Kachel in `index.html` und `en/index.html` ergänzen, die Farben in `style.css`. Die Zahl „Sechs“ in Einleitung und Beschreibung anpassen.

## Goldrausch (Testversion)

`goldrausch/` ist die Web-Version des Unity-Spiels Goldrausch: ohne Kachel auf der Startseite und mit `noindex`. Der Ordner ist ein Bauergebnis. Im Unity-Projekt baut `Tools > Web-Version bauen` ihn neu.

## Veröffentlichen

GitHub Pages liefert den Branch `main` aus. Ein Push auf `main` ist sofort öffentlich.

Lizenzen von Three.js und den Schriften: `lizenzen/`.
