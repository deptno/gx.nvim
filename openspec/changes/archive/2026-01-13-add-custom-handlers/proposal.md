# Change: 사용자 핸들러 등록 및 hover UI 지원

## Why
Papago 대안으로 외부 AI API를 호출해 결과를 표시하려면 사용자가 핸들러를 추가하고 결과를 LSP hover 형태로 볼 수 있어야 한다. 또한 설정 파일에 시크릿을 남기지 않기 위해 런타임 환경변수를 사용할 수 있어야 한다.

## What Changes
- setup 옵션에 사용자 핸들러(n/v) 추가 기능을 도입하고 기본 핸들러는 유지한다.
- 사용자 핸들러의 기본 match를 제공해 설정 부담을 줄인다.
- `ui = 'hover'`인 핸들러의 결과를 plain text 플로팅으로 표시한다.
- 비동기 결과 표시를 위한 `ctx.ui.show` 인터페이스를 제공한다.
- README에 환경변수 기반 예제 설정을 추가한다.

## Impact
- Affected specs: `handler-registration` (신규)
- Affected code: `lua/gx/init.lua`, `lua/gx/handle_n.lua`, `lua/gx/handle_v.lua`, `lua/gx/n.lua`, `lua/gx/v.lua`, `lua/gx/lib/*`, `README.md`
