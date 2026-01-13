# gx

Neovim에서 `gx`로 현재 위치나 선택 텍스트에 맞는 작업을 실행하는 플러그인이다.

## 설치
### lazy.nvim
```lua
{
  'deptno/gx.nvim',
  opts = {},
  keys = {
    {
      'gx',
      '<cmd>Gx<cr>',
      mode = {
        'n',
        'v',
      },
      desc = 'gx.nvim',
    },
  },
}
```

## 기본 사용
- 노말 모드에서 `gx`를 누르면 커서 기준으로 매칭되는 핸들러가 실행된다
- 비주얼 모드에서 텍스트를 선택한 뒤 `gx`를 누르면 선택 영역 기준으로 동작한다
- 여러 핸들러가 매칭되면 목록에서 선택한다

## 핸들러 설정
`opts.handlers`에 n/v 모드용 핸들러를 추가한다. 기본 핸들러는 유지된다.

```lua
opts = {
  handlers = {
    n = {
      {
        name = 'example',
        ui = 'hover',
        handler = function(ctx)
          return ctx.matched
        end,
      },
    },
    v = {},
  },
}
```

### 핸들러 스펙
- `name`: 선택 UI에 표시되는 이름
- `handler(ctx)`: 실행 함수
- `match(line|lines)` (선택): 매칭 함수
- `ui`: `'hover'` 사용 시 결과를 hover로 표시

`match`를 생략하면
- n: 커서 단어를 매칭 값으로 사용
- v: 선택된 텍스트 라인을 매칭 값으로 사용

`ctx`에 포함되는 값
- `mode`: `'n' | 'v'`
- `line`: 현재 라인 또는 선택 첫 줄
- `lines`: 선택된 라인 배열
- `range`: 선택 범위
- `matched`: `match` 결과
- `ui.show(text)`: 비동기 결과 표시 함수

`handler`가 문자열/라인 배열을 반환하면 즉시 표시되고, 비동기라면 `ctx.ui.show`를 호출한다.

## hover UI
- plain text로 표시한다
- 너비는 `vim.o.columns - 4`로 고정한다
- 커서 위치 기준으로 표시한다

## 환경변수와 시크릿
시크릿은 설정 파일에 두지 말고 환경변수에서 읽는다.

```bash
export GX_API_KEY=YOUR_API_KEY
export GX_API_URL=https://xxx.com/v1/chat/completions
```

## 예제: AI 번역 핸들러 (n/v 공용)
`plenary.job`을 사용하므로 `nvim-lua/plenary.nvim`가 필요하다.

```lua
local translate = function(ctx)
  local token = vim.env.GX_API_KEY
  local url = vim.env.GX_API_URL or 'https://xxx.com/v1/chat/completions'

  if not token then
    return 'GX_API_KEY가 없습니다'
  end

  local text = ctx.matched
  if ctx.mode == 'v' then
    text = table.concat(ctx.lines or {}, ' ')
  end

  if not text or text == '' then
    return '번역할 텍스트가 없습니다'
  end

  local payload = vim.fn.json_encode({
    model = 'ollama/demonbyron/HY-MT1.5-7B:latest',
    messages = {
      {
        role = 'user',
        content = 'Translate the following segment into Korean, without additional explanation.\n\nText:\n' .. text,
      },
    },
    temperature = 0.3,
  })

  local Job = require('plenary.job')
  Job:new({
    command = 'curl',
    args = {
      url,
      '-s',
      '-H',
      'Content-Type: application/json',
      '-H',
      'Authorization: Bearer ' .. token,
      '-d',
      payload,
    },
    on_exit = function(job)
      local output = table.concat(job:result(), '\n')

      vim.schedule(function()
        local ok, decoded = pcall(vim.fn.json_decode, output)
        local content = output

        if ok and decoded and decoded.choices and decoded.choices[1] then
          local message = decoded.choices[1].message or {}
          content = message.content or decoded.choices[1].text or output
        end

        ctx.ui.show(content)
      end)
    end,
  }):start()
end

return {
  {
    'deptno/gx.nvim',
    opts = {
      handlers = {
        n = {
          { name = 'ai 번역', ui = 'hover', handler = translate },
        },
        v = {
          { name = 'ai 번역', ui = 'hover', handler = translate },
        },
      },
    },
  },
}
```
