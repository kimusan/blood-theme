local M = {}

---@class BloodPalette
M.blood = {
  name = "blood",
  none = "NONE",

  -- Surfaces (blood-lang.org warm ink-black)
  bg = "#0a0a0a",
  bg_deep = "#050505",
  bg_dark = "#111111",
  bg_surface = "#161616",
  bg_highlight = "#1d1d1d",
  bg_visual = "#4b1a26",
  bg_search = "#36171f",
  border = "#262626",
  border_bright = "#454545",

  -- Ink & Foregrounds
  fg = "#e3e1dd",
  fg_bright = "#f2f2f2",
  white = "#ffffff",
  fg_dim = "#a2a2a2",
  stone = "#a8a195",
  comment = "#686868",
  punct = "#7c7c7c",
  muted = "#5c5c5c",
  subtle = "#2c2c2c",

  -- Core Syntax (exact blood-lang.org .tk-* tokens)
  keyword = "#dc1f3a",
  type = "#a8a195",
  func = "#ffffff",
  string = "#d1bc8c",
  number = "#d1bc8c",
  constant = "#e2cf9e",
  attribute = "#f2f2f2",
  operator = "#d94a5e",
  special = "#78a8a3",
  macro = "#b86b86",
  property = "#e3e1dd",
  parameter = "#d0ccc4",

  -- Accents
  accent = "#dc1f3a",
  accent_bright = "#ff4258",
  accent_kick = "#e8324c",
  accent_soft = "#d94a5e",
  accent_deep = "#b8162e",
  on_accent = "#0a0a0a",

  -- Diagnostics & Git
  error = "#ff4258",
  warn = "#e2cf9e",
  info = "#7a95ad",
  hint = "#78a8a3",
  ok = "#9ccb7e",

  git_add = "#9ccb7e",
  git_change = "#d1bc8c",
  git_delete = "#ff4258",

  diff_add = "#172015",
  diff_delete = "#250d11",
  diff_change = "#1f1b14",
  diff_text = "#342c1d",

  -- Markdown headings & rainbow delimiters
  rainbow = {
    "#dc1f3a",
    "#d1bc8c",
    "#a8a195",
    "#9ccb7e",
    "#7a95ad",
    "#b86b86",
  },

  terminal = {
    "#141414", -- 0 black
    "#dc1f3a", -- 1 red
    "#9ccb7e", -- 2 green
    "#d1bc8c", -- 3 yellow
    "#7a95ad", -- 4 blue
    "#b86b86", -- 5 magenta
    "#78a8a3", -- 6 cyan
    "#e3e1dd", -- 7 white
    "#686868", -- 8 bright black
    "#ff4258", -- 9 bright red
    "#b2db97", -- 10 bright green
    "#e2cf9e", -- 11 bright yellow
    "#94b0c9", -- 12 bright blue
    "#d94a5e", -- 13 bright magenta
    "#92c2bd", -- 14 bright cyan
    "#f2f2f2", -- 15 bright white
  },
}

---@class HemoPalette
M.hemo = {
  name = "hemo",
  none = "NONE",

  -- Surfaces (blood-lang.org hemo.css midnight plum)
  bg = "#161127",
  bg_deep = "#140f24",
  bg_dark = "#120d21",
  bg_surface = "#1d1730",
  bg_highlight = "#271e39",
  bg_visual = "#352a4a",
  bg_search = "#4b274b",
  border = "#544061",
  border_bright = "#705576",

  -- Ink & Foregrounds
  fg = "#f7e6ee",
  fg_bright = "#fff3ec",
  white = "#fff3f6",
  fg_dim = "#f1d5e3",
  stone = "#c5b0ce",
  comment = "#a4819a",
  punct = "#c497ad",
  muted = "#81658f",
  subtle = "#352a4a",

  -- Core Syntax (exact hemo.css .tk-* tokens)
  keyword = "#ff8fb1",
  type = "#cdb8ff",
  func = "#fff3f6",
  string = "#9ff0d0",
  number = "#ffc9a8",
  constant = "#ffe6a3",
  attribute = "#fff3f6",
  operator = "#ff93ae",
  special = "#a8e0ff",
  macro = "#cdb8ff",
  property = "#f1d5e3",
  parameter = "#f1d5e3",

  -- Accents
  accent = "#ff8fb1",
  accent_bright = "#ff93ae",
  accent_kick = "#ff5e90",
  accent_soft = "#ff93ae",
  accent_deep = "#544061",
  on_accent = "#2a1626",

  -- Diagnostics & Git
  error = "#ff5e90",
  warn = "#ffe6a3",
  info = "#a8e0ff",
  hint = "#9ff0d0",
  ok = "#9ff0d0",

  git_add = "#9ff0d0",
  git_change = "#ffe6a3",
  git_delete = "#ff5e90",

  diff_add = "#1e2d34",
  diff_delete = "#361b34",
  diff_change = "#2c243a",
  diff_text = "#3d304c",

  rainbow = {
    "#ff8fb1",
    "#ffe6a3",
    "#9ff0d0",
    "#a8e0ff",
    "#cdb8ff",
    "#ffc9a8",
  },

  terminal = {
    "#241b38", -- 0 black
    "#ff5e90", -- 1 red
    "#9ff0d0", -- 2 green
    "#ffe6a3", -- 3 yellow
    "#a8e0ff", -- 4 blue
    "#cdb8ff", -- 5 magenta
    "#9de8e0", -- 6 cyan
    "#f7e6ee", -- 7 white
    "#6c5678", -- 8 bright black
    "#ff8fb1", -- 9 bright red
    "#b8f7de", -- 10 bright green
    "#ffc9a8", -- 11 bright yellow
    "#c4c8ff", -- 12 bright blue
    "#ff93ae", -- 13 bright magenta
    "#bcebff", -- 14 bright cyan
    "#fff3ec", -- 15 bright white
  },
}

---@param variant? "blood"|"hemo"
---@return table
function M.get(variant)
  local key = variant == "hemo" and "hemo" or "blood"
  return vim.deepcopy(M[key])
end

return M
