// 1) Цветовая палитра

#let palette = (
  ink: black,
  muted: rgb("#4B5563"),
  rule: rgb("#E5E7EB"),

  blue: (
    line: rgb("#3B82F6"),
    fill: rgb("#EFF6FF"),
    title: rgb("#1E3A8A"),
  ),
  green: (
    line: rgb("#22C55E"),
    fill: rgb("#F0FDF4"),
    title: rgb("#166534"),
  ),
  orange: (
    line: rgb("#F59E0B"),
    fill: rgb("#FFFBEB"),
    title: rgb("#B45309"),
  ),
  purple: (
    line: purple,
    fill: luma(95%),
    title: black,
  ),
  red: (
    line: maroon,
    fill: luma(95%),
    title: maroon,
  ),
  gray: (
    line: rgb("#4B5563"),
    fill: luma(95%),
    title: rgb("#4B5563"),
  ),
)

// 2) Универсальный блок и его подвиды

#let box(
  body,
  title: none,
  indent-line-color: palette.blue.line,
  fill: palette.blue.fill,
  title-color: auto,
  indent-line-width: 2pt,
  inset: (x: 12pt, y: 9pt),
  radius: 2pt,
  breakable: true,
) = block(
  width: 100%,
  above: 0.85em,
  below: 0.85em,
  fill: fill,
  stroke: (left: indent-line-color + indent-line-width),
  inset: inset,
  radius: radius,
  breakable: breakable,
)[
  #if title != none and title != [] and title != "" {
    block(above: 0pt, below: 0.4em, sticky: true)[
      #text(
        weight: "bold",
        fill: if title-color == auto { indent-line-color } else { title-color },
      )[#title]
    ]
  }
  #body
]


#let definition = box.with(
  indent-line-color: palette.green.line, fill: palette.green.fill,
  title-color: palette.green.title,
)
#let theorem = box.with(
  indent-line-color: palette.blue.line, fill: palette.blue.fill,
  title-color: palette.blue.title,
)
#let warning = box.with(
  indent-line-color: palette.orange.line, fill: palette.orange.fill,
  title-color: palette.orange.title,
)
#let note = box.with(
  indent-line-color: palette.purple.line, fill: palette.purple.fill,
  title-color: palette.purple.title,
)

#let proof = box.with(
  indent-line-color: palette.gray.line, fill: palette.gray.fill,
  title-color: palette.gray.title,
)

#let separating_line = line(
  length: 100%, 
  stroke: (paint: maroon, thickness: 2pt, cap: "round")
)


// 3) Универсальный заголовк и его подвиды

#let section(
  body,
  level: 1,
  outlined: true,
  numbering: auto,
  bookmarked: auto,
) = {
  let options = (
    level: level,
    outlined: outlined,
    bookmarked: bookmarked,
  )
  if numbering != auto {
    let format = if type(numbering) == content or type(numbering) == int {
      (..numbers) => [#numbering]
    } else {
      numbering
    }
    options.insert("numbering", format)
  }
  heading(..options, body)
}

#let subsection = section.with(level: 2)
#let subsubsection = section.with(level: 3)

// 4) Универсальная титульная страница


#let title-page(
  title,
  subtitle: none,
  right-block: none,
  bottom: none,
  title-font: "DejaVu Sans",
  title-size: 30pt,
  accent: palette.blue.title,
) = {
  set page(header: none, footer: none)
  set par(justify: false, first-line-indent: 0pt)
  v(32mm)
  align(center)[
    #text(font: title-font, size: title-size, weight: "bold", fill: accent)[#title]
    #if subtitle != none and subtitle != [] {
      v(8mm)
      text(size: 15pt, fill: palette.muted)[#subtitle]
    }
    #v(10mm)
    #line(length: 28mm, stroke: 0.8pt + palette.rule)
  ]
  if right-block != none and right-block != [] {
    v(24mm)
    align(right)[#block(width: 65%, right-block)]
  }
  if bottom != none and bottom != [] {
    v(1fr)
    align(center, text(size: 10pt, fill: palette.muted, bottom))
  }
  pagebreak()
}

// 5) Орекстратор проекта


#let project(
  body,
  title: [Конспект],
  subtitle: none,
  right-block: none,
  cover-bottom: none,
  cover: true,
  with-outline: true,
  outline-title: [Содержание],
  outline-depth: 3,
  heading-numbering: "1.1",
  font: "New Computer Modern",
  heading-font: "DejaVu Sans",
  font-size: 11pt,
  title-size: 30pt,
  lang: "ru",
  paper: "a4",
  margin: (left: 22mm, right: 20mm, top: 20mm, bottom: 22mm),
  accent: palette.blue.title,
  running-title: none,
  footer: true,
  metadata-title: none,
  authors: (),
) = {

  let document-options = (author: authors)
  if metadata-title != none { document-options.insert("title", metadata-title) }
  set document(..document-options)
  set text(font: font, size: font-size, lang: lang, fill: palette.ink, hyphenate: true)
  set par(justify: true, leading: 0.62em, spacing: 0.72em, first-line-indent: 0pt)
  set page(
    paper: paper,
    margin: margin,
    numbering: "1",
    header: none,
    footer: if footer {
      context {
        set text(font: heading-font, size: 8pt, fill: palette.muted)
        line(length: 100%, stroke: 0.45pt + palette.rule)
        v(2.5mm)
        if running-title == none {
          align(center, counter(page).display("1 / 1", both: true))
        } else {
          grid(columns: (1fr, auto), column-gutter: 8pt,
            running-title, counter(page).display("1 / 1", both: true))
        }
      }
    } else { none },
  )
  set heading(numbering: heading-numbering)
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.35em)
  set enum(indent: 0pt, body-indent: 0.6em, spacing: 0.35em)
  show raw: set text(font: "DejaVu Sans Mono", size: 0.84em)
  show raw.where(block: true): set block(
    fill: palette.gray.fill, inset: 10pt, radius: 2pt, width: 100%,
  )
  set table(inset: 6pt, stroke: 0.45pt + palette.rule)
  show table.cell.where(y: 0): set text(weight: "bold")
  show table.cell.where(y: 0): set table.cell(fill: palette.gray.fill)


  show heading: it => context {
    let prefix = if it.numbering != none {
      numbering(it.numbering, ..counter(heading).at(it.location()))
    } else { none }
    let title-content = if prefix == none { it.body } else {
      grid(columns: (auto, 1fr), column-gutter: 0.6em, prefix, it.body)
    }
    let is-toc = it.has("label") and it.label == <notes-toc>
    let visible = if with-outline and not is-toc {
      link(<notes-toc>, title-content)
    } else { title-content }
    block(
      width: 100%, sticky: true,
      above: if it.level == 1 { 1.5em } else { 1.15em },
      below: 0.65em,
    )[
      #text(
        font: heading-font,
        size: if it.level == 1 { 18pt } else if it.level == 2 { 13pt } else { 11pt },
        weight: "bold",
        hyphenate: false,
        fill: if it.level == 1 { accent } else { palette.ink },
      )[#visible]
    ]
  }


  show outline.entry: it => {
    block(above: if it.level == 1 { 0.65em } else { 0.3em }, below: 0pt)[
      #text(weight: if it.level == 1 { "bold" } else { "regular" })[
        #link(it.element.location(), it.indented(it.prefix(), it.inner()))
      ]
    ]
  }

  if cover {
    title-page(title, subtitle: subtitle, right-block: right-block,
      bottom: cover-bottom, title-font: heading-font,
      title-size: title-size, accent: accent)
  }
  if with-outline {
    [
      #set page(header: none, footer: none)
      #heading(level: 1, numbering: none, outlined: false, bookmarked: true,
        outline-title) <notes-toc>
      #v(3mm)
      #outline(title: none, depth: outline-depth, indent: auto)
      #pagebreak()
    ]
  }
  body
}


// Математика
#let intlim(sign, b: none, t: none) = {
  math.attach(math.limits(sign), b: b, t: t)
}