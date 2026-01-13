<!-- OPENSPEC:START -->
# OpenSpec Instructions

These instructions are for AI assistants working in this project.

Always open `@/openspec/AGENTS.md` when the request:
- Mentions planning or proposals (words like proposal, spec, change, plan)
- Introduces new capabilities, breaking changes, architecture shifts, or big performance/security work
- Sounds ambiguous and you need the authoritative spec before coding

Use `@/openspec/AGENTS.md` to learn:
- How to create and apply change proposals
- Spec format and conventions
- Project structure and guidelines

Keep this managed block so 'openspec update' can refresh the instructions.

<!-- OPENSPEC:END -->

# Repository Guidelines

## 프로젝트 구조와 모듈 구성
이 저장소는 Neovim용 Lua 플러그인이다. 진입점은 `lua/gx/init.lua`이며 `lua/gx/handle_n.lua`와 `lua/gx/handle_v.lua`가 모드별 디스패치를 맡는다. `lua/gx/n.lua`와 `lua/gx/v.lua`는 핸들러 목록을 구성하고, 실제 핸들러는 `lua/gx/handlers_n/`와 `lua/gx/handlers_v/`에 있다. 새 핸들러를 추가할 때는 대응하는 `handlers_*/init.lua`에 등록한다. 재사용 유틸은 `lua/gx/lib/`에 두며 중첩 디렉터리는 만들지 않는다. 설치 예시는 `README.md`를 참고한다.

## 빌드, 테스트, 개발 명령
별도 빌드 스크립트는 없다. 로컬 확인은 플러그인을 로드한 Neovim에서 `:Gx` 또는 `gx` 키로 실행해 동작을 검증한다. 시각 선택 모드 동작은 텍스트를 선택한 뒤 `gx`로 확인한다. 문제 추적은 `:messages`와 `vim.notify` 출력으로 확인한다.

## 코딩 스타일과 네이밍
Lua는 2칸 들여쓰기, `local` 정의, 모듈 `return` 패턴을 유지한다. 문자열은 기존 파일과 같은 큰따옴표 스타일을 따른다. 파일명은 `github_commit_file.lua`처럼 snake_case를 사용한다. 핸들러 모듈은 `{ name, match, handler }` 형태의 테이블을 반환하고, `match`는 입력 문자열을 받아 매칭 정보를 돌려준다. JS/TS 파일을 추가한다면 세미콜론 없이 홑따옴표 문자열을 사용하고 모든 `if`에 중괄호를 포함한다.

## 테스트 가이드라인
현재 자동화 테스트가 없으므로 변경 시 핵심 동작을 Neovim에서 재현해 확인한다. 테스트를 추가할 경우 실행 방법과 의존성을 `README.md`에 명시하고, 외부 명령 호출은 모킹 가능한 형태로 분리한다.

## 커밋 & 풀 리퀘스트
커밋 메시지는 `feat:`, `fix:` 같은 Conventional Commits 형식을 따른다. PR에는 변경 요약, 관련 이슈 링크, 테스트 결과를 포함한다. UI 동작이 바뀌면 스크린샷이나 짧은 GIF를 첨부한다.

## 보안 및 설정
비밀 정보는 절대 커밋하지 않는다. 로컬 설정이 필요하면 루트 `.env`를 사용하고 문서에 필요한 키만 안내한다. 셸 명령을 조합할 때는 인자 이스케이프와 입력 검증을 우선한다.
