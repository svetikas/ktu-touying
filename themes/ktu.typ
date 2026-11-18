// The new style KTU slide theme for Touying.
// Ported from the "Skaidrių šablonas LT" PowerPoint template.
//
// Usage:
//   #import "ktu.typ": *
//   #show: ktu-theme.with(config-info(title: [..], author: [..], date: datetime.today()))
//   #title-slide()
//   = Skyrius          // -> section slide
//   == Skaidrės pavadinimas
//   Turinys...
//
// Geometry note: the original deck is 1440 x 810 pt. Here the page is 720 x 405 pt,
// so every PowerPoint measurement was halved. `u` = 1 % of slide width.

#import "@preview/touying:0.8.0": *

// ---------------------------------------------------------------- constants
#let u = 7.2pt
#let ktu-blue = rgb("#4852C4") // accent used for blue titles / footers
#let ktu-navy = rgb("#172C51") // outline of the white title slide's icon box
#let ktu-fonts = ("Arial", "Liberation Sans", "Helvetica")
#let asset(name) = "assets/" + name

#let values-a = "ATSAKINGUMAS  |  PROFESIONALUMAS  |  INOVATYVUMAS  |  BENDRYSTĖ"
#let values-b = "TARPTAUTIŠKUMAS  |  TVARUMAS  |  TARPDISCIPLINIŠKUMAS  |  ANTREPRENERIŠKUMAS  |  ĮGALINANTI APLINKA"

// ------------------------------------------------------------------ pieces
/// Absolutely position content (coordinates in `u`, i.e. % of slide width).
#let at(x, y, body, w: auto, h: auto) = place(
  top + left,
  dx: x * u,
  dy: y * u,
  block(
    width: if w == auto { auto } else { w * u },
    height: if h == auto { auto } else { h * u },
    body,
  ),
)

/// The little "arrow pointing down-left" glyph.
#let arrow-glyph(size, color, thickness) = box(
  width: size * u,
  height: size * u,
  {
    let s = size * u
    let st = stroke(paint: color, thickness: thickness, cap: "round")
    place(line(start: (0pt, 0pt), end: (0pt, s), stroke: st))
    place(line(start: (0pt, s), end: (s, s), stroke: st))
    place(line(start: (s, 0pt), end: (0pt, s), stroke: st))
  },
)

/// Square with the arrow inside. `big: true` is the variant used on title slides.
#let icon(color, big: false, fill: none, thickness: 0.75pt) = {
  if big {
    at(88.37, 5.2, rect(
      width: 6.21 * u,
      height: 6.2 * u,
      stroke: thickness + color,
      fill: fill,
    ))
    at(90.18, 6.97, arrow-glyph(2.65, if fill == none { color } else { black }, thickness))
  } else {
    at(90.36, 5.12, rect(width: 4.24 * u, height: 4.23 * u, stroke: thickness + color))
    at(91.57, 6.36, arrow-glyph(1.81, color, thickness))
  }
}

/// Thin horizontal rule under the top margin.
#let top-rule(color) = at(5.4, 5.12, line(length: 89.19 * u, stroke: 0.75pt + color))

/// Footer with the university values.
#let values-footer(variant, color) = {
  let txt = if variant == "a" { values-a } else if variant == "b" { values-b } else { none }
  if txt != none {
    at(0, 49.83, align(center, text(size: 7.5pt, weight: "bold", fill: color, txt)), w: 100)
  }
}

/// Slide number, bottom right on the footer line. `show: auto` follows the theme's `slide-numbers` option.
#let page-number(self, color, show-it) = {
  let on = if show-it == auto { self.store.slide-numbers } else { show-it }
  if on {
    at(
      87.7,
      49.83,
      align(right, text(size: 7.5pt, weight: "bold", fill: color, context utils.slide-counter.display())),
      w: 6.15,
    )
  }
}

/// Slide title.
#let slide-title(self, color, x: 6.1, w: 80.4, title: auto, level: auto) = at(
  x,
  6.66,
  align(horizon + left, pad(bottom: 11.6pt, text(
    size: 22.5pt,
    fill: color,
    top-edge: "ascender",
    if title == auto {
      utils.display-current-heading(self: self, level: level, depth: self.slide-level)
    } else { title },
  ))),
  w: w,
  h: 5.17,
)

/// Numbered gradient circle (small variant sits next to the title).
#let circle-number(x, y, size, n, img) = {
  at(x, y, image(asset(img), width: size * u, height: size * u))
  at(x, y, align(center + horizon, text(size: 22.5pt, fill: white, n)), w: size, h: size)
}

// -------------------------------------------------------------- slide types

/// Standard content slide (white, top rule, arrow icon, title, values footer).
///
/// - title: override the heading as title
/// - blue: use the blue (#4852C4) variant of title + footer
/// - footer: "a", "b" or none; `auto` uses the theme default
/// - number: if given, puts the number in a gradient circle left of the title
/// - slide-number: show the page number bottom right (`auto` follows the theme option `slide-numbers`)
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  title: auto,
  blue: false,
  footer: auto,
  slide-number: auto,
  number: none,
  ..bodies,
) = touying-slide-wrapper(self => {
  let ink = if blue { ktu-blue } else { black }
  let footer-variant = if footer == auto { self.store.footer } else { footer }
  let background = {
    top-rule(black)
    if number == none { icon(black) }
    if number == none {
      slide-title(self, ink, title: title)
    } else {
      slide-title(self, ink, x: 14.9, w: 79.7, title: title)
      circle-number(5.4, 5.43, 6.2, number, "circle-small.png")
    }
    values-footer(footer-variant, ink)
  }
  // numbered layouts keep the line but have no arrow icon, as in the original
  let self = utils.merge-dicts(
    self,
    config-page(background: background, foreground: page-number(self, ink, slide-number)),
  )
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: body => {
      set text(fill: black)
      setting(body)
    },
    composer: composer,
    ..bodies,
  )
})

/// Three numbered columns (layouts 21 / 22).
///
/// `#three-numbers-slide(title: [..], (n: "1", heading: [..], body: [..]), ...)`
#let three-numbers-slide(
  config: (:),
  title: auto,
  blue: false,
  footer: auto,
  slide-number: auto,
  ..cols,
) = touying-slide-wrapper(self => {
  let ink = if blue { ktu-blue } else { black }
  let footer-variant = if footer == auto { none } else { footer }
  let xs = (5.4, 35.58, 65.75)
  let background = {
    top-rule(black)
    icon(black)
    slide-title(self, ink, title: title)
    values-footer(footer-variant, ink)
    for (i, c) in cols.pos().enumerate().slice(0, calc.min(3, cols.pos().len())) {
      circle-number(xs.at(i), 18.08, 8.25, c.at("n", default: str(i + 1)), "circle-large.png")
      at(
        xs.at(i),
        28.5,
        {
          set par(leading: 0.32em, spacing: 10pt)
          text(size: 14pt, weight: "bold", fill: ink, c.at("heading", default: []))
          parbreak()
          text(size: 14pt, c.at("body", default: []))
        },
        w: 22.1,
      )
    }
  }
  let self = utils.merge-dicts(self, config-page(background: background, foreground: page-number(self, ink, slide-number)))
  touying-slide(self: self, config: config, [])
})

/// White title slide: framed header, text on the left, building photo on the right.
/// Gradient title slide: pass `style: "gradient"`.
/// `blue: true` gives the blue-title variant of the white slide; `footer` is "a", "b" or none.
#let title-slide(
  config: (:),
  style: "white",
  footer: auto,
  title-size: auto,
  blue: false,
  ..args,
) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  let header-text = upper(self.store.institution)
  let author-line = {
    if info.at("author", default: none) != none { info.author }
    if info.at("author", default: none) != none and info.at("date", default: none) != none { [ · ] }
    if info.at("date", default: none) != none { utils.display-info-date(self) }
  }
  let background = if style == "white" {
    // frames
    at(5.17, 11.43, rect(width: 48.12 * u, height: 7.91 * u, stroke: 0.75pt + black))
    at(5.17, 19.34, rect(width: 48.12 * u, height: 30.64 * u, stroke: 0.75pt + black))
    at(53.29, 11.43, image(asset("title-photo.jpg"), width: 41.31 * u, height: 38.54 * u, fit: "cover"))
    at(
      5.17,
      11.43,
      align(center + horizon, text(size: 14.5pt, weight: "bold", header-text)),
      w: 48.12,
      h: 7.91,
    )
    at(
      7.31,
      21.55,
      text(
        size: if title-size == auto { 40pt } else { title-size },
        fill: if blue { ktu-blue } else { black },
        weight: "bold",
        info.title,
      ),
      w: 43.7,
      h: 22,
    )
    at(7.31, 44, text(size: 11pt, fill: black, author-line), w: 43.7, h: 4)
    icon(ktu-navy, big: true, fill: white, thickness: 0.75pt)
    values-footer(if footer == auto { none } else { footer }, black)
  } else {
    place(top + left, image(asset("bg-title.png"), width: 100 * u, height: 56.25 * u))
    at(5.4, 11.43, rect(width: 89.19 * u, height: 7.91 * u, stroke: 0.5pt + white))
    at(5.4, 19.34, rect(width: 89.19 * u, height: 28.23 * u, stroke: 0.5pt + white))
    at(
      5.4,
      11.43,
      align(left + horizon, pad(left: 2.95 * u, text(size: 15pt, weight: "bold", fill: white, upper(self.store.slogan)))),
      w: 89.19,
      h: 7.91,
    )
    at(
      7.5,
      21.2,
      text(
        size: if title-size == auto { 44pt } else { title-size },
        fill: white,
        weight: "bold",
        info.title,
      ),
      w: 85,
      h: 22,
    )
    at(7.5, 42.5, text(size: 12pt, fill: white, author-line), w: 85, h: 4)
    icon(white, big: true, thickness: 0.5pt)
    values-footer(if footer == auto { "a" } else { footer }, white)
  }
  let self = utils.merge-dicts(
    self,
    config-page(margin: 0pt, background: background),
  )
  touying-slide(self: self, config: config, [])
})

/// Section slide: gradient background, white title in the top-left, body text below it.
#let new-section-slide(config: (:), footer: auto, variant: "section", body) = touying-slide-wrapper(self => {
  let footer-variant = if footer == auto { self.store.footer } else { footer }
  let bg = if variant == "focus" { "bg-focus.jpg" } else { "bg-section.jpg" }
  let background = {
    place(top + left, image(asset(bg), width: 100 * u, height: 56.25 * u))
    top-rule(white)
    icon(white, thickness: 0.75pt)
    slide-title(self, white, level: 1)
    values-footer(footer-variant, white)
  }
  let self = utils.merge-dicts(
    self,
    config-page(background: background),
  )
  touying-slide(
    self: self,
    config: config,
    setting: body => {
      set text(fill: white, size: 18pt)
      body
    },
    body,
  )
})

/// Gradient slide with one big statement.
#let focus-slide(config: (:), footer: auto, body) = touying-slide-wrapper(self => {
  let footer-variant = if footer == auto { none } else { footer }
  let background = {
    place(top + left, image(asset("bg-focus.jpg"), width: 100 * u, height: 56.25 * u))
    values-footer(footer-variant, white)
  }
  let self = utils.merge-dicts(
    self,
    config-page(background: background),
  )
  touying-slide(
    self: self,
    config: config,
    setting: body => {
      set text(fill: white, size: 32pt, weight: "bold")
      align(center + horizon, body)
    },
    body,
  )
})

/// Up to four square pictures, each with a caption (layouts 23, 24, 25).
/// `style: "gradient"` (default) or `"white"`; `blue: true` for the blue title on the white one.
///
/// `#pictures-slide(title: [..], (image: image("a.jpg"), caption: [..]), ...)`
#let pictures-slide(
  config: (:),
  title: auto,
  style: "gradient",
  blue: false,
  footer: auto,
  slide-number: auto,
  ..items,
) = touying-slide-wrapper(self => {
  let footer-variant = if footer == auto { none } else { footer }
  let gradient = style == "gradient"
  let ink = if gradient { white } else if blue { ktu-blue } else { black }
  let text-ink = if gradient { white } else { black }
  let xs = (5.31, 28.48, 51.65, 74.81)
  let background = {
    if gradient { place(top + left, rotate(180deg, image(asset("bg-pictures.jpg"), width: 100 * u, height: 56.25 * u))) }
    at(5.31, 5.29, align(left + horizon, pad(bottom: 11.6pt, text(size: 22.5pt, fill: ink,
      if title == auto { utils.display-current-heading(self: self, depth: self.slide-level) } else { title },
    ))), w: 89.18, h: 5.17)
    for (i, it) in items.pos().enumerate().slice(0, calc.min(4, items.pos().len())) {
      at(xs.at(i), 14.58, block(
        width: 19.69 * u,
        height: 19.69 * u,
        clip: true,
        it.at("image", default: none),
      ))
      at(xs.at(i), 35.97, text(size: 12pt, fill: text-ink, it.at("caption", default: [])), w: 19.69)
    }
    values-footer(footer-variant, ink)
  }
  let self = utils.merge-dicts(self, config-page(background: background, foreground: page-number(self, ink, slide-number)))
  touying-slide(self: self, config: config, [])
})

/// Empty white slide ("Tuščia").
#let blank-slide(config: (:), ..bodies) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(self, config-page(background: none))
  touying-slide(self: self, config: config, ..bodies)
})

// ------------------------------------------------------------------- theme
/// KTU theme.
///
/// - footer: default values footer for content slides: "a", "b" or none
/// - institution: text shown in the header strip of the white title slide
/// - slogan: text shown in the header strip of the gradient title slide
#let ktu-theme(
  footer: "b",
  institution: "Kauno technologijos universitetas",
  slogan: "Už kiekvienos technologijos – žmogus",
  slide-numbers: true,
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      width: 720pt,
      height: 405pt,
      margin: (x: 6.15 * u, top: 15.63 * u, bottom: 9.1 * u),
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      zero-margin-header: true,
      zero-margin-footer: true,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: ktu-fonts, size: 18pt, lang: "lt")
        set par(leading: 0.32em, spacing: 0.64em)
        set list(indent: 0pt, body-indent: 5pt, spacing: 0.64em, marker: ([•], [•]))
        set enum(indent: 0pt, body-indent: 5pt, spacing: 0.64em)
        body
      },
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      primary: ktu-blue,
      neutral-lightest: white,
      neutral-darkest: black,
    ),
    config-store(footer: footer, institution: institution, slogan: slogan, slide-numbers: slide-numbers),
    ..args,
  )

  body
}
