local normalize_user_handler = function(params)
  if type(params) ~= "table" then
    return nil
  end

  local mode = params.mode
  local handler = params.handler

  if type(handler) ~= "table" then
    return nil
  end
  if type(handler.handler) ~= "function" then
    return nil
  end

  local match = handler.match

  if type(match) ~= "function" then
    if mode == "n" then
      match = function()
        return vim.fn.expand("<cword>")
      end
    elseif mode == "v" then
      match = function(lines)
        if type(lines) == "table" and #lines > 0 then
          return lines
        end

        return nil
      end
    end
  end

  return {
    kind = "user",
    name = handler.name or "custom handler",
    handler = handler.handler,
    match = match,
    ui = handler.ui,
  }
end

return normalize_user_handler
