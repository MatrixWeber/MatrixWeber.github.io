# Homepage alexander-weber.com

Private Seite von Alexander Weber: eine Startseite (Deutsch, Englisch) mit Kacheln zu vier Browser-Simulationen. Mit Alexander Deutsch sprechen und Schritte einfach erklären.

Vor dem Bauen, Ergänzen einer Simulation oder lokalen Ansehen: [README.md](README.md) lesen.

## Entscheidungen

- Reines HTML und CSS, alle Dateien von der eigenen Domain. Kein Tracking, keine Cookies, damit kein Einwilligungsbanner nötig ist.
- Nur Simulationen, kein Profil.
- Die Simulationen gibt es nur auf Deutsch, die englische Startseite sagt das.
- Kompakte Kacheln, am Desktop vier in einer Reihe. Größere fand Alexander viel zu groß.
- Der Dunkelmodus folgt dem Gerät (`prefers-color-scheme`), ohne Schalter. Neue Kachelfarben brauchen beide Fassungen in `style.css`.

## Simulationen ändern

- Die Ordner `element-labor/`, `bienenstaat/`, `netzwerk-des-lebens/` und `samsara/` sind Bauergebnisse. Änderungen gehören in die Quellprojekte neben diesem Ordner, danach `./aktualisieren.sh`.
- Nach jedem Neubau prüfen, ob Vorschaubild, Kacheltext in beiden Sprachen und `vorschau/teilen.jpg` noch zur Simulation passen.
- Bei neuem Logo die Zahl in `/favicon.svg?v=` in allen drei HTML-Dateien erhöhen, sonst zeigen Browser das alte.

## Veröffentlichen

Repo, Commit-Verlauf und diese Datei sind öffentlich: Firmenbezug, private Daten und lokale Pfade draußen halten. Vor jedem Push Alexanders Okay holen.

Das Repo gehört dem Konto `MatrixWeber`, in `gh` ist meist ein anderes aktiv. So pushen, ohne umzuschalten:

```sh
GH_TOKEN=$(gh auth token -u MatrixWeber) git push origin main
```

Fertig ist es, wenn der Pages-Build `built` meldet und https://alexander-weber.com die neue Fassung ausliefert.

`CNAME` bindet die Domain an GitHub Pages und muss bleiben. DNS liegt bei GoDaddy, die Mail der Domain bei Google: MX- und TXT-Einträge unverändert lassen.

## Offen

- 3D-Simulationen auf einem echten Handy testen.
- Tab-Logo in den Simulationen fehlt noch.
