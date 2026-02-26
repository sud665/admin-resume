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
