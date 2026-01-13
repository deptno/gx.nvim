local config = {
  handlers = {
    n = {},
    v = {},
  },
}

local set = function(params)
  local handlers = params and params.handlers or {}

  config.handlers.n = handlers.n or {}
  config.handlers.v = handlers.v or {}
end

local get_handlers = function(mode)
  if mode == "n" then
    return config.handlers.n
  end
  if mode == "v" then
    return config.handlers.v
  end

  return {}
end

return {
  set = set,
  get_handlers = get_handlers,
}
