// The older black/white/yellow style KTU slide theme for Touying.
// Ported from "KTU_Slides_Template.pptx".
//
// Usage:
//   #import "ktu-old.typ": *
//   #show: ktu-old-theme.with(config-info(title: [..], subtitle: [..]))      // dark (default)
//   #show: ktu-old-theme.with(dark: false, config-info(title: [..]))         // light
//   #title-slide()
//   = Skyrius                  // section slide with automatic number
//   == Skaidrės pavadinimas    // content slide
//   Turinys...
//
// Geometry: the original deck is 960 x 540 pt (13.33 x 7.5 in), which is kept 1:1.
// `u` = 1 % of slide width. All layout coordinates below were read from the PPTX layouts.
// The wavy lines, logo and the vertical side strips were EMF graphics; they were converted to
// real SVG vectors (assets/old/*.svg). "-ink" files are black copies for light slides.

#import "@preview/touying:0.8.0": *

// ---------------------------------------------------------------- constants
#let u = 9.6pt
#let ktu-yellow = rgb("#FFFF00")
#let ktu-fonts = ("Arial", "Liberation Sans", "Helvetica")
#let vertical-slogan = "UŽ KIEKVIENOS TECHNOLOGIJOS – ŽMOGUS"
#let university = "KAUNO TECHNOLOGIJOS UNIVERSITETAS"

#let ink(dark) = if dark { white } else { black }
#let accent(dark) = if dark { ktu-yellow } else { black }
#let paper(dark) = if dark { black } else { white }

#let svg(name, dark: true, w: auto, h: auto) = image(
  "assets/old/" + name,
  width: if w == auto { auto } else { w * u },
  height: if h == auto { auto } else { h * u },
  fit: "stretch",
)

// ------------------------------------------------------------------ pieces
/// Absolutely positioned box (x, y, w, h in `u`), with PowerPoint's default text insets.
#let put(x, y, w, h, body, anchor: top + left, inset: true, shift: 0pt) = place(
  top + left,
  dx: x * u,
  dy: y * u,
  block(
    width: w * u,
    height: h * u,
    inset: if inset { (x: 0.75 * u, y: 0.375 * u) } else { 0pt },
    align(anchor, {
      // PowerPoint keeps the descender below the last baseline in bottom-anchored boxes,
      // and starts the first line a little lower than Typst in top-anchored ones (`shift`).
      if shift != 0pt { v(shift) }
      if anchor.y == bottom { text(bottom-edge: "descender", body) } else { body }
    }),
  ),
)

/// Text rotated by 270° (reads bottom to top) in a box that is given unrotated, as in PowerPoint.
#let vput(cx, cy, w, h, body) = place(
  top + left,
  dx: (cx - w / 2) * u,
  dy: (cy - h / 2) * u,
  rotate(
    -90deg,
    origin: center,
    block(width: w * u, height: h * u, align(horizon + left, body)),
  ),
)

/// Decoration pictures: array of (file, x, y, w, h, rotation).
#let deco(items, light: false) = for (f, x, y, w, h, rot) in items {
  let file = if light { f.replace(".svg", "-ink.svg") } else { f }
  let pic = image("assets/old/" + file, width: w * u, height: h * u, fit: "stretch")
  if rot == 0 {
    place(top + left, dx: x * u, dy: y * u, pic)
  } else {
    place(top + left, dx: x * u, dy: y * u, rotate(rot * 1deg, origin: center, pic))
  }
}

// Decoration tables extracted from the layouts (file, x, y, w, h, rot).
#let d-title = (
  ("image1.svg", 89.48, 3.48, 7.08, 8.07, 0),
  ("image2.svg", 84.95, 0.0, 1.56, 56.25, 0),
  ("image3-c0.svg", 0.0, 7.86, 85.74, 1.06, 0),
  ("image4.svg", 59.82, 7.04, 9.06, 2.08, 0),
)
#let d-outline = (
  ("image1.svg", 3.75, 3.48, 7.08, 8.07, 0),
  ("image5.svg", 13.5, 0.0, 1.56, 56.25, 0),
)
#let d-section-1 = (
  ("image1.svg", 89.48, 3.48, 7.08, 8.07, 0),
  ("image2.svg", 84.95, 0.0, 1.56, 56.25, 0),
  ("image6.svg", 23.29, 0.0, 0.31, 56.25, 0),
  ("image6-c0.svg", 11.08, 0.43, 1.22, 23.39, 90),
  ("image7.svg", 11.27, 10.91, 9.06, 2.08, 0),
)
#let d-section-2 = (
  ("image1.svg", 89.48, 3.48, 7.08, 8.07, 0),
  ("image2.svg", 84.95, 0.0, 1.56, 56.25, 0),
  ("image6-c1.svg", 18.04, -6.95, 3.72, 39.8, 90),
  ("image6.svg", 39.64, 0.0, 0.31, 56.25, 0),
  ("image7.svg", 26.89, 10.91, 9.06, 2.08, 0),
)
#let d-slogan-dark = (
  ("image8.svg", 90.34, 0.0, 0.31, 56.25, 0),
  ("image9-c0.svg", 0.0, 11.13, 90.34, 1.76, 0),
  ("image10.svg", 92.8, 5.71, 4.85, 2.61, 0),
)
#let d-slogan-light = (
  ("image11.svg", 92.8, 5.71, 4.85, 2.61, 0),
  ("image12.svg", 90.31, 0.0, 0.31, 56.25, 0),
  ("image13-c0.svg", 0.0, 11.13, 90.38, 2.34, 0),
)
#let d-plain-dark = (
  ("image14.svg", 0.0, 11.08, 100.0, 1.56, 0),
  ("image10.svg", 91.56, 5.71, 4.85, 2.61, 0),
)
#let d-plain-light = (
  ("image15.svg", 0.0, 11.08, 100.0, 1.56, 0),
  ("image11.svg", 91.56, 5.71, 4.85, 2.61, 0),
)
#let d-grid-dark = (("image16.svg", 0.0, 0.0, 100.0, 56.25, 0),)
#let d-grid-light = (("image17.svg", 0.0, 0.0, 100.0, 56.25, 0),)

/// Slide number, bottom right.
#let slide-number(dark) = put(
  91.6,
  51.6,
  7.6,
  3.0,
  text(size: 15pt, weight: "bold", fill: ink(dark), align(center, context utils.slide-counter.display())),
  anchor: bottom + center,
)

/// Photo that fills its box. Pass a path or an `image(..)`; `none` shows a neutral placeholder.
#let cover(src) = if type(src) == str or type(src) == path {
  image(src, width: 100%, height: 100%, fit: "cover")
} else { src }

#let photo-box(x, y, w, h, src, dark) = place(
  top + left,
  dx: x * u,
  dy: y * u,
  block(
    width: w * u,
    height: h * u,
    clip: true,
    if src == none { rect(width: 100%, height: 100%, fill: if dark { luma(40) } else { luma(225) }) } else { cover(src) },
  ),
)

/// Standard text styling for body copy.
#let body-style(dark, size: 16pt, body) = {
  set text(size: size, fill: ink(dark))
  set par(leading: 0.59em)
  body
}

#let title-text(dark, body, size: 30pt, color: auto) = text(
  size: size,
  weight: "bold",
  fill: if color == auto { accent(dark) } else { color },
  body,
)

/// Title taken from the current heading unless overridden.
#let heading-title(self, title) = if title == auto {
  utils.display-current-heading(
    self: self,
    depth: self.slide-level,
    style: (setting: body => body, numbered: true, h) => h.body,
  )
} else { title }

// ------------------------------------------------------------- slide types

/// Generic wrapper: sets page fill, background, foreground and delegates to touying.
#let layout-slide(
  self,
  config,
  dark,
  background,
  body: none,
  margin: none,
  number: true,
  freeze: false,
  setting: body => body,
  repeat: auto,
  composer: auto,
  bodies: (),
) = {
  let page-cfg = (fill: paper(dark), background: background, foreground: if number { slide-number(dark) })
  if margin != none { page-cfg.insert("margin", margin) }
  let self = utils.merge-dicts(
    self,
    config-page(..page-cfg),
    if freeze { config-common(freeze-slide-counter: true) } else { (:) },
  )
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    composer: composer,
    setting: b => {
      set text(fill: ink(dark))
      setting(b)
    },
    ..bodies,
  )
}

/// Content slide ("Tekstas_Juoda/Balta").
///
/// - title: override the heading as the title
/// - lead: optional bold second heading ("Antraštė 2") shown in the lower half, with the body below it
/// - slogan: use the "Šūkis" variant with the vertical slogan on the right
/// - dark: `auto` follows the theme, or `true` / `false`
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  title: auto,
  lead: none,
  slogan: false,
  dark: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let decor = if slogan {
    if dark { d-slogan-dark } else { d-slogan-light }
  } else {
    if dark { d-plain-dark } else { d-plain-light }
  }
  let background = {
    deco(decor)
    put(
      5.3,
      4.9,
      if slogan { 81.3 } else { 73.6 },
      4.2,
      title-text(dark, heading-title(self, title)),
      shift: 4.7pt,
    )
    if slogan {
      vput(95.25, 29.7, 36.1, 9.6, text(size: 13pt, weight: "bold", fill: ink(dark), vertical-slogan))
    }
    if lead != none {
      put(5.3, 25.0, 80.6, 8.4, text(size: 22pt, weight: "bold", fill: ink(dark), lead), anchor: bottom + left)
    }
  }
  layout-slide(
    self,
    config,
    dark,
    background,
    margin: (
      left: 5.95 * u,
      right: if slogan { 14.2 * u } else { 5.95 * u },
      top: if lead != none { 36.9 * u } else { 17 * u },
      bottom: 6 * u,
    ),
    setting: b => body-style(dark, b),
    repeat: repeat,
    composer: composer,
    bodies: bodies,
  )
})

/// Title slide ("Titulinė"): title bottom-left, subtitle below, logo and strip on the right.
#let title-slide(config: (:), dark: auto, ..args) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let info = self.info + args.named()
  let background = {
    deco(d-title, light: not dark)
    vput(93.05, 32.25, 40.9, 5.3, text(size: 15pt, weight: "bold", fill: ink(dark), vertical-slogan))
    put(5.2, 16.0, 72.6, 29.0, title-text(dark, info.title, size: info.at("title-size", default: 50pt)), anchor: bottom + left)
    if info.at("credits", default: none) != none {
      put(5.2, 46.6, 72.6, 8.0, text(size: 12pt, fill: ink(dark), info.credits))
    }
    if info.at("subtitle", default: none) != none {
      put(5.2, 47.9, 72.6, 3.3, text(size: 22pt, weight: "bold", fill: ink(dark), info.subtitle), anchor: bottom + left)
    }
  }
  layout-slide(self, config, dark, background, number: false, freeze: false, margin: 0pt, bodies: ([],))
})

/// Closing slide ("Paskutinė"): big yellow text, `Q&A` by default.
#let final-slide(config: (:), dark: auto, body: [Q&A]) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = {
    deco(d-title, light: not dark)
    vput(93.05, 32.25, 40.9, 5.3, text(size: 15pt, weight: "bold", fill: ink(dark), vertical-slogan))
    put(5.2, 23.9, 72.6, 29.0, title-text(dark, body, size: 100pt), anchor: bottom + left)
  }
  layout-slide(self, config, dark, background, number: false, freeze: false, margin: 0pt, bodies: ([],))
})

/// Contents slide ("Turinys"): numbered list with yellow numbers.
#let outline-slide(config: (:), dark: auto, title: [Turinys], ..bodies) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = {
    deco(d-outline, light: not dark)
    vput(7.25, 32.25, 40.9, 5.3, text(size: 15pt, weight: "bold", fill: ink(dark), vertical-slogan))
    put(21.4, 4.9, 65.9, 4.2, title-text(dark, title), shift: 4.7pt)
  }
  layout-slide(
    self,
    config,
    dark,
    background,
    margin: (left: 22.15 * u, right: 21.4 * u, top: 17.35 * u, bottom: 5 * u),
    setting: b => {
      set enum(numbering: n => box(width: 2.95 * u, text(fill: accent(dark), [#n.])), indent: 0pt, body-indent: 0pt, spacing: 12pt, tight: false, number-align: start + top)
      set text(size: 20pt, bottom-edge: -0.59em)
      b
    },
    bodies: bodies,
  )
})

/// Section slide ("Skyrius"): huge number on the left, title in yellow, university name above.
/// `number: auto` takes the number of the current section.
#let new-section-slide(config: (:), dark: auto, number: auto, body) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = context {
    let h = utils.current-heading(level: 1)
    let n = if number != auto { str(number) } else if h != none {
      str(counter(heading).at(h.location()).first())
    } else { "" }
    let (decor, nw, tx, tw) = if n.len() > 1 {
      (d-section-2, 39.6, 44.9, 35.8)
    } else {
      (d-section-1, 23.2, 28.4, 51.0)
    }
    deco(decor, light: not dark)
    vput(93.05, 32.25, 40.9, 5.3, text(size: 15pt, weight: "bold", fill: ink(dark), vertical-slogan))
    put(0, 28.52, nw, 26.4, text(size: 260pt, weight: "bold", fill: ink(dark), align(center, n)), anchor: horizon + center, inset: false)
    put(tx, 10.6, 37.8, 2.7, text(size: 15pt, weight: "bold", fill: ink(dark), university))
    put(tx, 30.1, tw, 22.3, title-text(dark, if h != none { h.body }, size: 37pt), anchor: bottom + left)
  }
  layout-slide(self, config, dark, background, number: true, freeze: false, margin: 0pt, bodies: ([],))
})

/// Section slide with an explicitly given number and title.
#let section-slide(config: (:), dark: auto, number: "1", title: []) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let two = str(number).len() > 1
  let (decor, nw, tx, tw) = if two { (d-section-2, 39.6, 44.9, 35.8) } else { (d-section-1, 23.2, 28.4, 51.0) }
  let background = {
    deco(decor, light: not dark)
    vput(93.05, 32.25, 40.9, 5.3, text(size: 15pt, weight: "bold", fill: ink(dark), vertical-slogan))
    put(0, 28.52, nw, 26.4, text(size: 260pt, weight: "bold", fill: ink(dark), align(center, str(number))), anchor: horizon + center, inset: false)
    put(tx, 10.6, 37.8, 2.7, text(size: 15pt, weight: "bold", fill: ink(dark), university))
    put(tx, 30.1, tw, 22.3, title-text(dark, title, size: 37pt), anchor: bottom + left)
  }
  layout-slide(self, config, dark, background, number: true, freeze: false, margin: 0pt, bodies: ([],))
})

/// Two parts ("Dvi dalys"): the left half is a filled panel in the opposite colour.
/// `#two-parts-slide(dark: false, (title: [..], body: [..]), (title: [..], body: [..]))`
#let two-parts-slide(config: (:), dark: auto, first, second) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = {
    place(top + left, rect(width: 50 * u, height: 56.25 * u, fill: ink(dark), stroke: none))
    put(5.3, 4.9, 40.4, 4.2, text(size: 22pt, weight: "bold", fill: paper(dark), first.at("title", default: [])), shift: 3.2pt)
    put(5.2, 24.0, 40.4, 27.2, text(size: 16pt, fill: paper(dark), first.at("body", default: [])), shift: 6.4pt)
    put(55.3, 4.9, 40.4, 4.2, text(size: 22pt, weight: "bold", fill: ink(dark), second.at("title", default: [])), shift: 3.2pt)
    put(55.2, 24.0, 40.4, 27.2, text(size: 16pt, fill: ink(dark), second.at("body", default: [])), shift: 6.4pt)
  }
  layout-slide(self, config, dark, background, bodies: ([],))
})

/// Four parts. `style: "checker"` (white/black chessboard, `flip` swaps the diagonal) or
/// `"grid"` (lines with the tab and wave; follows `dark`).
/// Pass four contents in the order top-left, top-right, bottom-left, bottom-right.
#let four-parts-slide(config: (:), style: "checker", flip: false, dark: auto, ..cells) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let cells = cells.pos()
  let boxes = ((7.1, 0), (57.1, 0), (7.1, 28.1), (57.1, 28.1))
  let background = if style == "checker" {
    let black-cells = if flip { (0, 3) } else { (1, 2) }
    for k in black-cells {
      place(top + left, dx: (if k in (0, 2) { 0 } else { 50 }) * u, dy: (if k < 2 { 0 } else { 28.1 }) * u, rect(width: 50 * u, height: 28.1 * u, fill: black, stroke: none))
    }
    for (k, c) in cells.enumerate() {
      put(boxes.at(k).at(0), boxes.at(k).at(1), 37.2, 28.1, text(size: 22pt, fill: if k in black-cells { white } else { black }, c), anchor: horizon + left, shift: 4.7pt)
    }
  } else {
    deco(if dark { d-grid-dark } else { d-grid-light })
    for (k, c) in cells.enumerate() {
      put(boxes.at(k).at(0), boxes.at(k).at(1), 37.2, 28.1, text(size: 22pt, fill: ink(dark), c), anchor: horizon + left, shift: 4.7pt)
    }
  }
  let dark-page = if style == "checker" { false } else { dark }
  layout-slide(self, config, dark-page, background, number: false, bodies: ([],))
})

/// Full-bleed photo ("Foto").
#let photo-slide(config: (:), photo: none) = touying-slide-wrapper(self => {
  let background = photo-box(0, 0, 100, 56.25, photo, true)
  layout-slide(self, config, true, background, number: false, bodies: ([],))
})

/// Title with a wide photo underneath ("Foto_Antraštė").
#let photo-title-slide(config: (:), dark: auto, title: auto, photo: none) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = {
    put(5.3, 4.9, 81.3, 4.2, title-text(dark, heading-title(self, title), color: ink(dark)), shift: 4.7pt)
    photo-box(0, 11.9, 100, 44.4, photo, dark)
  }
  layout-slide(self, config, dark, background, number: false, bodies: ([],))
})

/// Title and two photos ("Dvi_Foto").
#let two-photos-slide(config: (:), dark: auto, title: auto, photos: (none, none)) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = {
    put(5.3, 4.9, 89.5, 4.2, title-text(dark, heading-title(self, title), color: ink(dark)), shift: 4.7pt)
    photo-box(5.2, 14.8, 42.5, 35.5, photos.at(0), dark)
    photo-box(52.2, 14.8, 42.5, 35.5, photos.at(1), dark)
  }
  layout-slide(self, config, dark, background, bodies: ([],))
})

/// Photo on one half, title and text on the other ("Foto_Antraštė_Tekstas" / "Antraštė_Tekstas_Foto").
/// `side` is the side of the photo.
#let photo-text-slide(config: (:), dark: auto, side: "left", title: auto, photo: none, ..bodies) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let px = if side == "left" { 0 } else { 50 }
  let tx = if side == "left" { 55.3 } else { 5.3 }
  let background = {
    photo-box(px, 0, 50, 56.25, photo, dark)
    put(tx, 4.9, 40.4, 4.2, text(size: 22pt, weight: "bold", fill: ink(dark), heading-title(self, title)), shift: 3.5pt)
  }
  layout-slide(
    self,
    config,
    dark,
    background,
    number: side == "left",
    margin: (left: (tx - 0.1 + 0.75) * u, right: (100 - tx - 40.4 + 0.75) * u, top: 25.05 * u, bottom: 5 * u),
    setting: b => body-style(dark, b),
    bodies: bodies,
  )
})

/// Two photos and two texts in a checkerboard ("Foto_Antraštė_Keturios dalys").
/// `variant: 1` puts the photos bottom-left and top-right, `variant: 2` top-left and bottom-right.
#let four-photos-slide(config: (:), dark: auto, variant: 1, photos: (none, none), texts: ([], [])) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  let background = if variant == 1 {
    photo-box(0, 28.1, 50, 28.1, photos.at(0), dark)
    photo-box(50, 0, 50, 28.1, photos.at(1), dark)
    put(7.1, 0, 37.2, 28.1, text(size: 22pt, fill: ink(dark), texts.at(0)), anchor: horizon + left, shift: 4.7pt)
    put(57.1, 28.1, 37.2, 28.1, text(size: 22pt, fill: ink(dark), texts.at(1)), anchor: horizon + left, shift: 4.7pt)
  } else {
    photo-box(0, 0, 50, 28.1, photos.at(0), dark)
    photo-box(50, 28.1, 50, 28.1, photos.at(1), dark)
    put(7.1, 28.1, 37.2, 28.1, text(size: 22pt, fill: ink(dark), texts.at(0)), anchor: horizon + left, shift: 4.7pt)
    put(57.1, 0, 37.2, 28.1, text(size: 22pt, fill: ink(dark), texts.at(1)), anchor: horizon + left, shift: 4.7pt)
  }
  layout-slide(self, config, dark, background, number: false, bodies: ([],))
})

/// Empty slide in the current colours ("2_Titulinė" / "3_Titulinė").
#let blank-slide(config: (:), dark: auto, ..bodies) = touying-slide-wrapper(self => {
  let dark = if dark == auto { self.store.dark } else { dark }
  layout-slide(self, config, dark, none, number: false, bodies: bodies)
})

// ------------------------------------------------------------------- theme
/// KTU theme, old style.
///
/// - dark: `true` for the black slides (default), `false` for the white ones
#let ktu-old-theme(dark: true, ..args, body) = {
  show: touying-slides.with(
    config-page(width: 960pt, height: 540pt, margin: 0pt, fill: paper(dark)),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      zero-margin-header: true,
      zero-margin-footer: true,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: ktu-fonts, size: 16pt, lang: "lt", fill: ink(self.store.dark))
        set par(leading: 0.59em, spacing: 8pt)
        set heading(numbering: "1.")
        set list(indent: 0pt, body-indent: 0.6em, spacing: 8pt)
        set enum(indent: 0pt, body-indent: 0.6em, spacing: 8pt)
        // Tables and charts (layouts "Lentelė_*"): thin outline, accent-coloured header row.
        set table(
          stroke: 0.75pt + ink(self.store.dark),
          inset: 7pt,
          align: left + horizon,
        )
        show table.cell.where(y: 0): set text(weight: "bold", fill: accent(self.store.dark))
        body
      },
      alert: (self: none, body) => text(fill: accent(self.store.dark), weight: "bold", body),
    ),
    config-colors(
      primary: ktu-yellow,
      neutral-lightest: white,
      neutral-darkest: black,
    ),
    config-store(dark: dark),
    ..args,
  )

  body
}
