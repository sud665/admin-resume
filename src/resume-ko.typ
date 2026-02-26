#import "@preview/modern-cv:0.9.0": *

#show: resume.with(
  author: (
    firstname: "길동",
    lastname: "홍",
    email: "gildong@example.com",
    phone: "(+82) 10-1234-5678",
    github: "gildong-hong",
    linkedin: "gildong-hong",
    address: "서울특별시 강남구",
    positions: (
      "풀스택 개발자",
      "소프트웨어 엔지니어",
    ),
  ),
  profile-picture: none,
  date: datetime.today().display(),
  language: "en",
  colored-headers: true,
  show-footer: true,
)

= 요약

#resume-item[
  5년 이상의 풀스택 개발 경험을 보유한 소프트웨어 엔지니어입니다. React, Next.js, Node.js, Python 기반의 웹 애플리케이션 개발에 전문성을 갖추고 있으며, 클라우드 인프라(AWS) 설계 및 운영 경험이 있습니다. 애자일 환경에서의 협업과 코드 품질 향상에 기여하고 있습니다.
]

= 기술 스택

#resume-skill-item("Frontend", (strong("React"), strong("Next.js"), "TypeScript", "Tailwind CSS", "Vue.js"))
#resume-skill-item("Backend", (strong("Node.js"), strong("Python"), "FastAPI", "Express", "NestJS"))
#resume-skill-item("Database", ("PostgreSQL", "MySQL", "MongoDB", "Redis"))
#resume-skill-item("DevOps", ("AWS", "Docker", "Kubernetes", "GitHub Actions", "Terraform"))
#resume-skill-item("Tools", ("Git", "Jira", "Figma", "Notion"))
