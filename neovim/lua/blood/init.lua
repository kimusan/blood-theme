local palette = require("blood.palette")
local util = require("blood.util")
local groups_loader = require("blood.groups")

local M = {}

M.defaults = {
  variant = "blood", -- "blood" | "hemo"
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    sidebars = "dark", -- "dark" | "transparent"
    floats = "dark", -- "dark" | "transparent"
  },
  on_colors = function(_colors) end,
  on_highlights = function(_highlights, _colors) end,
}

M.config = vim.deepcopy(M.defaults)
M._user_comments_style = false

---@param opts? table
function M.setup(opts)
  M._user_comments_style = opts ~= nil and opts.styles ~= nil and opts.styles.comments ~= nil
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

---@param opts? table
function M.load(opts)
  local cfg = vim.tbl_deep_extend("force", vim.deepcopy(M.config), opts or {})
  local variant = cfg.variant == "hemo" and "hemo" or "blood"

  -- hemo.css intentionally uses non-italic comments by default unless user overrides
  local has_load_comments = opts ~= nil and opts.styles ~= nil and opts.styles.comments ~= nil
  if variant == "hemo" and not M._user_comments_style and not has_load_comments then
    cfg.styles.comments = { italic = false }
  end

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = variant

  local colors = palette.get(variant)
  if cfg.on_colors then
    cfg.on_colors(colors)
  end

  local highlights = groups_loader.setup(colors, cfg)
  if cfg.on_highlights then
    cfg.on_highlights(highlights, colors)
  end

  util.apply_highlights(highlights)

  if cfg.terminal_colors then
    util.set_terminal_colors(colors)
  end
end

return M
