local M = {}

function M.append_list(config, field, items)
  config[field] = config[field] or {}
  for _, item in ipairs(items) do
    table.insert(config[field], item)
  end
end

return M
