local get_visual_selection = require("gx/lib/get_visual_selection")
local get_visual_selection_text = require("gx/lib/get_visual_selection_text")
local handlers = require("gx/v")
local open_hover = require("gx/lib/open_hover")

local handle_v = function()
  local range = get_visual_selection()
  local lines = get_visual_selection_text()
  local matched_handlers = {}

  for _, h in ipairs(handlers) do
    local matched = h.match(lines)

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
      mode = "v",
      range = range,
      line = lines and lines[1],
      lines = lines,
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

    handler.handler({ range = range, lines = lines })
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

return handle_v
