#import "@preview/fontawesome:0.6.0"

// ==================================================
// =====  Global Styles & Colors  ===================
// ==================================================

#let primary_color = rgb("#2d3748")
#let secondary_color = rgb("#4a5568")
#let light_gray = rgb("#edf2f7")

#let setup(doc) = {
  set text(font: "Noto Sans", size: 9.5pt, fill: primary_color)
  set par(justify: true, leading: 0.6em, first-line-indent: 0pt)
  set page(
    paper: "a4",
    margin: (x: 1.5cm, y: 1cm),
    footer: text(size: 8pt, fill: silver)[
          Designed & Compiled with #text(fill: secondary_color, weight: "bold")[Typst]. 
          Source code: #link("https://github.com/darkard2003/resume")[github.com/darkard2003/resume]
        ]
      )
  doc
}

// ==================================================
// =====  Reusable Components  ======================
// ==================================================

// A styled pill/badge for displaying technologies
#let tech_pill(tech) = {
  box(
    inset: (x: 4pt, y: 1pt),
    radius: 4pt,
    fill: light_gray,
    text(tech, size: 7.5pt, weight: "bold", fill: secondary_color)
  )
}

// A horizontal list of technology pills
#let pills(technologies) = {
  for tech in technologies {
    tech_pill(tech)
    h(4pt)
  }
}

// A styled section title with a line underneath
#let section_title(title) = block(
  spacing: 1.2em,
  above: 1.6em,
  stack(
    spacing: 5pt, // Adjust this value for a tiny gap, or set to 0pt for no gap
    text(title, size: 14pt, weight: "bold", fill: primary_color),
    line(length: 100%, stroke: 0.5pt + primary_color)
  )
)

// The header component
#let header(name, contacts) = {
  grid(
    columns: (auto, 1fr, auto),
    column-gutter: 1.5em,
    // align: center + horizon,
    align: left + horizon,
    image("images/profile.jpg", width: 2cm),
    text(name, size: 20pt, weight: "bold"),
    align(left)[
      #text(size: 9pt, fill: secondary_color)[
        #stack(
          dir: ttb,
          spacing: 0.4em,
          link("mailto:" + contacts.email)[#fontawesome.fa-envelope() #contacts.email],
          link("tel:" + contacts.phone)[#fontawesome.fa-phone()  #contacts.phone],
          link(contacts.linkedin.url)[#fontawesome.fa-linkedin()  #contacts.linkedin.handle],
          link(contacts.github.url)[#fontawesome.fa-github() #contacts.github.handle],
          link(contacts.portfolio.url)[#fontawesome.fa-globe()  #contacts.portfolio.handle]
        )
      ]
    ]
  )
  line(length: 100%, stroke:1pt)
}

#let experience_entry(data) = block(below: 1.2em, {
  grid(
    columns: (1fr, auto),
    text(data.company, size: 11pt, weight: "bold"),
    text(data.start_date + " - " + data.end_date, size: 9pt, fill: secondary_color),
  )
  text(data.title, size: 10pt, style: "italic", fill: secondary_color)
  v(0.2em)
  pills(data.technologies)
  v(0.4em)
  list(indent: 8pt, body-indent: 5pt, spacing: 0.4em, ..data.accomplishments)
})

#let project_entry(data) = block(below: 1.2em, {
  stack(
    dir: ttb,
    spacing: 0.6em,
    link(data.url)[
      #fontawesome.fa-link(fill: secondary_color)
      #text(data.title, size: 11pt, weight: "bold"),
    ],
    v(0.4em),
    pills(data.technologies),  
    v(0.4em),
    data.description,
  )
})

// Component for a single education entry
#let education_entry(data) = block(below: 1.2em, {
  grid(
    columns: (1fr, auto),
    text(data.school, size: 11pt, weight: "bold"),
    text(data.start_date + " - " + data.end_date, size: 9pt, fill: secondary_color),
  )
  grid(
    columns: (1fr, auto),
    text(data.degree, size: 10pt, style: "italic", fill: secondary_color),
    if data.marks_type == "CGPA" {
      text(data.marks_type + ": " + str(data.marks), size: 9pt, weight: "bold")
    } else {
      text(str(data.marks) + "%", size: 9pt, weight: "bold")
    }
  )
})

// Component for the skills section
#let skills_section(data) = {
  grid(
    columns: (auto, 1fr),
    gutter: 1.5em,
    row-gutter: 0.6em,
    align: start,
    text("Languages", weight: "bold"),
    text(data.languages.join(", ")),
    text("Frameworks", weight: "bold"),
    text(data.frameworks.join(", ")),
  )
}

// ==================================================
// =====  Main Resume Layout Function  ==============
// ==================================================

#let show_resume(data) = {
  header(data.name, data.contacts)
  grid(
    columns: (1fr, 1fr),
    gutter: 1.5em,
    align: start,
    [
      #section_title("Experience")
      #for exp in data.experiences {
        experience_entry(exp)
      }
    ],
    [
      #section_title("Projects")
      #for p in data.projects {
        project_entry(p)
      }

      #section_title("Skills")
      #skills_section(data.skills)

      #section_title("Education")
      #for e in data.education {
        education_entry(e)
      }

      #section_title("Hobbies")
      #list(..data.hobbies)
    ]
  )


}
