local M = {}

---@param hex string
---@return integer, integer, integer
local function hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

---@param foreground string
---@param background string
---@param alpha number 0..1 (1 = foreground, 0 = background)
---@return string
function M.blend(foreground, background, alpha)
  if foreground == "NONE" or background == "NONE" then
    return foreground
  end
  local fr, fg, fb = hex_to_rgb(foreground)
  local br, bg, bb = hex_to_rgb(background)
  local function ch(f, b)
    local v = math.floor(alpha * f + (1 - alpha) * b + 0.5)
    return math.min(255, math.max(0, v))
  end
  return string.format("#%02x%02x%02x", ch(fr, br), ch(fg, bg), ch(fb, bb))
end

---@param c table Palette table
function M.set_terminal_colors(c)
  for i, color in ipairs(c.terminal) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

---@param groups table<string, table>
function M.apply_highlights(groups)
  for group, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

return M
