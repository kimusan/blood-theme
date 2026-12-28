local M = {}

---@param c table Palette
---@param opts table Config
---@return table<string, table>
function M.get(c, opts)
  local comment_style = opts.styles.comments or {}
  local keyword_style = opts.styles.keywords or {}
  local func_style = opts.styles.functions or {}
  local var_style = opts.styles.variables or {}

  return {
    Comment = vim.tbl_extend("force", { fg = c.comment }, comment_style),

    Constant = { fg = c.constant },
    String = { fg = c.string },
    Character = { fg = c.string },
    Number = { fg = c.number },
    Boolean = { fg = c.keyword, bold = true },
    Float = { fg = c.number },

    Identifier = vim.tbl_extend("force", { fg = c.fg }, var_style),
    Function = vim.tbl_extend("force", { fg = c.func }, func_style),

    Statement = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    Conditional = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    Repeat = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    Label = { fg = c.accent_soft },
    Operator = { fg = c.operator },
    Keyword = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    Exception = { fg = c.accent_bright },

    PreProc = { fg = c.macro },
    Include = { fg = c.keyword },
    Define = { fg = c.macro },
    Macro = { fg = c.macro },
    PreCondit = { fg = c.macro },

    Type = { fg = c.type },
    StorageClass = { fg = c.keyword },
    Structure = { fg = c.type },
    Typedef = { fg = c.type },

    Special = { fg = c.special },
    SpecialChar = { fg = c.special },
    Tag = { fg = c.keyword },
    Delimiter = { fg = c.punct },
    SpecialComment = { fg = c.stone, italic = true },
    Debug = { fg = c.accent_bright },

    Underlined = { underline = true },
    Ignore = { fg = c.muted },
    Error = { fg = c.error, bold = true },
    Todo = { fg = c.on_accent, bg = c.warn, bold = true },

    -- Legacy HTML/Markdown fallback
    htmlH1 = { fg = c.rainbow[1], bold = true },
    htmlH2 = { fg = c.rainbow[2], bold = true },
    markdownCode = { fg = c.string },
    markdownCodeBlock = { fg = c.string },
    markdownHeadingDelimiter = { fg = c.keyword, bold = true },
    markdownLinkText = { fg = c.info, underline = true },
    markdownUrl = { fg = c.special, underline = true },
  }
end

return M
