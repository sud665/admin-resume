#import "@preview/modern-cv:0.9.0": *

#show: resume.with(
  author: (
    firstname: "Gildong",
    lastname: "Hong",
    email: "gildong@example.com",
    phone: "(+82) 10-1234-5678",
    github: "gildong-hong",
    linkedin: "gildong-hong",
    address: "Gangnam-gu, Seoul, South Korea",
    positions: (
      "Full-Stack Developer",
      "Software Engineer",
    ),
  ),
  profile-picture: none,
  date: datetime.today().display(),
  language: "en",
  colored-headers: true,
  show-footer: true,
  accent-color: rgb("#1a365d"),
  font: ("Apple SD Gothic Neo", "NanumGothic", "Source Sans Pro", "Source Sans 3"),
  header-font: ("Apple SD Gothic Neo", "NanumGothic", "Roboto"),
)

= Summary

#resume-item[
  Software engineer with over 5 years of full-stack development experience. Specialized in building web applications using React, Next.js, Node.js, and Python, with hands-on experience in cloud infrastructure design and operations on AWS. Committed to collaboration in agile environments and continuous improvement of code quality.
]

= Technical Skills

#resume-skill-item("Frontend", (strong("React"), strong("Next.js"), "TypeScript", "Tailwind CSS", "Vue.js"))
#resume-skill-item("Backend", (strong("Node.js"), strong("Python"), "FastAPI", "Express", "NestJS"))
#resume-skill-item("Database", ("PostgreSQL", "MySQL", "MongoDB", "Redis"))
#resume-skill-item("DevOps", ("AWS", "Docker", "Kubernetes", "GitHub Actions", "Terraform"))
#resume-skill-item("Tools", ("Git", "Jira", "Figma", "Notion"))

= Work Experience

#resume-entry(
  title: "ABC Technology",
  location: "Senior Full-Stack Developer",
  date: "Mar 2022 - Present",
  description: "Seoul, South Korea",
)

#resume-item[
  - Designed and developed front-end architecture for a B2B SaaS platform using React + Next.js
  - Designed microservice APIs with Node.js/NestJS, handling over 1 million daily requests
  - Reduced deployment time by 70% through infrastructure automation using AWS ECS + Terraform
  - Led code reviews and architectural decisions as tech lead for a team of 5
]

#resume-entry(
  title: "XYZ Software",
  location: "Full-Stack Developer",
  date: "Jun 2019 - Feb 2022",
  description: "Seoul, South Korea",
)

#resume-item[
  - Developed a data analytics dashboard using Vue.js + Python/FastAPI
  - Improved dashboard loading speed from 3 seconds to 0.5 seconds through PostgreSQL query optimization
  - Built CI/CD pipelines with GitHub Actions, achieving fully automated deployments
  - Designed RESTful APIs with automated Swagger documentation
]

#resume-entry(
  title: "Startup DEF",
  location: "Junior Developer",
  date: "Sep 2017 - May 2019",
  description: "Seoul, South Korea",
)

#resume-item[
  - Developed mobile-responsive web applications using React
  - Built REST API servers with Express.js + MongoDB
  - Participated in agile sprints using Jira + Git Flow
]

= Projects

#resume-entry(
  title: "E-Commerce Platform",
  location: "Tech Lead",
  date: "Jan 2023 - Aug 2023",
  description: "Next.js, NestJS, PostgreSQL, AWS",
)

#resume-item[
  - Designed full front-end/back-end architecture for an e-commerce platform with 500K MAU
  - Integrated payment gateway APIs and built an order management system
  - Improved product listing API response time by 80% through Redis caching
]

#resume-entry(
  title: "Real-time Chat Service",
  location: "Full-Stack Development",
  date: "Jun 2021 - Dec 2021",
  description: "React, Socket.io, Node.js, MongoDB",
)

#resume-item[
  - Implemented real-time 1:1 and group chat functionality using WebSocket
  - Designed scalable server architecture to handle 10,000 concurrent connections
  - Developed message search and file sharing features
]

= Education

#resume-entry(
  title: "OO University",
  location: "B.S. in Computer Science",
  date: "Mar 2013 - Aug 2017",
  description: "Seoul, South Korea",
)

#resume-item[
  - Capstone Project: IoT-based Smart Home Control System (Excellence Award)
  - GPA: 3.8 / 4.5
]

= Certifications & Awards

#resume-entry(
  title: "AWS Solutions Architect - Associate",
  location: "Amazon Web Services",
  date: "May 2023",
  description: "",
)

#resume-entry(
  title: "Engineer Information Processing",
  location: "Human Resources Development Service of Korea",
  date: "Jun 2017",
  description: "",
)

#resume-entry(
  title: "Company Hackathon Grand Prize",
  location: "ABC Technology",
  date: "Nov 2022",
  description: "Developed an AI-powered customer support chatbot prototype",
)

= Open Source & Activities

#resume-entry(
  title: "Tech Blog",
  location: "https://blog.example.com",
  date: "2020 - Present",
  description: "5,000+ monthly visitors on average",
)

#resume-item[
  - Authored 50+ technical articles on full-stack development
  - Published tutorial series on Next.js and NestJS
]

#resume-entry(
  title: "Open Source Contributions",
  location: "GitHub",
  date: "2019 - Present",
  description: "",
)

#resume-item[
  - Contributed to the Korean translation of the official NestJS documentation
  - Personal open-source libraries with 200+ GitHub Stars
]
