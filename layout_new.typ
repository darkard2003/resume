#import "@preview/fontawesome:0.6.0"

#let primary_color = rgb("#1a202c") 
#let secondary_color = rgb("#4a5568")
#let accent_color = rgb("#3182ce") 
#let light_gray = rgb("#f7fafc")

#let setup(doc) = {
  set text(font: "Noto Sans", size: 9pt, fill: primary_color) 
  set par(justify: true, leading: 0.45em)
   
  set page(
    paper: "a4", 
    margin: (x: 1.25cm, top: 0.75cm, bottom: 0.75cm),
    footer: text(size: 7pt, fill: secondary_color)[
      Designed & Compiled with #text(fill: secondary_color, weight: "bold")[Typst]. 
      Source code: #link("https://github.com/darkard2003/resume")[github.com/darkard2003/resume]
    ]
  )
  doc
}

#let section_title(title) = block(
  spacing: 0.5em, 
  above: 0.8em,   
  below: 0.5em,   
  stack(
    spacing: 2pt,
    text(title, size: 11pt, weight: "extrabold", fill: primary_color),
    line(length: 100%, stroke: 0.5pt + secondary_color)
  )
)

#let tech_pill(tech) = box(
  inset: (x: 3pt, y: 0pt),
  outset: (y: 1pt),
  radius: 2pt,
  fill: rgb("#edf2f7"),
  text(tech, size: 7pt, weight: "bold", fill: secondary_color)
)

#let header(name, contacts) = {
  grid(
    columns: (1fr, auto),
    gutter: 15pt,
    stack(
      dir: ttb,
      spacing: 8pt,
      text(name, size: 24pt, weight: "extrabold"),
      grid(
        columns: (auto, auto),
        column-gutter: 2em,
        row-gutter: 0.5em,
        link("mailto:" + contacts.email)[#text(size: 8.5pt, fill: secondary_color)[#fontawesome.fa-envelope() #contacts.email]],
        link("tel:" + contacts.phone)[#text(size: 8.5pt, fill: secondary_color)[#fontawesome.fa-phone() #contacts.phone]],
        link(contacts.linkedin.url)[#text(size: 8.5pt, fill: secondary_color)[#fontawesome.fa-linkedin() #contacts.linkedin.handle]],
        link(contacts.github.url)[#text(size: 8.5pt, fill: secondary_color)[#fontawesome.fa-github() #contacts.github.handle]],
        link(contacts.portfolio.url)[#text(size: 8.5pt, fill: secondary_color)[#fontawesome.fa-globe() #contacts.portfolio.handle]],
      )
    ),
    
    image("images/profile.jpg", width: 2.2cm) 
  )
}

#let experience_entry(data) = block(below: 0.65em, breakable: false)[ 
  #v(0.2em)
  #grid(
    columns: (1fr, auto),
    text(data.company, weight: "bold", size: 9.5pt),
    text(data.start_date + " – " + data.end_date, size: 8pt, fill: secondary_color)
  )
  #v(-0.2em)
  #text(data.title, style: "italic", size: 9pt)
  #v(0.1em)
  #list(
    indent: 8pt,
    body-indent: 5pt,
    spacing: 0.35em, 
    ..data.accomplishments.map((item)=> eval(item, mode: "markup"))
  )
]

#let important_project(data) = block(
  stroke: (left: 2pt + light_gray),
  inset: (left: 8pt),
  below: 0.8em, 
  breakable: false,
  {
    grid(
      columns: (1fr, auto),
      link(data.url)[#text(data.title, weight: "bold", fill: primary_color) #fontawesome.fa-external-link(size: 6pt)],
    )
    v(0.2em)
    text(data.technologies.join(" • "), size: 7.5pt, fill: secondary_color, style: "italic")
    v(0.2em)
    list(
      indent: 8pt,
      body-indent: 5pt,
      spacing: 0.35em, 
      ..data.key_points.map((item)=> eval(item, mode: "markup"))
    )
  }
)

#let project_card(data) = block(
  stroke: (left: 2pt + light_gray), 
  inset: (left: 8pt),
  below: 0.8em, 
  breakable: false,
  {
    grid(
      columns: (1fr, auto),
      link(data.url)[#text(data.title, weight: "bold", fill: primary_color) #fontawesome.fa-external-link(size: 6pt)],
    )
    v(0.2em)
    
    text(data.technologies.join(" • "), size: 7.5pt, fill: secondary_color, style: "italic")
    v(0.2em)
    text(data.description, size: 8.5pt)
  }
)

#let education_entry(data) = block(below: 0.5em)[
  #grid(
    columns: (1fr, auto),
    text(data.school, weight: "bold", size: 9.5pt),
    text(data.start_date + " – " + data.end_date, size: 8pt, fill: secondary_color)
  )
  #text(data.degree, size: 9pt, style: "italic") 
  #if data.marks_type == "CGPA" [ • CGPA: #data.marks ]
]


#let show_resume(data) = {
  header(data.name, data.contacts)
  
  section_title("Technical Skills")
  v(0.1em)
  text(size: 9pt)[
    *Languages:* #data.skills.languages.join(", ") \
    *Frameworks & Tools:* #data.skills.frameworks.join(", ") 
  ]

  v(0.3em)
  section_title("Professional Experience")
  v(0.1em)
  for exp in data.experiences {
    experience_entry(exp)
  }

  v(0.3em)
  section_title("Key Projects")
  v(0.1em)
  for mp in data.major_projects {
      important_project(mp)
  }
  grid(
    columns: (1fr, 1fr),
    gutter: 1em, 
    ..data.projects.map(p => project_card(p)) 
  )

  v(0.3em)
  section_title("Education")
  v(0.1em)
  for edu in data.education {
    education_entry(edu)
  }

  v(0.3em)
  section_title("Hobbies & Interests")
  v(0.1em)
  text(data.hobbies.join(" • "), size: 9pt)
}
