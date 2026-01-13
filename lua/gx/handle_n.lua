local handlers = require("gx/n")
local open_hover = require("gx/lib/open_hover")

local handle_n = function()
  local line = vim.api.nvim_get_current_line()
  local matched_handlers = {}

  for _, h in ipairs(handlers) do
    local matched = h.match(line)

    if matched then
      table.insert(matched_handlers, { handler = h, matched = matched })
    end
  end

  local run_user_handler = function(handler, matched)
    local ui = {
      show = function(text)
        if handler.ui == "hover" then
          vim.schedule(function()
            open_hover(text)
          end)
        end
      end,
    }
    local result = handler.handler({
      mode = "n",
      line = line,
      lines = { line },
      matched = matched,
      ui = ui,
    })

    if handler.ui == "hover" and (type(result) == "string" or type(result) == "table") then
      open_hover(result)
    end
  end

  local run_handler = function(handler, matched)
    if handler.kind == "user" then
      return run_user_handler(handler, matched)
    end

    handler.handler(line, matched)
  end

  if #matched_handlers == 1 then
    local matched_handler = matched_handlers[#matched_handlers]

    run_handler(matched_handler.handler, matched_handler.matched)
  elseif #matched_handlers > 1 then
    vim.ui.select(matched_handlers, {
      prompt = "handlers:",
      format_item = function(item)
        return item.handler.name
      end,
    }, function(selected)
      if not selected then
        return
      end

      run_handler(selected.handler, selected.matched)
    end)
  end
end

return handle_n
