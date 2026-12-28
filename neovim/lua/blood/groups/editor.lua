local util = require("blood.util")

local M = {}

---@param c table Palette
---@param opts table Config
---@return table<string, table>
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg
  local bg_nc = opts.dim_inactive and c.bg_deep or bg
  local float_bg = opts.styles.floats == "transparent" and c.none or c.bg_surface
  local sidebar_bg = opts.styles.sidebars == "transparent" and c.none or c.bg_dark

  return {
    -- Core Editor
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = opts.dim_inactive and c.fg_dim or c.fg, bg = bg_nc },
    NormalSB = { fg = c.fg, bg = sidebar_bg },
    NormalFloat = { fg = c.fg, bg = float_bg },
    FloatBorder = { fg = c.border_bright, bg = float_bg },
    FloatTitle = { fg = c.accent, bg = float_bg, bold = true },
    FloatFooter = { fg = c.comment, bg = float_bg },

    ColorColumn = { bg = c.bg_surface },
    Conceal = { fg = c.comment },
    Cursor = { fg = c.on_accent, bg = c.accent },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    TermCursor = { fg = c.on_accent, bg = c.accent },
    TermCursorNC = { fg = c.bg, bg = c.fg_dim },

    CursorColumn = { bg = c.bg_highlight },
    CursorLine = { bg = c.bg_highlight },
    CursorLineNr = { fg = c.accent, bold = true },
    CursorLineFold = { fg = c.accent_soft, bg = c.bg_highlight },
    CursorLineSign = { bg = c.bg_highlight },

    LineNr = { fg = c.muted },
    LineNrAbove = { fg = c.muted },
    LineNrBelow = { fg = c.muted },
    SignColumn = { fg = c.muted, bg = bg },
    SignColumnSB = { fg = c.muted, bg = sidebar_bg },
    FoldColumn = { fg = c.comment, bg = bg },
    Folded = { fg = c.stone, bg = c.bg_surface },

    -- Selection & Search
    Visual = { bg = c.bg_visual },
    VisualNOS = { bg = c.bg_visual },
    Search = { fg = c.fg_bright, bg = c.bg_search },
    IncSearch = { fg = c.on_accent, bg = c.accent, bold = true },
    CurSearch = { fg = c.on_accent, bg = c.accent_bright, bold = true },
    Substitute = { fg = c.on_accent, bg = c.warn, bold = true },
    MatchParen = { fg = c.accent_bright, bg = c.bg_visual, bold = true },

    -- Windows, Statusline, Tabline, WinBar
    WinSeparator = { fg = c.border },
    VertSplit = { link = "WinSeparator" },
    StatusLine = { fg = c.fg, bg = c.bg_surface },
    StatusLineNC = { fg = c.comment, bg = c.bg_dark },
    TabLine = { fg = c.fg_dim, bg = c.bg_dark },
    TabLineFill = { bg = c.bg_deep },
    TabLineSel = { fg = c.on_accent, bg = c.accent, bold = true },
    WinBar = { fg = c.fg_dim, bg = bg },
    WinBarNC = { fg = c.comment, bg = bg_nc },

    -- Popup Menu
    Pmenu = { fg = c.fg, bg = c.bg_surface },
    PmenuSel = { fg = c.fg_bright, bg = c.bg_visual, bold = true },
    PmenuSbar = { bg = c.bg_dark },
    PmenuThumb = { bg = c.border_bright },
    PmenuKind = { fg = c.type, bg = c.bg_surface },
    PmenuKindSel = { fg = c.type, bg = c.bg_visual, bold = true },
    PmenuExtra = { fg = c.comment, bg = c.bg_surface },
    PmenuExtraSel = { fg = c.fg_dim, bg = c.bg_visual },
    PmenuMatch = { fg = c.accent_bright, bold = true },
    PmenuMatchSel = { fg = c.accent_bright, bold = true },

    -- Messages & Prompts
    MsgArea = { fg = c.fg },
    MsgSeparator = { fg = c.border, bg = c.bg_surface },
    ModeMsg = { fg = c.accent, bold = true },
    MoreMsg = { fg = c.ok, bold = true },
    Question = { fg = c.info, bold = true },
    ErrorMsg = { fg = c.error, bold = true },
    WarningMsg = { fg = c.warn, bold = true },
    Title = { fg = c.accent, bold = true },
    Directory = { fg = c.info, bold = true },
    NonText = { fg = c.subtle },
    EndOfBuffer = { fg = opts.transparent and c.subtle or c.bg },
    Whitespace = { fg = c.subtle },
    SpecialKey = { fg = c.comment },
    WildMenu = { fg = c.on_accent, bg = c.accent, bold = true },

    -- Quickfix
    QuickFixLine = { bg = c.bg_visual, bold = true },
    qfLineNr = { fg = c.number },
    qfFileName = { fg = c.info },

    -- Spelling
    SpellBad = { sp = c.error, undercurl = true },
    SpellCap = { sp = c.warn, undercurl = true },
    SpellLocal = { sp = c.info, undercurl = true },
    SpellRare = { sp = c.hint, undercurl = true },

    -- Diffs (exact blood-lang.org #store diff tinting)
    DiffAdd = { bg = c.diff_add },
    DiffChange = { bg = c.diff_change },
    DiffDelete = { fg = c.git_delete, bg = c.diff_delete },
    DiffText = { bg = c.diff_text, bold = true },
    Added = { fg = c.git_add },
    Changed = { fg = c.git_change },
    Removed = { fg = c.git_delete },
    diffAdded = { fg = c.git_add },
    diffRemoved = { fg = c.git_delete },
    diffChanged = { fg = c.git_change },
    diffOldFile = { fg = c.warn },
    diffNewFile = { fg = c.ok },
    diffFile = { fg = c.info },
    diffLine = { fg = c.comment },
    diffIndexLine = { fg = c.macro },

    -- Diagnostics
    DiagnosticError = { fg = c.error },
    DiagnosticWarn = { fg = c.warn },
    DiagnosticInfo = { fg = c.info },
    DiagnosticHint = { fg = c.hint },
    DiagnosticOk = { fg = c.ok },
    DiagnosticUnnecessary = { fg = c.comment },
    DiagnosticDeprecated = { fg = c.comment, strikethrough = true },

    DiagnosticVirtualTextError = { fg = c.error, bg = util.blend(c.error, c.bg, 0.12) },
    DiagnosticVirtualTextWarn = { fg = c.warn, bg = util.blend(c.warn, c.bg, 0.10) },
    DiagnosticVirtualTextInfo = { fg = c.info, bg = util.blend(c.info, c.bg, 0.10) },
    DiagnosticVirtualTextHint = { fg = c.hint, bg = util.blend(c.hint, c.bg, 0.10) },
    DiagnosticVirtualTextOk = { fg = c.ok, bg = util.blend(c.ok, c.bg, 0.10) },

    DiagnosticUnderlineError = { sp = c.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.warn, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.hint, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.ok, undercurl = true },

    DiagnosticFloatingError = { fg = c.error },
    DiagnosticFloatingWarn = { fg = c.warn },
    DiagnosticFloatingInfo = { fg = c.info },
    DiagnosticFloatingHint = { fg = c.hint },
    DiagnosticFloatingOk = { fg = c.ok },

    DiagnosticSignError = { fg = c.error },
    DiagnosticSignWarn = { fg = c.warn },
    DiagnosticSignInfo = { fg = c.info },
    DiagnosticSignHint = { fg = c.hint },
    DiagnosticSignOk = { fg = c.ok },
  }
end

return M
