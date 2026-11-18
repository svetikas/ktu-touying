#import "@local/ktu-touying:0.1.0": *
#import themes.ktu: *

#show: ktu-theme.with(
  config-info(
    title: [Veidų atpažinimo ir nuotolinės stebėsenos kavos aparato valdymo sistema],
    author: [
      *Projekto autorius* \ Dominykas Svetikas

      *Projekto vadovas* \ asist. dr. Šarūnas Packevičius
    ],
  ),
)

#let A = "images/"
#let cm = 28.3465pt * 0.75 // the new style is a 720 pt wide page, i.e. 0.75 of the old ODP's 960 pt
#let H = 252pt // free height under the title (slides with the values footer)
#let H-full = 300pt // diagram slides: footer hidden, the picture may use the space down to the page edge

/// Diagram scaled to (almost) the whole area under the title. It is `place`d, so it may extend
/// below the normal text area; use it on slides with `footer: none`.
#let diagram(file) = place(
  top + center,
  dy: -6pt,
  image(A + file, height: H-full, width: 680pt, fit: "contain"),
)
#let small(file, h: 22pt) = image(A + file, height: h)

#title-slide(title-size: 26pt)

// ------------------------------------------------------------------ 2
#slide(title: [Problema])[
  #set text(size: 16pt)
  #grid(
    columns: (1fr, 200pt), column-gutter: 16pt,
    [
      - Biuro kavos aparatas yra bendro naudojimo, tačiau gėrimų nustatymai yra bendri visiems, todėl kiekvienam naudotojui tenka juos keisti ranka. Dėl šio nepatogumo personalizavimo galimybės realiai nenaudojamos, o darbuotojai dažniausiai tiesiog koreguoja vandens kiekį gaminimo metu.
      - Be to, aparato būsena ir priežiūros pranešimai matomi tik prie įrenginio, todėl darbuotojai dažnai randa jį neparuoštą.
      - Esami gamintojo sprendimai reikalauja rankinio _Bluetooth_ ryšio susiejimo ir nėra pritaikyti greitai besikeičiančiam biuro srautui, o paskutinio naudotojo identifikavimo stoka palieka neaiškią priežiūros atsakomybę.
    ],
    image(A + "coffee-machine.png", height: H - 6pt),
  )
]

// ------------------------------------------------------------------ 3
#slide(title: [Darbo tikslas ir uždaviniai])[
  #set text(size: 14pt)
  #set par(leading: 0.4em, spacing: 0.6em)
  *Pagrindinis darbo tikslas* -- sudaryti darbuotojams galimybę pasigaminti gėrimą pagal individualius pageidavimus mažesne paruošimo trukme ir mažesniu veiksmų skaičiumi, palyginti su kavos aparato mobiliąja programėle.

  *Uždaviniai:*
  #set enum(numbering: "1.", spacing: 0.3em)
  + Atlikti egzistuojančių išmaniųjų kavos aparatų ir priedėlių jiems padaryti išmaniems rinkos analizę;
  + Ištirti technines galimybes automatizuotam aparato valdymui ir naudotojų atpažinimui;
  + Suformuluoti kavos aparato valdymo sistemai keliamus funkcinius ir nefunkcinius reikalavimus;
  + Suprojektuoti ir realizuoti sistemą, apimančią naudotojų atpažinimą, kavos aparato valdymą ir būsenos stebėseną;
  + Atlikti sukurtos programinės bibliotekos ir sistemos testavimą, prioritetą teikiant funkcinių reikalavimų patikrai;
  + Įdiegti sukurtą sprendimą kraštiniame įrenginyje.

  *Bendra sistemos apimtis:* #h(0.6em)
  #grid(
    columns: (1.1 * cm, auto), row-gutter: 0.35em, align: horizon,
    box(baseline: 20%, small("python.png", h: 12pt)), [12 236 _Python_ kodo eilučių (iš jų -- 3 376 eilučių testų)],
    box(baseline: 20%, small("typescript.png", h: 12pt)), [8 635 _TypeScript_ kodo eilučių],
  )
  #text(size: 10pt)[Pamatuota _github.com/AlDanial/cloc_ 2.08 įrankiu.]
]

// ------------------------------------------------------------------ 4
#slide(title: [Egzistuojančių sprendimų analizė], footer: none)[
  #place(top + left, dy: -4pt, block(width: 100%, ktu-table(
    variant: "compact",
    size: 11pt,
    inset: (x: 6pt, y: 5pt),
    columns: (2.6fr, 1.2fr, 1fr, 1.2fr, 1.9fr),
    align: (x, y) => if x == 0 { left + horizon } else { center + horizon },
    header: ([Kriterijai], [JURA Operating Experience], [JURA Pocket Pilot], [JURA Pocket Pilot 3.0], [Kuriama sistema]),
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
  )))
]

// ------------------------------------------------------------------ 5
#slide(title: [Funkciniai reikalavimai], footer: none)[
  // the five use-case diagrams share one frame of 33.85 x 14.62 cm
  #let k = calc.min(H-full / 14.62, 680pt / 33.85) // pt per ODP-cm
  #let piece(file, x, y, w, h) = place(top + left, dx: x * k, dy: (y - 4.281) * k, image(A + file, width: w * k, height: h * k))
  #place(top + center, dy: -6pt, block(width: 33.85 * k, height: 14.62 * k)[
    #piece("uc-auth.svg", 0, 4.281, 12.412, 9.094)
    #piece("uc-monitor.svg", 12.412, 4.287, 14.32, 7.871)
    #piece("uc-brew.svg", 25.4, 7.62, 8.447, 4.538)
    #piece("uc-devices.svg", 0.033, 13.335, 16.477, 5.681)
    #piece("uc-users.svg", 16.51, 12.542, 12.38, 5.873)
  ])
]

// ------------------------------------------------------------------ 6
#slide(title: [Nefunkciniai reikalavimai])[
  #set text(size: 15pt)
  #set par(leading: 0.4em)
  #set list(spacing: 0.4em)
  #grid(
    columns: (1fr, 1fr), column-gutter: 18pt, row-gutter: 8pt,
    [
      *Patikimumo ir pasiekiamumo reikalavimai:*
      - Automatinis veikimo atkūrimas po ryšio ar maitinimo praradimo.
      - Sistemos startas ir grįžimas į darbinę būseną be žmogaus įsikišimo.
      #v(4pt)
      *Saugumo reikalavimai:*
      - Šifruotas perdavimas ir biometrinių duomenų saugojimas tik matematinių modelių pavidalu.
      - Ribotas vaizdinių duomenų saugojimo laikas ir automatinis jų šalinimas po audito periodo.
    ],
    [
      *Veikimo sąlygų ir efektyvumo reikalavimai:*
      - Minimalus kodo paketas ir aparatinis spartinimas kraštiniams įrenginiams.
      - Gėrimų gamybos inicijavimo greitis, viršijantis oficialią „J.O.E.“ programėlę.
      #v(4pt)
      *Naudojamumo reikalavimai:*
      - Lietuvių kalbos palaikymas ir naršyklių suderinamumas.
      - Sąsajos pritaikymas mobiliems įrenginiams.
      #v(4pt)
      *Suderinamumo reikalavimai:*
      - Pilnas suderinamumas su „JURA X8“ aparatu.
    ],
  )
]

// ------------------------------------------------------------------ 7
// Free layout like in the old deck: coordinates below are the old ODP ones (cm, from the page's
// top-left), mapped onto the new content area with the scale `K`.
#slide(title: [Realizacijos technologijos], footer: none)[
  #let K = 28.3465pt * 0.75 * 0.97 // pt per old-cm
  #let at(x, y, body) = place(top + left, dx: (x - 0.635) * K, dy: 98pt - content-top + (y - 4.5) * K, body)
  #let col(x, y, head, body) = at(x, y, block(width: 8.6 * K)[
    #text(size: 10pt, weight: "bold", head)
    #set text(size: 10pt)
    #set par(leading: 0.62em)
    #set list(spacing: 0.62em, indent: 0pt, body-indent: 0.5em)
    #body
  ])
  #let logo(file, x, y, w, h) = at(x, y, image(A + file, width: w * K, height: h * K, fit: "contain"))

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

#slide(title: [Architektūros modelis], footer: none)[#diagram("architecture.svg")]

#slide(title: [Diegimo modelis], footer: none)[#diagram("deployment.svg")]

#slide(title: [Duomenų modelio fragmentas], footer: none)[#diagram("data-model.svg")]

// ------------------------------------------------------------------ 11
#slide(title: [Testavimo strategija])[
  #set text(size: 16pt)
  #set list(spacing: 0.7em)
  - Kodo kokybei, standartų laikymuisi ir tipų saugumui užtikrinti naudoti _Ruff_, _basedpyright_ ir _ESLint_ įrankiai.
  - Komunikacija su aparatu testuota analizuojant tinklo srautą _Wireshark_ bei atliekant tiesioginius aparato ir programėlės stebėjimus.
  - Vienetų testavimas taikytas valdymo bibliotekai, serverio daliai parengti 167 integraciniai testai, pasiektas 91% serverio kodo padengimas.
  - Naudotojo sąsajos testavimas buvo grindžiamas scenarijais; laisvos formos testavimo metu identifikuoti elementų išdėstymo netikslumai bei stiliaus vientisumo klaidos.
  - Diegimo testavimas atliktas _Google Coral_ ir _Jetson Nano_ įrenginiuose; _Google Coral_ diegimas nepavyko dėl techninės įrangos specifikos.
]

// ------------------------------------------------------------------ 12
#slide(title: [Išvados (1/2)])[
  #set text(size: 17pt)
  #set enum(spacing: 0.8em)
  + Nustatyta, kad analogų sprendimai nėra pritaikyti „JURA X8“ aparatui ir reikalauja aktyvaus naudotojo įsitraukimo.
  + Nustatyta, kad komunikacija su aparatu galima tik naudojant BLE ryšį. Naudotojų atpažinimui pasirinkti _Insightface SCRFD_, _ArcFace_ ir _MediaPipe_ DI modeliai, o duomenų mainams tarp įrenginio ir serverio pasirinkta _Socket.IO_ ir _Pydantic_ biblioteka.
  + Remiantis darbuotojų poreikiais, suformuluoti funkciniai reikalavimai naudotojų atpažinimui ir gamybos automatizavimui bei nefunkciniai reikalavimai veikimo efektyvumui ir suderinamumui užtikrinti.
]

// ------------------------------------------------------------------ 13
#slide(title: [Išvados (2/2)])[
  #set text(size: 17pt)
  #set enum(spacing: 0.8em)
  #enum(start: 4,
    [Realizuota „GÃNIU“ sistema, apjungianti kraštinį įrenginį, serverį ir naudotojo sąsają. _Python_ pagrindu integruotos DI funkcijos ir BLE valdymas.],
    [Testavimo metu pasiektas 91% kodo padengimas (167 testai). Identifikuoti kodo kokybės ir bibliotekų suderinamumo iššūkiai išspręsti pasirinkus _Jetson Nano_ įrenginį ir jo spartinančiąją įrangą.],
    [Sistema sėkmingai įdiegta ir išbandyta realiomis sąlygomis. Gėrimo gamybos laikas sutrumpėjo nuo 37 iki 11 sekundžių.],
  )
  #v(0.6em)
  Tolimesniam tobulinimui numatytas veido vektorių skaičiavimo perkėlimas į kraštinį įrenginį, grafinės sąsajos kūrimas įrenginiui, bei įrenginio diegimo supaprastinimas.
]
