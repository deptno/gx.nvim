local identity = require("gx/lib/identity")
local map = require("gx/lib/map")
local config = require("gx/config")
local normalize_user_handler = require("gx/lib/normalize_user_handler")

local handlers = map(identity, require("gx/handlers_v"))
local user_handlers = config.get_handlers("v")

for _, handler in ipairs(user_handlers) do
  local normalized = normalize_user_handler({ mode = "v", handler = handler })

  if normalized then
    table.insert(handlers, normalized)
  end
end

return handlers
