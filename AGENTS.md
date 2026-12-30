# Homepage alexander-weber.com

Private Seite von Alexander Weber: eine Startseite (Deutsch, Englisch) mit Kacheln zu sechs Browser-Simulationen und dem Brettspiel Goldrausch. Mit Alexander Deutsch sprechen und Schritte einfach erklären.

Vor dem Bauen, Ergänzen einer Simulation oder lokalen Ansehen: [README.md](README.md) lesen.

## Entscheidungen

- Reines HTML und CSS, alle Dateien von der eigenen Domain. Kein Tracking, keine Cookies, damit kein Einwilligungsbanner nötig ist.
- Nur Simulationen und Spiele, kein Profil.
- Alle Simulationen starten auf Englisch; der Link gibt darum mit `?lang=` die Sprache vor. Goldrausch gibt es nur auf Deutsch.
- Kompakte Kacheln, am Desktop drei in einer Reihe bei höchstens 60rem Seitenbreite. Größere fand Alexander viel zu groß.
- Der Dunkelmodus folgt dem Gerät (`prefers-color-scheme`), ohne Schalter. Neue Kachelfarben brauchen beide Fassungen in `style.css`.

## Simulationen ändern

- `goldrausch/` ist der Web-Build des Unity-Projekts, siehe README. Nicht von Hand ändern.
- Die Ordner `element-labor/`, `bienenstaat/`, `netzwerk-des-lebens/`, `samsara/` und `wolfsrudel/` sind Bauergebnisse. Änderungen gehören in die Quellprojekte neben diesem Ordner, danach `./aktualisieren.sh`.
- Ein eigenes Pages-Repo von `MatrixWeber` mit gleichem Namen überdeckt live den Ordner hier. So kommen `/samsara/`, `/netzwerk-des-lebens/` und `/earth-without/` aus ihren eigenen Repos. Für „Erde ohne …“ (Quellordner `erde-ohne`) gibt es hier darum keinen Ordner, lokal führt die Kachel ins Leere.
- Die Kacheln Bienenstaat und Wolfsrudel führen zu `/bienenstaat-3d/` und `/wolfsrudel-3d/` aus den eigenen Repos. Die Ordner `bienenstaat/` und `wolfsrudel/` sind die alten Fassungen und bleiben nur für bestehende Links.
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
