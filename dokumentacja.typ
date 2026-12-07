#set page(paper: "a4", margin: 2cm, numbering: "1")
#set text(lang: "pl", size: 11pt)
#set heading(numbering: "1.")
#set par(justify: true)

#let rys(plik, opis) = page(flipped: true, margin: 1cm, figure(
  image("diagramy/svg/" + plik + ".svg", width: 100%, height: 1fr, fit: "contain"),
  caption: opis,
))

#align(center)[
  #text(size: 16pt, weight: "bold")[Protokół Przejazd (Maszynista–Kontroler–Szlaban)]

  Przejazd kolejowy · Oprogramowanie komunikacyjne dla Internetu rzeczy – projekt

  Krzysztof Nasuta, 193328
]

= Opis

Maszynista przed przejazdem zgłasza się do kontrolera. Kontroler zamyka szlaban
i dopiero po jego potwierdzeniu daje maszyniście zgodę na przejazd. Szlaban
otwiera się, gdy wszystkie pociągi opuszczą przejazd. Brak zgody oznacza
obowiązek zatrzymania pociągu.

Procesy:
- `Maszynista` – zgłasza się przed przejazdem, czeka na zgodę, po minięciu
  tablicy końca przejazdu melduje przejechanie; zna numer swojego pociągu
  (`nr`) i podaje go w zgłoszeniach,
- `Kontroler` – zamyka i otwiera szlaban, pamięta pociągi w strefie przejazdu,
- `Szlaban` – wykonuje polecenia, potwierdza położenie lub zgłasza awarię.

Timery:
- `T` (Maszynista, 30 s) – w trakcie jazdy: brak zgody, maszynista zatrzymuje
  pociąg; po zatrzymaniu: ponowne zgłoszenie,
- `Tsz` (Szlaban, 8 s) – szlaban nie dojechał do pozycji, `Awaria`.

Ograniczenia:
- `Zgoda` tylko przy zamkniętym szlabanie,
- szlaban otwiera się tylko, gdy w strefie nie ma pociągów,
- zgłoszenia w trakcie ruchu szlabanu są zachowywane (`SAVE`),
- po awarii przejazd jest zablokowany do sygnału `Naprawiono`,
- zakładamy, że maszynista stosuje się do sygnałów.

#figure(
  image("diagramy/svg/0-system.svg", width: 100%),
  caption: [System Przejazd],
)

#rys("1-maszynista", [Proces Maszynista])
#rys("2-kontroler", [Proces Kontroler])
#rys("3-szlaban", [Proces Szlaban])

= Diagramy stanów i przejść oraz testy zgodności

== Proces Maszynista

#figure(
  image("diagramy/svg/4-stany-maszynista.svg", width: 100%, height: 72%, fit: "contain"),
  caption: [Diagram stanów i przejść procesu Maszynista],
)

Test zgodności:
- Przed_przejazdem – Zgoda – Za_przejazdem
- Przed_przejazdem – Stój – Zgoda – Za_przejazdem
- Przed_przejazdem – T – T – Zgoda – Za_przejazdem

#pagebreak()
== Proces Kontroler

#figure(
  image("diagramy/svg/5-stany-kontroler.svg", width: 100%, height: 72%, fit: "contain"),
  caption: [Diagram stanów i przejść procesu Kontroler],
)

Test zgodności:
- Zgłoszenie – Zamknięty – Przejechał – Otwarty
- Zgłoszenie – Zamknięty – Zgłoszenie – Przejechał – Przejechał – Otwarty
- Zgłoszenie – Awaria – Zgłoszenie – Naprawiono – Otwarty
- Zgłoszenie – Zamknięty – Przejechał – Awaria – Naprawiono – Otwarty

#pagebreak()
== Proces Szlaban

#figure(
  image("diagramy/svg/6-stany-szlaban.svg", width: 100%, height: 72%, fit: "contain"),
  caption: [Diagram stanów i przejść procesu Szlaban],
)

Test zgodności:
- Zamknij – Dół – Otwórz – Góra
- Zamknij – Tsz – Otwórz – Góra
- Zamknij – Dół – Otwórz – Tsz – Otwórz – Góra
