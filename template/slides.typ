#import "@local/ktu-touying:0.1.0": *
#import themes.ktu: *

#show: ktu-theme.with(
  lang: "lt",
  config-info(
    title: [Pranešimo pavadinimas],
    author: [Vardenis Pavardenis],
    date: datetime.today(),
  ),
)

#title-slide()

#title-slide(blue: true)

#title-slide(style: "gradient", footer: "b")

= Pirmas skyrius

== Turinio skaidrė

- Pirmas punktas
- Antras punktas su ilgesniu tekstu, kuris užima daugiau nei vieną eilutę ir parodo, kaip laužomos eilutės
  - Įdėtas punktas
  - Dar vienas
- Trečias punktas su #alert[akcentu]

#slide(blue: true, footer: "a", title: [Mėlynas variantas])[
  Tekstas po pavadinimu. Antraštė ir apatinė juosta – mėlynos (\#4852C4).
]

#slide(number: "1", title: [Skaidrė su numeriu])[
  Turinys šalia numeruoto apskritimo.
]

#three-numbers-slide(
  title: [Trys žingsniai],
  (heading: [Planavimas], body: [Aprašymas, kuris telpa po apskritimu.]),
  (heading: [Vykdymas], body: [Antro žingsnio aprašymas.]),
  (heading: [Vertinimas], body: [Trečio žingsnio aprašymas.]),
)

#pictures-slide(
  title: [Keturi paveikslėliai],
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Pirmas]),
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Antras]),
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Trečias]),
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Ketvirtas]),
)

#pictures-slide(
  title: [Paveikslėliai ant balto fono],
  style: "white",
  blue: true,
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Pirmas]),
  (image: rect(width: 100%, height: 100%, fill: gray), caption: [Antras]),
)

#three-numbers-slide(
  title: [Mėlynas variantas],
  blue: true,
  footer: "a",
  (heading: [Vienas], body: [Aprašymas.]),
  (heading: [Du], body: [Aprašymas.]),
  (heading: [Trys], body: [Aprašymas.]),
)

#chapter-slide(
  number: [3.],
  title: [Skyriaus pavadinimas],
  note: (term: [Teorinis pagrindas], body: [mokomoji medžiaga §3.2 (Autorius, 2025)]),
)

#slide(blue: true, bold-title: true, prefix: [§3.2.1], title: [Skyriaus poskyris])[
  Tekstas po pavadinimu.
]

#slide(title: [Lentelė])[
  #ktu-table(
    columns: (36%, 1fr),
    header: ([Pavadinimas], [Aprašymas]),
    [Pirmasis elementas], [Trumpas pirmojo elemento aprašymas],
    [Antrasis elementas], [Trumpas antrojo elemento aprašymas, kuris yra šiek tiek ilgesnis],
    [Trečiasis elementas], [Trumpas trečiojo elemento aprašymas],
    [Ketvirtasis elementas], [Trumpas ketvirtojo elemento aprašymas (rekomenduojama 3–5)],
  )
  #v(6pt)
  #note-line([Svarbu], [pagrindinė pastaba apie lentelę vienoje eilutėje.])
]

#slide(title: [Kompaktiška lentelė])[
  #ktu-table(
    variant: "compact",
    columns: (22%, 1fr, 22%),
    header: ([Žingsnis], [Ką atlikti], [Rezultatas]),
    [Pirmas žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
    [Antras žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
    [Trečias žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
    [Ketvirtas žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
    [Penktas žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
    [Šeštas žingsnis], [Aprašymas, ką reikia atlikti], [Laukiamas rezultatas],
  )
]

#slide(title: [Dviejų stulpelių skaidrė])[
  #split-columns(
    (heading: [Pirmoji dalis], body: [
      - *Pirmas terminas* -- paaiškinimas
      - *Antras terminas* -- paaiškinimas
      - *Trečias terminas* -- ilgesnis paaiškinimas, kuris užima daugiau nei vieną eilutę
    ]),
    (heading: [Antroji dalis], body: [
      - *Pirmas modelis* -- paaiškinimas
      - *Antras modelis* -- paaiškinimas
      - *Trečias modelis* -- paaiškinimas
    ]),
  )
]

#slide(title: [Numeruoti stulpeliai])[
  #numbered-columns(
    (heading: [Pirmas punktas], body: [
      Trumpas aprašymas, kuris telpa po antrašte.

      Antra pastraipa su *paryškinimu*.
    ]),
    (heading: [Antras punktas], body: [Trumpas aprašymas, kuris telpa po antrašte.]),
    (heading: [Trečias punktas], body: [Trumpas aprašymas, kuris telpa po antrašte.]),
  )
]

#slide(blue: true, bold-title: true, title: [Kompaktiški stulpeliai])[
  Įžanginis sakinys, paaiškinantis, ką rodo stulpeliai:
  #v(8pt)
  #numbered-columns(
    variant: "compact",
    (heading: [Pirmoji tema], body: [pirma savybė, antra savybė, trečia savybė]),
    (heading: [Antroji tema], body: [vienos eilutės aprašymas]),
    (heading: [Trečioji tema], body: [kitas trumpas aprašymas]),
  )
  #v(14pt)
  #callout[Svarbi išvada arba taisyklė -- rodoma mėlyname bloke.]
]

#slide(blue: true, bold-title: true, prefix: [§3.2.1], title: [Sąvokų sąrašas])[
  #bar-list(
    ([Pirmoji sąvoka], [Trumpas pirmosios sąvokos aprašymas, kuris gali užimti dvi eilutes ir daugiau]),
    ([Antroji sąvoka], [Trumpas antrosios sąvokos aprašymas, kuris gali užimti dvi eilutes ir daugiau]),
    ([Trečioji sąvoka], [Trumpas trečiosios sąvokos aprašymas]),
  )
]

#slide(title: [Kompaktiškas sąvokų sąrašas])[
  #bar-list(
    variant: "compact",
    ([Pirmoji sąvoka], [Trumpas aprašymas]),
    ([Antroji sąvoka], [Trumpas aprašymas]),
    ([Trečioji sąvoka], [Trumpas aprašymas]),
    ([Ketvirtoji sąvoka], [Trumpas aprašymas]),
  )
]

#blank-slide[]

#focus-slide[Ačiū už dėmesį!]
