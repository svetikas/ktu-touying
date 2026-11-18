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
// Space reserved above / below the body of content slides (in `u`). The title ends at 11.83u and the
// values footer starts at 49.3u, so these leave only a small gap on both sides.
#let content-top = 13.6 * u
#let content-bottom = 7.4 * u

/// Language dependent texts. `ktu-theme(lang: "lt" | "en")` picks one of these.
/// `values-a` is the 4-value footer, `values-b` the 5-value one (as in the PowerPoint layouts).
#let ktu-strings = (
  lt: (
    institution: "Kauno technologijos universitetas",
    slogan: "Už kiekvienos technologijos – žmogus",
    values-a: "ATSAKINGUMAS  |  PROFESIONALUMAS  |  INOVATYVUMAS  |  BENDRYSTĖ",
    values-b: "TARPTAUTIŠKUMAS  |  TVARUMAS  |  TARPDISCIPLINIŠKUMAS  |  ANTREPRENERIŠKUMAS  |  ĮGALINANTI APLINKA",
  ),
  en: (
    institution: "Kaunas University of Technology",
    slogan: "Human side of technology",
    values-a: "RESPONSIBILITY  |  PROFESSIONALISM  |  INNOVATION  |  COMMUNITY",
    values-b: "INTERNATIONALISATION  |  SUSTAINABILITY  |  INTERDISCIPLINARITY  |  ENTREPRENEURSHIP  |  ENABLING ENVIRONMENT",
  ),
)
// kept for backwards compatibility
#let values-a = ktu-strings.lt.values-a
#let values-b = ktu-strings.lt.values-b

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
#let values-footer(self, variant, color) = {
  let strings = ktu-strings.at(self.store.lang)
  let txt = if variant == "a" { strings.values-a } else if variant == "b" { strings.values-b } else { none }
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
#let slide-title(self, color, x: 6.1, w: 80.4, title: auto, level: auto, bold: false, prefix: none) = at(
  x,
  6.66,
  align(horizon + left, pad(bottom: 11.6pt, text(
    size: 22.5pt,
    fill: color,
    weight: if bold { "bold" } else { "regular" },
    top-edge: "ascender",
    {
      // optional black prefix, e.g. a section number: `§3.2.1  Title`
      if prefix != none { text(fill: black, prefix); h(0.35em) }
      if title == auto {
        utils.display-current-heading(self: self, level: level, depth: self.slide-level)
      } else { title }
    },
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
/// - bold-title: bold title (`auto` follows the theme option `bold-titles`)
/// - prefix: black text in front of the title, e.g. `[§3.2.1]` (looks best with `blue: true, bold-title: true`)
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
  bold-title: auto,
  prefix: none,
  ..bodies,
) = touying-slide-wrapper(self => {
  let ink = if blue { ktu-blue } else { black }
  let footer-variant = if footer == auto { self.store.footer } else { footer }
  let bold = if bold-title == auto { self.store.bold-titles } else { bold-title }
  let background = {
    top-rule(black)
    if number == none { icon(black) }
    if number == none {
      slide-title(self, ink, title: title, bold: bold, prefix: prefix)
    } else {
      slide-title(self, ink, x: 14.9, w: 79.7, title: title, bold: bold, prefix: prefix)
      circle-number(5.4, 5.43, 6.2, number, "circle-small.png")
    }
    values-footer(self, footer-variant, ink)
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
    values-footer(self, footer-variant, ink)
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
    at(7.31, 34, align(bottom + left, text(size: 11pt, fill: black, author-line)), w: 43.7, h: 14.2)
    icon(ktu-navy, big: true, fill: white, thickness: 0.75pt)
    values-footer(self, if footer == auto { none } else { footer }, black)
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
    at(7.5, 33, align(bottom + left, text(size: 12pt, fill: white, author-line)), w: 85, h: 13.5)
    icon(white, big: true, thickness: 0.5pt)
    values-footer(self, if footer == auto { "a" } else { footer }, white)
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
    values-footer(self, footer-variant, white)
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
    values-footer(self, footer-variant, white)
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
    values-footer(self, footer-variant, ink)
  }
  let self = utils.merge-dicts(self, config-page(background: background, foreground: page-number(self, ink, slide-number)))
  touying-slide(self: self, config: config, [])
})

/// Empty white slide ("Tuščia").
#let blank-slide(config: (:), ..bodies) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(self, config-page(background: none))
  touying-slide(self: self, config: config, ..bodies)
})

// ------------------------------------------------------- content components
// Building blocks for the body of a normal `slide`. They are plain functions, so they
// can be combined freely, e.g. `#slide(title: [..])[#split-columns(..)]`.

/// Bold accent-coloured term followed by a dash and a description: `Žodininė ataka – ...`.
/// Typically used as a one-line remark under a table.
#let note-line(term, body, color: ktu-blue, dash: [ – ], size: 11pt) = text(size: size, {
  text(fill: color, weight: "bold", term)
  dash
  body
})

/// Blue banner with a bold white statement
#let callout(body, fill: ktu-blue, color: white, size: 12.5pt) = block(
  width: 100%,
  fill: fill,
  inset: (x: 14pt, y: 13pt),
  text(size: size, weight: "bold", fill: color, body),
)

/// KTU table: blue header row with white bold text, thin grey row separators,
/// bold first column.
///
/// `#ktu-table(columns: (38%, 1fr), header: ([Nustatymas], [Aprašymas]), [a], [b], [c], [d])`
///
/// - columns: column sizes; `auto` makes all columns equally wide
/// - header: array of header cells (or `none` for a table without a header row)
/// - variant: `"nice"` (roomy, default) or `"compact"` (smaller text and padding for big tables)
/// - first-col-bold: bold first column
/// - size, inset: override the text size / cell padding of the chosen variant
/// - align: cell alignment (anything `table(align: ..)` accepts, e.g. a function `(x, y) => ..`)
/// - header-fill: header background
/// - cells: the body cells, row by row
#let ktu-table(
  columns: auto,
  header: none,
  variant: "nice",
  first-col-bold: true,
  size: auto,
  inset: auto,
  align: left + horizon,
  header-fill: ktu-blue,
  ..cells,
) = {
  assert(variant in ("nice", "compact"), message: "ktu-table: variant must be \"nice\" or \"compact\"")
  let compact = variant == "compact"
  let size = if size != auto { size } else if compact { 10.5pt } else { 11.5pt }
  let inset = if inset != auto { inset } else if compact { (x: 8pt, y: 5.5pt) } else { (x: 10pt, y: 9pt) }
  let n = if columns == auto {
    if header != none { header.len() } else { 1 }
  } else if type(columns) == array { columns.len() } else { columns }
  let cols = if columns == auto { (1fr,) * n } else { columns }
  let has-header = header != none
  set text(size: size)
  show strong: it => text(fill: black, weight: "bold", it.body) // touying colours `*bold*` with the accent colour
  show table.cell: it => if first-col-bold and it.x == 0 { set text(weight: "bold"); it } else { it }
  show table.cell.where(y: 0): it => if has-header { set text(fill: white, weight: "bold"); it } else { it }
  table(
    columns: cols,
    inset: inset,
    align: align,
    fill: (x, y) => if has-header and y == 0 { header-fill } else { none },
    stroke: (x, y) => if has-header and y == 0 { none } else { (bottom: 0.5pt + luma(165)) },
    ..if has-header { (table.header(..header),) } else { () },
    ..cells,
  )
}

/// Column heading: bold text with a thick rule under it.
/// Default accent is blue; use `color: black` for the neutral variant.
#let col-heading(body, color: ktu-blue, size: 14pt) = block(
  width: 100%,
  stroke: (bottom: 1.5pt + color),
  inset: (bottom: 5pt),
  above: 0pt,
  below: 9pt,
  text(size: size, weight: "bold", fill: color, body),
)

/// Two (or more) columns, each with a heading underlined in an accent colour.
/// Colours cycle through `colors` (blue, black by default, like the original deck).
///
/// `#split-columns((heading: [A], body: [..]), (heading: [B], body: [..]))`
#let split-columns(
  ..cols,
  colors: (ktu-blue, black),
  gutter: 5 * u,
  size: 12pt,
  bullet-color: ktu-blue,
) = {
  let cs = cols.pos()
  grid(
    columns: (1fr,) * cs.len(),
    column-gutter: gutter,
    ..cs.enumerate().map(((i, c)) => {
      let color = colors.at(calc.rem(i, colors.len()))
      block({
        col-heading(c.at("heading", default: []), color: color)
        set text(size: size)
        show strong: it => text(fill: black, weight: "bold", it.body) // touying colours `*bold*` with the accent colour
        set list(marker: text(fill: bullet-color)[•])
        c.at("body", default: [])
      })
    }),
  )
}

/// Columns with a thick accent rule on top, a heading and a short text.
///
/// `#numbered-columns((heading: [..], body: [..]), ...)`; `n:` overrides the automatic number.
///
/// - variant: `"nice"` shows a big bold number above every heading (as in the original deck);
///   `"compact"` leaves the numbers out and uses bigger text, e.g. for "key points" under a lead-in sentence
/// - numbers: force the numbers on or off regardless of the variant
#let numbered-columns(
  ..cols,
  variant: "nice",
  numbers: auto,
  accent: ktu-blue,
  gutter: 5 * u,
) = {
  assert(variant in ("nice", "compact"), message: "numbered-columns: variant must be \"nice\" or \"compact\"")
  let compact = variant == "compact"
  let show-numbers = if numbers == auto { not compact } else { numbers }
  let cs = cols.pos()
  grid(
    columns: (1fr,) * cs.len(),
    column-gutter: gutter,
    ..cs.enumerate().map(((i, c)) => block(
      width: 100%,
      stroke: (top: (if compact { 2.5pt } else { 3pt }) + accent),
      inset: (top: if compact { 9pt } else { 10pt }),
      {
        set par(leading: 0.4em, spacing: if compact { 6pt } else { 7pt })
        show strong: it => text(fill: black, weight: "bold", it.body) // touying colours `*bold*` with the accent colour
        if show-numbers {
          text(size: 40pt, weight: "bold", fill: accent, c.at("n", default: str(i + 1)))
          v(if compact { 2pt } else { 6pt })
        }
        text(size: if compact { 14pt } else { 14.5pt }, weight: "bold", c.at("heading", default: []))
        v(if compact { 1pt } else { 4pt })
        text(size: if compact { 12pt } else { 10pt }, c.at("body", default: []))
      },
    )),
  )
}

/// Term / description list: every item has a vertical accent bar on the left, the term
/// (bold, optionally numbered) on the left and its description on the right.
///
/// `#bar-list(([Pirma sąvoka], [Aprašymas]), ([Antra sąvoka], [Aprašymas]))`
///
/// - variant: `"nice"` has tall rows, grey separators and a blue number in front of the term
///   (as in the original deck); `"compact"` has tight rows without separators
/// - numbered: prefix terms with `1.`, `2.`, ...
/// - separators: grey line under each item (`auto`: on for `"nice"`)
#let bar-list(
  ..items,
  variant: "nice",
  accent: ktu-blue,
  term-width: auto,
  numbered: true,
  separators: auto,
) = {
  assert(variant in ("nice", "compact"), message: "bar-list: variant must be \"nice\" or \"compact\"")
  let compact = variant == "compact"
  let lines = if separators == auto { not compact } else { separators }
  let term-width = if term-width != auto { term-width } else if compact { 36% } else { 44% }
  let pad-y = if compact { 6pt } else { 15pt }
  let its = items.pos()
  show strong: it => text(fill: black, weight: "bold", it.body) // touying colours `*bold*` with the accent colour
  grid(
    columns: (term-width, 1fr),
    row-gutter: if compact { 12pt } else { 8pt },
    inset: (x, y) => if x == 0 { (left: 9pt, right: 6pt, y: pad-y) } else { (left: 6pt, y: pad-y) },
    stroke: (x, y) => (
      left: if x == 0 { 2.5pt + accent } else { none },
      bottom: if lines { 0.75pt + luma(150) } else { none },
    ),
    align: left + horizon,
    ..its
      .enumerate()
      .map(((i, it)) => (
        text(size: if compact { 12.5pt } else { 14pt }, weight: "bold", {
          if numbered { text(fill: accent, [#(i + 1).]); h(0.3em) }
          it.at(0)
        }),
        text(size: if compact { 10.5pt } else { 11pt }, it.at(1)),
      ))
      .flatten(),
  )
}

/// Chapter slide: white, top rule + arrow icon, big title (number black, text blue),
/// short blue rule and an optional note line below ("Teorinis pagrindas – ...").
///
/// `#chapter-slide(number: [3.], title: [OS saugos auditas], note: (term: [Teorinis pagrindas], body: [...]))`
///
/// - number: chapter number, written as it should appear (e.g. `[3.]`)
/// - title: chapter title
/// - note: content, or a `(term: .., body: ..)` dictionary rendered like `note-line`
#let chapter-slide(
  config: (:),
  number: none,
  title: auto,
  note: none,
  blue: true,
  footer: auto,
  slide-number: auto,
) = touying-slide-wrapper(self => {
  let ink = if blue { ktu-blue } else { black }
  let footer-variant = if footer == auto { self.store.footer } else { footer }
  let heading-body = if title == auto {
    utils.display-current-heading(self: self, level: 1, depth: self.slide-level)
  } else { title }
  let background = {
    top-rule(black)
    icon(black)
    at(
      6.1,
      12,
      align(bottom + left, text(size: 28pt, weight: "bold", fill: ink, {
        if number != none { text(fill: black, number); h(0.3em) }
        heading-body
      })),
      w: 85,
      h: 15,
    )
    at(6.1, 29.2, line(length: 11.5 * u, stroke: 2.25pt + ktu-blue))
    if note != none {
      at(6.1, 31.6, text(size: 12pt, if type(note) == dictionary { note-line(note.term, note.body, size: 12pt) } else { note }), w: 85)
    }
    values-footer(self, footer-variant, ink)
  }
  let self = utils.merge-dicts(
    self,
    config-page(background: background, foreground: page-number(self, ink, slide-number)),
  )
  touying-slide(self: self, config: config, [])
})

// ------------------------------------------------------------------- theme
/// KTU theme.
///
/// - footer: default values footer for content slides: "a", "b" or none
/// - margin-top, margin-bottom: space kept free above / below the body of content slides
///   (defaults: just under the title and just above the footer)
/// - bold-titles: make the titles of content slides bold by default
/// - lang: "lt" (default) or "en"; selects the text language and the institution / slogan / values footer texts
/// - institution: text shown in the header strip of the white title slide (`auto` follows `lang`)
/// - slogan: text shown in the header strip of the gradient title slide (`auto` follows `lang`)
#let ktu-theme(
  footer: "b",
  lang: "lt",
  institution: auto,
  slogan: auto,
  slide-numbers: true,
  bold-titles: false,
  margin-top: content-top,
  margin-bottom: content-bottom,
  ..args,
  body,
) = {
  assert(lang in ktu-strings, message: "ktu-theme: lang must be one of " + ktu-strings.keys().join(", "))
  let strings = ktu-strings.at(lang)
  show: touying-slides.with(
    config-page(
      width: 720pt,
      height: 405pt,
      margin: (x: 6.15 * u, top: margin-top, bottom: margin-bottom),
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      zero-margin-header: true,
      zero-margin-footer: true,
      show-strong-with-alert: false, // `*bold*` stays black; use #alert[..] for the accent colour
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: ktu-fonts, size: 18pt, lang: self.store.lang)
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
    config-store(
      footer: footer,
      lang: lang,
      institution: if institution == auto { strings.institution } else { institution },
      slogan: if slogan == auto { strings.slogan } else { slogan },
      slide-numbers: slide-numbers,
      bold-titles: bold-titles,
    ),
    ..args,
  )

  body
}
