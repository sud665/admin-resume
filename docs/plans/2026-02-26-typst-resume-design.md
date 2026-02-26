# Typst 풀스택 개발자 이력서 디자인

## 개요

Typst를 활용한 풀스택 개발자 구직용 이력서. 한/영 이중 언어 지원, 미니말 클린 디자인, 3페이지 이상 상세 CV 형식.

## 접근 방식

Typst Universe의 `modern-cv` 템플릿(v0.9.0, MIT)을 기반으로 커스터마이징. Awesome-CV Latex 포팅 기반으로 검증된 레이아웃 제공.

## 프로젝트 구조

```
admin-resume/
├── src/
│   ├── resume-ko.typ        # 한국어 이력서 메인
│   ├── resume-en.typ        # 영어 이력서 메인
│   ├── data/
│   │   ├── personal.typ     # 인적사항 (이름, 연락처, 링크)
│   │   ├── experience.typ   # 경력사항
│   │   ├── skills.typ       # 기술스택
│   │   ├── education.typ    # 학력
│   │   ├── projects.typ     # 프로젝트
│   │   ├── certifications.typ # 자격증/수상
│   │   └── opensource.typ   # 오픈소스/블로그
│   └── template/
│       └── layout.typ       # 커스텀 레이아웃 함수
├── output/                  # 생성된 PDF
├── justfile                 # 빌드 명령어
└── docs/plans/              # 디자인 문서
```

## 섹션 구성 (3+ 페이지)

### 페이지 1
- **인적사항/연락처**: 이름, 이메일, 전화, GitHub, LinkedIn, 블로그
- **요약(Summary)**: 3-4줄 자기소개
- **기술스택(Skills)**: Frontend, Backend, DevOps, Database, Tools 카테고리별 분류

### 페이지 2
- **경력사항(Experience)**: 회사명, 직책, 기간, 주요 성과 bullet points

### 페이지 3+
- **프로젝트(Projects)**: 프로젝트명, 기술스택, 설명, 성과
- **학력(Education)**: 학교, 전공, 학위, 기간
- **자격증/수상(Certifications)**: 자격증명, 발급기관, 취득일
- **오픈소스/블로그(Open Source & Blog)**: 기여 프로젝트, 블로그 URL

## 한/영 이중 언어 전략

- 데이터 파일(`data/`)에서 한/영 내용을 변수로 분리
- `resume-ko.typ`과 `resume-en.typ`이 동일 레이아웃을 공유하되 언어별 데이터 사용
- 빌드 시 각각 별도 PDF 생성

## 디자인 스타일

- **컬러**: 1-2컬러 액센트 (네이비/다크블루 계열)
- **폰트**: 본문 Sans-serif, 한국어용 Pretendard 또는 Noto Sans KR
- **여백**: 충분한 여백으로 가독성 확보
- **아이콘**: 최소한의 아이콘 사용 (연락처 정도)

## 환경 설정

- **Typst 설치**: `brew install typst`
- **빌드**: `typst compile src/resume-ko.typ output/resume-ko.pdf`
- **실시간 미리보기**: `typst watch src/resume-ko.typ`
- **템플릿**: `typst init @preview/modern-cv:0.9.0`

## 결정 사항

| 항목 | 결정 |
|------|------|
| 도구 | Typst (오픈소스 조판 시스템) |
| 템플릿 | modern-cv v0.9.0 |
| 언어 | 한/영 이중 언어 (별도 파일) |
| 디자인 | 미니말 클린 |
| 분량 | 3페이지 이상 |
| 라이선스 | MIT |
