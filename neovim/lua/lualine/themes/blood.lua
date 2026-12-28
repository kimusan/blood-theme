local c = require("blood.palette").get("blood")

return {
  normal = {
    a = { bg = c.accent, fg = c.on_accent, gui = "bold" },
    b = { bg = c.bg_highlight, fg = c.fg },
    c = { bg = c.bg_surface, fg = c.fg_dim },
  },
  insert = {
    a = { bg = c.ok, fg = c.on_accent, gui = "bold" },
    b = { bg = c.bg_highlight, fg = c.fg },
  },
  visual = {
    a = { bg = c.warn, fg = c.on_accent, gui = "bold" },
    b = { bg = c.bg_highlight, fg = c.fg },
  },
  replace = {
    a = { bg = c.error, fg = c.on_accent, gui = "bold" },
    b = { bg = c.bg_highlight, fg = c.fg },
  },
  command = {
    a = { bg = c.info, fg = c.on_accent, gui = "bold" },
    b = { bg = c.bg_highlight, fg = c.fg },
  },
  inactive = {
    a = { bg = c.bg_dark, fg = c.comment, gui = "bold" },
    b = { bg = c.bg_dark, fg = c.comment },
    c = { bg = c.bg_dark, fg = c.comment },
  },
}
