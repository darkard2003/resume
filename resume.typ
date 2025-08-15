#import "@preview/fontawesome:0.6.0"

// ==================================================
// =====   Global Styles   ==========================
// ==================================================

#let primary_color = rgb("#2d3748")
#let secondary_color = rgb("#4a5568")

#set text(
  font: "Noto Sans",
  size: 9pt,
)
#set par(justify: true, spacing: 1em)
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2cm),
)


// ==================================================
// =====   Resume Data   ============================
// ==================================================

#let resume_data = (
  name: "Kaushik Chowdhury",
  contacts: (
    email: "kaushikchowdhury231@gmail.com",
    phone: "+91 6291920532",
    linkedin: (
      handle: "Kaushik Chowdhury",
      url: "https://www.linkedin.com/in/darkard2003/"
    ),
    github: (
      handle: "@darkard2003",
      url: "https://github.com/darkard2003"
    )
  ),
  summary: [
        Highly motivated developer with 2+ years of experience in creating robust mobile applications with Flutter and Dart. Proficient in back-end development with Go, designing and implementing scalable services and APIs. Seeking to leverage technical skills and a passion for innovation in a challenging software development role.
  ],
  experiences: (
    (
      title: "Flutter Developer",
      company: "Metarizz",
      start_date: "Feb 2025",
      end_date: "Aug 2025",
      technologies: (
        "WEB3",
        "MVVM",
        "Flutter",
        "Dart",
        "Firebase",
      ),
      acomplishments: (
        "Engineered pixel-perfect, cross-platform user interfaces for both Android and iOS using Flutter and Dart.",
        "Integrated decentralized Web3 authentication to enhance application security and user privacy.",
        "Architected a scalable state management system using Provider and the MVVM pattern for predictable application behavior.",
        "Designed and deployed a custom authentication backend using Firebase Cloud Functions.",
        "Developed robust, serverless backend services with TypeScript-based Cloud Functions.",
        "Authored custom Command-Line Interface (CLI) tools to automate repetitive tasks and improve workflow efficiency.",
        "Wrote robust CI/CD pipelines to streamline deployment and ensure application reliability.",
      )
    ),
    (
      title: "Flutter Developer",
      company: "Freelance",
      start_date: "Nov 2024",
      end_date: "Feb 2025",
      technologies: (
        "Flutter",
        "Dart",
        "Firebase",
      ),
      acomplishments: (
        "Delivered intuitive and visually appealing user interfaces for Android and iOS applications using Flutter.",
        "Leveraged Firebase services, including Firestore and Authentication, to enable real-time data synchronization and secure user access.",
        "Ensured a seamless user experience across a wide range of devices by building highly responsive and adaptive layouts.",
      )
    ),
    (
      title: "Flutter Developer",
      company: "Metarizz",
      start_date: "Jan 2023",
      end_date: "Oct 2023",
      technologies: (
        "Flutter",
        "Dart",
        "Firebase",
        "MVVM",
        "BLoC",
        "Python"
      ),
      acomplishments: (
        "Constructed high-fidelity, performant user interfaces for Android and iOS platforms with Flutter and Dart.",
        "Utilized Firebase for core functionalities, implementing real-time data synchronization and secure user authentication.",
        "Engineered a durable and maintainable state management framework by applying the MVVM architectural pattern.",
        "Implemented a sophisticated user session and login management system utilizing the BLoC pattern for a clear separation of concerns.",
        "Developed Python scripts to automate build processes and reduce manual effort.",
        "Created custom CLI tools to streamline development workflows and automate repetitive coding tasks.",
        "Integrated third-party and internal RESTful APIs to ensure seamless data exchange between the client and server.",
        "Collaborated effectively with a cross-functional team of designers and backend engineers to define, design, and ship new features.",
        "Contributed to and utilized CI/CD pipelines for automated testing and deployment, improving delivery speed and application reliability.",
      ),
    ),
  ),
)

// ==================================================
// =====   Resume Components   ======================
// ==================================================

#let sep = line(
  length: 100%,
  stroke: 0.5pt,
)

#let section(title) = {
  text(
    title,
    size: 14pt,
    weight: "bold",
    fill: primary_color,
  )
  line(
    length: 100%,
    stroke: 0.3pt + primary_color,
  )
}

#let experience(data) = {
  grid(
    columns: (1fr, auto),
    align: (left, left),
    text(data.title + " | " + data.company, size: 12pt, weight: "bold", fill: primary_color),
    text(data.start_date + " - " + data.end_date, size: 10pt, fill: secondary_color),
  )

  for tech in data.technologies {
    text(tech + " ", size: 9pt, fill: secondary_color)
  }

  list(
    marker: "-",
    indent: 2pt,
    ..data.acomplishments.map(ac => text(ac + " ", size: 9pt, fill: secondary_color))
  )
}


// ==================================================
// =====   Resume Header   ==========================
// ==================================================

#grid(
  columns: (1fr, auto),
  align: (left, left),
  stack(
    text(
      resume_data.name,
      size: 18pt,
      weight: "bold",
      fill: primary_color,
    ),
  ),
  text(
    size: 10pt,
    fill: secondary_color,
    list(
      marker: none,
      spacing: 0.3em,
      link(
        resume_data.contacts.email,
        [
          #fontawesome.fa-envelope() #text(resume_data.contacts.email)
        ]
      ),
      link(
        resume_data.contacts.phone,
        [
          #fontawesome.fa-phone() #text(resume_data.contacts.phone)
        ]
      ),
      link(
        resume_data.contacts.linkedin.url,
        [
          #fontawesome.fa-linkedin() #text(resume_data.contacts.linkedin.handle)
        ]
      ),
      link(
        resume_data.contacts.github.url,
        [
          #fontawesome.fa-github() #text(resume_data.contacts.github.handle)
        ]
      ),
    ),
  ),
)
#sep

// ==================================================
// =====   Resume Body   ============================
// ==================================================

#v(1em)
#section("Summary")
#text(resume_data.summary)

#section("Experiences")
#list(
  marker: [•],
  ..resume_data.experiences.map(exp => experience(exp))
)
