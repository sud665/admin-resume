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
  accent-color: rgb("#1a365d"),
  font: ("Apple SD Gothic Neo", "NanumGothic", "Source Sans Pro", "Source Sans 3"),
  header-font: ("Apple SD Gothic Neo", "NanumGothic", "Roboto"),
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

= 경력 사항

#resume-entry(
  title: "ABC 테크놀로지",
  location: "시니어 풀스택 개발자",
  date: "2022.03 - 현재",
  description: "서울특별시",
)

#resume-item[
  - React + Next.js 기반 B2B SaaS 플랫폼 프론트엔드 아키텍처 설계 및 개발
  - Node.js/NestJS 기반 마이크로서비스 API 설계, 일 100만 건 이상 트래픽 처리
  - AWS ECS + Terraform을 활용한 인프라 자동화로 배포 시간 70% 단축
  - 기술 리드로서 5명 팀 코드 리뷰 및 아키텍처 의사결정 주도
]

#resume-entry(
  title: "XYZ 소프트웨어",
  location: "풀스택 개발자",
  date: "2019.06 - 2022.02",
  description: "서울특별시",
)

#resume-item[
  - Vue.js + Python/FastAPI 기반 데이터 분석 대시보드 개발
  - PostgreSQL 쿼리 최적화로 대시보드 로딩 속도 3초 → 0.5초 개선
  - GitHub Actions 기반 CI/CD 파이프라인 구축, 배포 자동화 달성
  - RESTful API 설계 및 Swagger 문서 자동화
]

#resume-entry(
  title: "스타트업 DEF",
  location: "주니어 개발자",
  date: "2017.09 - 2019.05",
  description: "서울특별시",
)

#resume-item[
  - React 기반 모바일 반응형 웹 애플리케이션 개발
  - Express.js + MongoDB 기반 REST API 서버 구축
  - Jira + Git Flow 기반 애자일 스프린트 참여
]

= 프로젝트

#resume-entry(
  title: "E-Commerce 플랫폼",
  location: "기술 리드",
  date: "2023.01 - 2023.08",
  description: "Next.js, NestJS, PostgreSQL, AWS",
)

#resume-item[
  - MAU 50만 규모 이커머스 플랫폼의 프론트엔드/백엔드 전체 아키텍처 설계
  - 결제 시스템 연동 (PG사 API) 및 주문 관리 시스템 구축
  - Redis 캐싱 도입으로 상품 목록 API 응답 시간 80% 개선
]

#resume-entry(
  title: "실시간 채팅 서비스",
  location: "풀스택 개발",
  date: "2021.06 - 2021.12",
  description: "React, Socket.io, Node.js, MongoDB",
)

#resume-item[
  - WebSocket 기반 실시간 1:1 및 그룹 채팅 기능 구현
  - 동시 접속자 1만 명 처리를 위한 서버 확장 아키텍처 설계
  - 메시지 검색 및 파일 공유 기능 개발
]

= 학력

#resume-entry(
  title: "OO대학교",
  location: "컴퓨터공학 학사",
  date: "2013.03 - 2017.08",
  description: "서울특별시",
)

#resume-item[
  - 졸업 프로젝트: IoT 기반 스마트홈 제어 시스템 (우수상)
  - 학점: 3.8 / 4.5
]

= 자격증 및 수상

#resume-entry(
  title: "AWS Solutions Architect - Associate",
  location: "Amazon Web Services",
  date: "2023.05",
  description: "",
)

#resume-entry(
  title: "정보처리기사",
  location: "한국산업인력공단",
  date: "2017.06",
  description: "",
)

#resume-entry(
  title: "사내 해커톤 대상",
  location: "ABC 테크놀로지",
  date: "2022.11",
  description: "AI 기반 고객 지원 챗봇 프로토타입 개발",
)

= 오픈소스 및 활동

#resume-entry(
  title: "기술 블로그",
  location: "https://blog.example.com",
  date: "2020 - 현재",
  description: "월 평균 5,000+ 방문자",
)

#resume-item[
  - 풀스택 개발 관련 기술 아티클 50+ 편 작성
  - Next.js, NestJS 시리즈 튜토리얼 연재
]

#resume-entry(
  title: "오픈소스 기여",
  location: "GitHub",
  date: "2019 - 현재",
  description: "",
)

#resume-item[
  - NestJS 공식 문서 한국어 번역 기여
  - 개인 오픈소스 라이브러리 GitHub Stars 200+
]
