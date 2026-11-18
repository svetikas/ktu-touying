#import "@local/ktu-touying:0.1.0": *
#import themes.ktu-old: *

#show: ktu-old-theme.with(
  dark: true, // false -> white slides
  config-info(
    title: [Pranešimo pavadinimas],
    subtitle: [Vardenis Pavardenis],
  ),
)

#title-slide()

#outline-slide[
  + Pirmas skyrius
  + Antras skyrius
]

= Pirmas skyrius

== Turinio skaidrė

- Pirmas punktas
- Antras punktas su #alert[akcentu]
- Trečias punktas

#slide(lead: [Antraštė 2], title: [Antraštė su pirmaujančiu tekstu])[
  Tekstas po antrašte. \ Antra eilutė.
]

#slide(slogan: true, lead: [Antraštė 2], title: [Šūkio variantas])[
  Tekstas. \ Antra eilutė.
]

#section-slide(number: "28", title: [Dviženklis skyrius])

#two-parts-slide(
  (title: [ANTRAŠTĖ], body: [Tekstas \ antra eilutė]),
  (title: [ANTRAŠTĖ], body: [Tekstas \ antra eilutė]),
)

#four-parts-slide([Tekstas \ antra eilutė], [Tekstas \ antra eilutė], [Tekstas \ antra eilutė], [Tekstas \ antra eilutė])

#four-parts-slide(style: "grid", [Tekstas \ antra eilutė], [Tekstas \ antra eilutė], [Tekstas \ antra eilutė], [Tekstas \ antra eilutė])

#photo-slide(photo: path("example-photo.jpg"))

#photo-title-slide(title: [Foto su antrašte], photo: path("example-photo.jpg"))

#two-photos-slide(title: [Dvi nuotraukos], photos: (path("example-photo.jpg"), path("example-photo.jpg")))

#photo-text-slide(title: [Antraštė], photo: path("example-photo.jpg"))[Tekstas šalia nuotraukos.]

#photo-text-slide(side: "right", title: [Antraštė], photo: path("example-photo.jpg"))[Tekstas šalia nuotraukos.]

#four-photos-slide(photos: (path("example-photo.jpg"), path("example-photo.jpg")), texts: ([Tekstas], [Tekstas]))

#four-photos-slide(variant: 2, photos: (path("example-photo.jpg"), path("example-photo.jpg")), texts: ([Tekstas], [Tekstas]))

== Lentelė

#table(
  columns: (auto, 1fr, 1fr),
  [Nr.], [Magna aliquam], [Enim ad minim],
  [1], [Aenean dolore], [Praesent luptatum],
  [2], [Ut wisi enim], [Dolore te feugait],
)

#final-slide()
