#import "@local/ktu-touying:0.1.0": *
#import themes.ktu: *

#show: ktu-theme.with(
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

#blank-slide[]

#focus-slide[Ačiū už dėmesį!]
