# handler-registration Specification

## Purpose
TBD - created by archiving change add-custom-handlers. Update Purpose after archive.
## Requirements
### Requirement: 사용자 핸들러 등록
GX는 setup을 통해 normal/visual 모드용 사용자 핸들러를 기본 핸들러 목록에 추가 MUST 한다.

#### Scenario: n 모드 핸들러 추가
- **WHEN** 사용자가 `setup({ handlers = { n = { ... } } })`로 핸들러를 등록한다
- **THEN** 기존 n 모드 매칭 흐름과 함께 후보로 포함된다

#### Scenario: v 모드 핸들러 추가
- **WHEN** 사용자가 `setup({ handlers = { v = { ... } } })`로 핸들러를 등록한다
- **THEN** 기존 v 모드 매칭 흐름과 함께 후보로 포함된다

### Requirement: 기본 매칭 제공
GX는 사용자 핸들러가 `match`를 제공하지 않을 때 기본 매칭을 MUST 제공해야 한다.

#### Scenario: n 모드 기본 매칭
- **WHEN** n 모드 사용자 핸들러가 `match`를 생략한다
- **THEN** 현재 커서 단어를 매칭 값으로 사용한다

#### Scenario: v 모드 기본 매칭
- **WHEN** v 모드 사용자 핸들러가 `match`를 생략한다
- **THEN** 선택된 텍스트 라인을 매칭 값으로 사용한다

### Requirement: hover UI 표시
GX는 사용자 핸들러가 `ui = 'hover'`를 지정하고 텍스트를 반환할 때 plain text hover UI를 MUST 표시해야 하며, 너비는 `vim.o.columns - 4`로 설정 MUST 한다.

#### Scenario: 동기 결과 표시
- **WHEN** 핸들러가 문자열을 반환한다
- **THEN** 커서 위치에 hover 형태의 플로팅 텍스트를 표시한다

#### Scenario: 너비 설정
- **WHEN** hover UI를 표시한다
- **THEN** 너비는 `vim.o.columns - 4`로 설정된다

### Requirement: 비동기 결과 표시
GX는 사용자 핸들러가 즉시 텍스트를 반환하지 않는 경우에도 결과 표시를 MUST 지원해야 한다.

#### Scenario: 비동기 콜백
- **WHEN** 핸들러가 나중에 `ui.show(text)`를 호출한다
- **THEN** hover UI가 해당 텍스트로 표시된다

