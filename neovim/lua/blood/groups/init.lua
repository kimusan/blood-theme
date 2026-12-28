local M = {}

local modules = {
  "blood.groups.editor",
  "blood.groups.syntax",
  "blood.groups.treesitter",
  "blood.groups.lsp",
  "blood.groups.plugins",
}

---@param c table Palette
---@param opts table Config
---@return table<string, table>
function M.setup(c, opts)
  local groups = {}
  for _, mod_name in ipairs(modules) do
    local mod = require(mod_name)
    for group, spec in pairs(mod.get(c, opts)) do
      groups[group] = spec
    end
  end
  return groups
end

return M
