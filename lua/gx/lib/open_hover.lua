local open_hover = function(text)
  if text == nil then
    return
  end

  local lines = text
  if type(text) == "string" then
    lines = vim.split(text, "\n", { plain = true })
  end
  if type(lines) ~= "table" then
    lines = { tostring(text) }
  end

  local width = math.max(1, vim.o.columns - 4)

  return vim.lsp.util.open_floating_preview(lines, "plaintext", {
    width = width,
    max_width = width,
  })
end

return open_hover
