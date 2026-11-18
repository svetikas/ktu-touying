// "Pristatymas" (Pavardenis diploma defence) rewritten from Pristatymas.odp
// using the OLD KTU style (ktu-old.typ), light variant, as in the original ODP.
//
// Compile:  typst compile --font-path <folder with Arial TTFs> pristatymas-old.typ

#import "@local/ktu-touying:0.1.0": *
#import themes.ktu-old: *

#show: ktu-old-theme.with(
  dark: false,
  config-info(
    title: [Veidų atpažinimo ir nuotolinės stebėsenos kavos aparato valdymo sistema],
  ),
)

#let cm = 28.3465pt
#let A = "images/"

/// Place `body` at page coordinates (x, y in cm) from inside a content slide
/// (compensates for the slide's text margins).
#let abs(x, y, body, ml: 5.95 * u, mt: 17 * u) = place(
  top + left,
  dx: x * cm - ml,
  dy: y * cm - mt,
  body,
)
/// Picture / SVG in a frame given in cm.
#let fig(file, x, y, w, h) = abs(
  x, y,
  image(A + file, width: w * cm, height: h * cm, fit: "contain"),
)
#let logo(file, x, y, w, h) = fig(file, x, y, w, h)

// ---------------------------------------------------------------- 1
#title-slide(
  title-size: 30pt,
  credits: [
    *Projekto autorius* \ Dominykas Svetikas
    #v(0.9em)
    *Projekto vadovas* \ asist. dr. Šarūnas Packevičius
  ],
)

// ---------------------------------------------------------------- 2
#slide(slogan: true, title: [Problema])[
  #abs(18.575, 4.845, image(A + "coffee-machine.png", width: 11.905cm, height: 13.096cm))
  #block(width: 16.0cm)[
    - Biuro kavos aparatas yra bendro naudojimo, tačiau gėrimų nustatymai yra bendri visiems, todėl kiekvienam naudotojui tenka juos keisti ranka. Dėl šio nepatogumo personalizavimo galimybės realiai nenaudojamos, o darbuotojai dažniausiai tiesiog koreguoja vandens kiekį gaminimo metu.
    - Be to, aparato būsena ir priežiūros pranešimai matomi tik prie įrenginio, todėl darbuotojai dažnai randa jį neparuoštą.
    - Esami gamintojo sprendimai reikalauja rankinio _Bluetooth_ ryšio susiejimo ir nėra pritaikyti greitai besikeičiančiam biuro srautui, o paskutinio naudotojo identifikavimo stoka palieka neaiškią priežiūros atsakomybę.
  ]
]

// ---------------------------------------------------------------- 3
#slide(slogan: true, title: [Darbo tikslas ir uždaviniai])[
  #set text(size: 14pt)
  *Pagrindinis darbo tikslas* – sudaryti darbuotojams galimybę pasigaminti gėrimą pagal individualius pageidavimus mažesne paruošimo trukme ir mažesniu veiksmų skaičiumi, palyginti su kavos aparato mobiliąja programėle.

  *Uždaviniai:*
  #set enum(numbering: "1.", body-indent: 0.4em, spacing: 0.55em)
  + Atlikti egzistuojančių išmaniųjų kavos aparatų ir priedėlių jiems padaryti išmaniems rinkos analizę;
  + Ištirti technines galimybes automatizuotam aparato valdymui ir naudotojų atpažinimui;
  + Suformuluoti kavos aparato valdymo sistemai keliamus funkcinius ir nefunkcinius reikalavimus;
  + Suprojektuoti ir realizuoti sistemą, apimančią naudotojų atpažinimą, kavos aparato valdymą ir būsenos stebėseną;
  + Atlikti sukurtos programinės bibliotekos ir sistemos testavimą, prioritetą teikiant funkcinių reikalavimų patikrai;
  + Įdiegti sukurtą sprendimą kraštiniame įrenginyje.

  #v(0.3em)
  *Bendra sistemos apimtis*
  #v(0.1em)
  #grid(
    columns: (1.1cm, auto), row-gutter: 0.35em, align: horizon,
    image(A + "python.png", height: 0.6cm), [12 236 _Python_ kodo eilučių (iš jų – 3 376 eilučių testų)],
    image(A + "typescript.png", height: 0.6cm), [8 635 _TypeScript_ kodo eilučių],
  )
  #text(size: 11pt)[Pamatuota _github.com/AlDanial/cloc_ 2.08 įrankiu.]
]

// ---------------------------------------------------------------- 4
#slide(title: [Egzistuojančių sprendimų analizė])[
  #abs(0.382, 4.383, {
    set text(size: 12pt)
    table(
      columns: (4.8cm, 6.275cm, 6.275cm, 6.275cm, 6.275cm),
      rows: 1.2cm,
      align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
      inset: 6pt,
      [Kriterijai], [JURA Operating Experience], [JURA Pocket Pilot], [JURA Pocket Pilot 3.0], [Kuriama sistema],
      [Palaikomas turimas kavos aparatas], [+], [+], [-], [+],
      [Reikalingas fizinis artumas], [+], [+], [-], [+/-],
      [Galima gėrimo gamyba], [+], [+], [-], [+],
      [Įspėjimų peržiūra], [-], [-], [+], [+],
      [Priežiūros informacija], [+], [-], [+], [+],
      [Gamintų gėrimų statistika], [+], [-], [+], [+],
      [Gaminamo gėrimo personalizavimas], [+], [-], [-], [+],
      [Gamyba pagal veido atpažinimą], [-], [-], [-], [+],
      [Automatiniai priežiūros pranešimai], [-], [-], [+], [+],
      [Plečiamumas], [-], [-], [-], [+/-],
      [Operacinė aplinka], [Android/iOS], [Naršyklė], [Naršyklė], [Naršyklė + fizinis įrenginys],
    )
  })
]

// ---------------------------------------------------------------- 5
#slide(title: [Funkciniai reikalavimai])[
  #fig("uc-auth.svg", 0, 4.281, 12.412, 9.094)
  #fig("uc-monitor.svg", 12.412, 4.287, 14.32, 7.871)
  #fig("uc-brew.svg", 25.4, 7.62, 8.447, 4.538)
  #fig("uc-devices.svg", 0.033, 13.335, 16.477, 5.681)
  #fig("uc-users.svg", 16.51, 12.542, 12.38, 5.873)
]

// ---------------------------------------------------------------- 6
#slide(slogan: true, title: [Nefunkciniai reikalavimai])[
  #set text(size: 16pt)
  #set par(leading: 0.45em)
  #set list(spacing: 0.5em)
  #grid(
    columns: (1fr, 1fr), column-gutter: 1.2cm, row-gutter: 0.9em,
    [
      *Patikimumo ir pasiekiamumo reikalavimai:*
      - Automatinis veikimo atkūrimas po ryšio ar maitinimo praradimo.
      - Sistemos startas ir grįžimas į darbinę būseną be žmogaus įsikišimo.
      #v(0.5em)
      *Saugumo reikalavimai:*
      - Šifruotas perdavimas ir biometrinių duomenų saugojimas tik matematinių modelių pavidalu.
      - Ribotas vaizdinių duomenų saugojimo laikas ir automatinis jų šalinimas po audito periodo.
    ],
    [
      *Veikimo sąlygų ir efektyvumo reikalavimai:*
      - Minimalus kodo paketas ir aparatinis spartinimas kraštiniams įrenginiams.
      - Gėrimų gamybos inicijavimo greitis, viršijantis oficialią „J.O.E.“ programėlę.
      #v(0.5em)
      *Naudojamumo reikalavimai:*
      - Lietuvių kalbos palaikymas ir naršyklių suderinamumas.
      - Sąsajos pritaikymas mobiliems įrenginiams.
      #v(0.5em)
      *Suderinamumo reikalavimai:*
      - Pilnas suderinamumas su „JURA X8“ aparatu.
    ],
  )
]

// ---------------------------------------------------------------- 7
#slide(slogan: true, title: [Realizacijos technologijos])[
  #let col(x, y, head, body) = abs(x, y, block(width: 8.6cm)[
    #text(size: 14pt, weight: "bold", head)
    #set text(size: 14pt)
    #set par(leading: 0.62em)
    #set list(spacing: 0.62em)
    #body
  ])
  #col(0.75, 4.5, [ganiu-device], [
    #v(0.9em)
    - *_Python_ 3.10.20*
    - _bleak_ 2.1.1
    - *_python-socketio_ 5.16.0*
    - _Pydantic_ 2.12.5
    - _MediaPipe_ 0.10.18
    - _onnxruntime_ 1.23.2
  ])
  #col(9.8, 4.5, [ganiu-server], [
    #v(0.9em)
    - *_Python_ 3.11.15*
    - *_FastAPI_ 0.128.0*
    - *python-socketio 5.16.0*
    - _Pydantic_ 2.12.5
    - _onnxruntime_ 1.23.2
  ])
  #col(19.5, 4.5, [ganiu-frontend], [
    #v(0.9em)
    - *_React_ 19.2.4*
    - *_TypeScript_ 5.9.3*
    - _Vite_ 7.3.1
    - _\@react-oauth/google_ 0.13.4
    - _i18next_ 25.8.5
    - _recharts_ 3.8
    - _Tailwind CSS_ 4.1.18
    - _lucide-react_ 0.577
  ])
  #col(6.45, 12.6, [Išorinės \ paslaugos], [
    #v(0.9em)
    - *_MongoDB_ 8.0.21*
    - _Google OAuth_
    - _OpenObserve_ 0.70.0
    - _Fluent Bit_ 4.0.0
  ])
  #col(14.2, 12.9, [Testavimas], [
    #v(0.9em)
    - _Pytest_ 9.0.2
    - _Ruff_ 0.15.12
    - _Basedpyright_ 1.39.3
    - _ESLint_ 10.2.1
  ])
  #logo("bleak.png", 5.507, 5.08, 3.383, 1.827)
  #logo("python.png", 15.478, 4.561, 2.302, 1.295)
  #logo("react.png", 25.188, 5.715, 4.022, 2.262)
  #logo("mongodb.png", 7.62, 10.16, 5.715, 1.915)
  #logo("fastapi.png", 14.468, 10.16, 3.312, 1.376)
  #logo("pydantic.svg", 1.27, 11.836, 4.325, 0.864)
  #logo("tailwind.svg", 21.612, 13.335, 6.963, 0.899)
  #logo("socketio.png", 0.635, 14.606, 3.81, 1.904)
  #logo("pytest.png", 19.822, 15.875, 2.54, 2.54)
]

// ---------------------------------------------------------------- 8
#slide(title: [Architektūros modelis])[
  #fig("architecture.svg", 0, 5.715, 33.866, 10.82)
]

// ---------------------------------------------------------------- 9
#slide(title: [Diegimo modelis])[
  #fig("deployment.svg", 1.069, 4.281, 30.681, 14.752)
]

// ---------------------------------------------------------------- 10
#slide(title: [Duomenų modelio fragmentas])[
  #fig("data-model.svg", 4.058, 3.81, 24.517, 15.24)
]

// ---------------------------------------------------------------- 11
#slide(slogan: true, title: [Testavimo strategija])[
  #set text(size: 16pt)
  #set par(leading: 0.45em)
  #set list(spacing: 0.7em)
  - Kodo kokybei, standartų laikymuisi ir tipų saugumui užtikrinti naudoti _Ruff_, _basedpyright_ ir _ESLint_ įrankiai.
  - Komunikacija su aparatu testuota analizuojant tinklo srautą _Wireshark_ bei atliekant tiesioginius aparato ir programėlės stebėjimus.
  - Vienetų testavimas taikytas valdymo bibliotekai, serverio daliai parengti 167 integraciniai testai, pasiektas 91% serverio kodo padengimas.
  - Naudotojo sąsajos testavimas buvo grindžiamas scenarijais; laisvos formos testavimo metu identifikuoti elementų išdėstymo netikslumai bei stiliaus vientisumo klaidos.
  - Diegimo testavimas atliktas _Google Coral_ ir _Jetson Nano_ įrenginiuose; _Google Coral_ diegimas nepavyko dėl techninės įrangos specifikos.
]

// ---------------------------------------------------------------- 12
#slide(slogan: true, title: [Išvados])[
  #set text(size: 16pt)
  #set par(leading: 0.45em)
  #set enum(numbering: "1.", body-indent: 0.3em, spacing: 0.5em)
  + Nustatyta, kad analogų sprendimai nėra pritaikyti „JURA X8“ aparatui ir reikalauja aktyvaus naudotojo įsitraukimo.
  + Nustatyta, kad komunikacija su aparatu galima tik naudojant BLE ryšį. Naudotojų atpažinimui pasirinkti _Insightface SCRFD_, _ArcFace_ ir _MediaPipe_ DI modeliai, o duomenų mainams tarp įrenginio ir serverio pasirinkta _Socket.IO_ ir _Pydantic_ biblioteka.
  + Remiantis darbuotojų poreikiais, suformuluoti funkciniai reikalavimai naudotojų atpažinimui ir gamybos automatizavimui bei nefunkciniai reikalavimai veikimo efektyvumui ir suderinamumui užtikrinti.
]

// ---------------------------------------------------------------- 13
#slide(slogan: true, title: [Išvados])[
  #set text(size: 16pt)
  #set par(leading: 0.45em)
  #set enum(numbering: "1.", body-indent: 0.3em, spacing: 0.5em)
  #enum(start: 4,
    [Realizuota „GÃNIU“ sistema, apjungianti kraštinį įrenginį, serverį ir naudotojo sąsają. _Python_ pagrindu integruotos DI funkcijos ir BLE valdymas.],
    [Testavimo metu pasiektas 91% kodo padengimas (167 testai). Identifikuoti kodo kokybės ir bibliotekų suderinamumo iššūkiai išspręsti pasirinkus _Jetson Nano_ įrenginį ir jo spartinančiąją įrangą.],
    [Sistema sėkmingai įdiegta ir išbandyta realiomis sąlygomis. Gėrimo gamybos laikas sutrumpėjo nuo 37 iki 11 sekundžių.],
  )

  Tolimesniam tobulinimui numatytas veido vektorių skaičiavimo perkėlimas į kraštinį įrenginį, grafinės sąsajos kūrimas įrenginiui, bei įrenginio diegimo supaprastinimas.
]
