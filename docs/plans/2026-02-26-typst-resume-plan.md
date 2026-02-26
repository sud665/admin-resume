# Typst 풀스택 개발자 이력서 구현 계획

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Typst와 modern-cv 템플릿을 활용하여 한/영 이중 언어 풀스택 개발자 이력서(3페이지+ CV)를 만든다.

**Architecture:** modern-cv 패키지를 import하여 `resume.with()` 함수로 레이아웃을 설정하고, 데이터 파일을 분리하여 한/영 버전을 각각 생성한다. 빌드는 `typst compile` CLI로 수행한다.

**Tech Stack:** Typst, modern-cv v0.9.0, Pretendard/Noto Sans KR 폰트

**참고 문서:**
- 디자인 문서: `docs/plans/2026-02-26-typst-resume-design.md`
- modern-cv GitHub: https://github.com/DeveloperPaul123/modern-cv
- Typst Universe: https://typst.app/universe/package/modern-cv/

---

### Task 1: 환경 설정 및 Typst 설치

**Files:**
- Create: `justfile`
- Create: `.gitignore`

**Step 1: Typst 설치 확인**

Run: `typst --version`

만약 설치되어 있지 않으면:
```bash
brew install typst
```
Expected: `typst 0.x.x` 버전 출력

**Step 2: 프로젝트 디렉토리 구조 생성**

```bash
mkdir -p src/data src/template output
```

**Step 3: .gitignore 작성**

```gitignore
# Output
output/*.pdf

# Typst cache
*.pdf.cache

# OS
.DS_Store
```

**Step 4: justfile 작성 (빌드 자동화)**

```just
# 한국어 이력서 빌드
build-ko:
    typst compile src/resume-ko.typ output/resume-ko.pdf

# 영어 이력서 빌드
build-en:
    typst compile src/resume-en.typ output/resume-en.pdf

# 전체 빌드
build: build-ko build-en

# 한국어 실시간 미리보기
watch-ko:
    typst watch src/resume-ko.typ output/resume-ko.pdf

# 영어 실시간 미리보기
watch-en:
    typst watch src/resume-en.typ output/resume-en.pdf

# 폰트 목록 확인
fonts:
    typst fonts
```

**Step 5: 빌드 도구 확인**

Run: `just --version`

만약 설치되어 있지 않으면:
```bash
brew install just
```

**Step 6: 커밋**

```bash
git add .gitignore justfile
git commit -m "chore: add project build config and gitignore"
```

---

### Task 2: 한국어 이력서 기본 뼈대 (resume-ko.typ)

**Files:**
- Create: `src/resume-ko.typ`

**Step 1: 한국어 이력서 메인 파일 작성**

```typst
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
  date: datetime.today().display(),
  language: "ko",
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
```

**Step 2: 컴파일 및 확인**

Run: `typst compile src/resume-ko.typ output/resume-ko.pdf`
Expected: `output/resume-ko.pdf` 생성, 1페이지에 헤더/요약/기술스택 표시

**Step 3: 커밋**

```bash
git add src/resume-ko.typ
git commit -m "feat: add Korean resume skeleton with header and skills"
```

---

### Task 3: 경력사항 섹션 추가

**Files:**
- Modify: `src/resume-ko.typ`

**Step 1: 경력사항 섹션 추가**

`resume-ko.typ` 하단에 추가:

```typst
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
```

**Step 2: 컴파일 및 확인**

Run: `typst compile src/resume-ko.typ output/resume-ko.pdf`
Expected: 2페이지에 경력사항 3개 회사 표시

**Step 3: 커밋**

```bash
git add src/resume-ko.typ
git commit -m "feat: add work experience section to Korean resume"
```

---

### Task 4: 프로젝트, 학력, 자격증, 오픈소스 섹션 추가

**Files:**
- Modify: `src/resume-ko.typ`

**Step 1: 프로젝트 섹션 추가**

```typst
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
```

**Step 2: 학력 섹션 추가**

```typst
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
```

**Step 3: 자격증/수상 섹션 추가**

```typst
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
```

**Step 4: 오픈소스/블로그 섹션 추가**

```typst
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
```

**Step 5: 컴파일 및 확인**

Run: `typst compile src/resume-ko.typ output/resume-ko.pdf`
Expected: 3페이지 이상, 모든 섹션 표시

**Step 6: 커밋**

```bash
git add src/resume-ko.typ
git commit -m "feat: add projects, education, certifications, and open source sections"
```

---

### Task 5: 영어 이력서 작성 (resume-en.typ)

**Files:**
- Create: `src/resume-en.typ`

**Step 1: 영어 이력서 작성**

한국어 이력서와 동일한 구조를 영어로 작성:

```typst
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
  date: datetime.today().display(),
  language: "en",
  colored-headers: true,
  show-footer: true,
)

= Summary

#resume-item[
  Software engineer with 5+ years of full-stack development experience. Specialized in building web applications with React, Next.js, Node.js, and Python. Experienced in cloud infrastructure (AWS) design and operation. Committed to agile collaboration and continuous improvement of code quality.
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
  - Designed and developed frontend architecture for a B2B SaaS platform using React + Next.js
  - Built microservice APIs with Node.js/NestJS, handling 1M+ daily requests
  - Reduced deployment time by 70% through AWS ECS + Terraform infrastructure automation
  - Led a team of 5 engineers in code reviews and architectural decision-making
]

#resume-entry(
  title: "XYZ Software",
  location: "Full-Stack Developer",
  date: "Jun 2019 - Feb 2022",
  description: "Seoul, South Korea",
)

#resume-item[
  - Developed data analytics dashboard using Vue.js + Python/FastAPI
  - Optimized PostgreSQL queries, reducing dashboard load time from 3s to 0.5s
  - Built CI/CD pipeline with GitHub Actions for fully automated deployments
  - Designed RESTful APIs with automated Swagger documentation
]

#resume-entry(
  title: "Startup DEF",
  location: "Junior Developer",
  date: "Sep 2017 - May 2019",
  description: "Seoul, South Korea",
)

#resume-item[
  - Built mobile-responsive web applications using React
  - Developed REST API server with Express.js + MongoDB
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
  - Architected full-stack e-commerce platform serving 500K MAU
  - Integrated payment gateway (PG API) and built order management system
  - Improved product listing API response time by 80% with Redis caching
]

#resume-entry(
  title: "Real-time Chat Service",
  location: "Full-Stack Development",
  date: "Jun 2021 - Dec 2021",
  description: "React, Socket.io, Node.js, MongoDB",
)

#resume-item[
  - Implemented WebSocket-based real-time 1:1 and group chat functionality
  - Designed scalable server architecture supporting 10K concurrent users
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
  description: "AI-powered customer support chatbot prototype",
)

= Open Source & Activities

#resume-entry(
  title: "Tech Blog",
  location: "https://blog.example.com",
  date: "2020 - Present",
  description: "5,000+ monthly visitors",
)

#resume-item[
  - Published 50+ technical articles on full-stack development
  - Authored Next.js and NestJS tutorial series
]

#resume-entry(
  title: "Open Source Contributions",
  location: "GitHub",
  date: "2019 - Present",
  description: "",
)

#resume-item[
  - Contributed Korean translations for NestJS official documentation
  - Maintained personal open-source libraries with 200+ GitHub Stars
]
```

**Step 2: 컴파일 및 확인**

Run: `typst compile src/resume-en.typ output/resume-en.pdf`
Expected: 3페이지 이상 영어 이력서 PDF 생성

**Step 3: 커밋**

```bash
git add src/resume-en.typ
git commit -m "feat: add English resume with all sections"
```

---

### Task 6: 디자인 커스터마이징 (색상, 폰트)

**Files:**
- Modify: `src/resume-ko.typ`
- Modify: `src/resume-en.typ`

**Step 1: 한국어 이력서에 커스텀 스타일 적용**

`resume-ko.typ` 상단의 `#show: resume.with(...)` 부분을 수정하여 색상과 폰트를 조정한다.
modern-cv의 accent-color 설정을 확인하고, 네이비/다크블루 계열로 변경한다.

참고: modern-cv의 `colored-headers: true` 옵션과 함께 accent color 커스터마이징 가능 여부를 컴파일 시 확인.

**Step 2: 영어 이력서에도 동일 스타일 적용**

**Step 3: 전체 빌드 확인**

Run: `just build`
Expected: `output/resume-ko.pdf`와 `output/resume-en.pdf` 모두 생성, 일관된 디자인

**Step 4: 커밋**

```bash
git add src/resume-ko.typ src/resume-en.typ
git commit -m "style: customize colors and fonts for minimal clean design"
```

---

### Task 7: 최종 검증 및 정리

**Files:**
- All files in `src/`

**Step 1: 전체 빌드**

Run: `just build`
Expected: 에러 없이 한/영 PDF 모두 생성

**Step 2: PDF 내용 검증**

- 한국어 이력서: 3페이지 이상, 모든 7개 섹션 포함 확인
- 영어 이력서: 3페이지 이상, 모든 7개 섹션 포함 확인
- 레이아웃 일관성 확인

**Step 3: 최종 커밋**

```bash
git add -A
git commit -m "docs: finalize fullstack developer resume in Korean and English"
```
