local util = require("blood.util")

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
    -- Identifiers & Variables
    ["@variable"] = vim.tbl_extend("force", { fg = c.fg }, var_style),
    ["@variable.builtin"] = { fg = c.accent_soft, italic = true },
    ["@variable.parameter"] = { fg = c.parameter },
    ["@variable.parameter.builtin"] = { fg = c.accent_soft, italic = true },
    ["@variable.member"] = { fg = c.property },

    -- Constants & Modules
    ["@constant"] = { fg = c.constant },
    ["@constant.builtin"] = { fg = c.number, bold = true },
    ["@constant.macro"] = { fg = c.macro },
    ["@module"] = { fg = c.fg_dim },
    ["@module.builtin"] = { fg = c.stone },
    ["@label"] = { fg = c.accent_soft },

    -- Literals
    ["@string"] = { fg = c.string },
    ["@string.documentation"] = { fg = util.blend(c.string, c.comment, 0.65) },
    ["@string.regexp"] = { fg = c.special },
    ["@string.escape"] = { fg = c.accent_bright, bold = true },
    ["@string.special"] = { fg = c.special },
    ["@string.special.symbol"] = { fg = c.constant },
    ["@string.special.url"] = { fg = c.info, underline = true },
    ["@string.special.path"] = { fg = c.string, underline = true },
    ["@character"] = { fg = c.string },
    ["@character.special"] = { fg = c.special },
    ["@boolean"] = { fg = c.keyword, bold = true },
    ["@number"] = { fg = c.number },
    ["@number.float"] = { fg = c.number },

    -- Types & Attributes
    ["@type"] = { fg = c.type },
    ["@type.builtin"] = { fg = c.type, bold = true },
    ["@type.definition"] = { fg = c.fg_bright },
    ["@attribute"] = { fg = c.attribute },
    ["@attribute.builtin"] = { fg = c.macro },
    ["@property"] = { fg = c.property },

    -- Functions
    ["@function"] = vim.tbl_extend("force", { fg = c.func }, func_style),
    ["@function.builtin"] = { fg = c.fg_bright, bold = true },
    ["@function.call"] = vim.tbl_extend("force", { fg = c.func }, func_style),
    ["@function.macro"] = { fg = c.macro },
    ["@function.method"] = vim.tbl_extend("force", { fg = c.func }, func_style),
    ["@function.method.call"] = vim.tbl_extend("force", { fg = c.func }, func_style),
    ["@constructor"] = { fg = c.type, bold = true },

    -- Operators & Keywords
    ["@operator"] = { fg = c.operator },
    ["@keyword"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.coroutine"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.function"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.operator"] = { fg = c.accent_soft },
    ["@keyword.import"] = { fg = c.keyword },
    ["@keyword.type"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.modifier"] = { fg = c.accent_soft },
    ["@keyword.repeat"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.return"] = vim.tbl_extend("force", { fg = c.accent_bright }, keyword_style),
    ["@keyword.debug"] = { fg = c.accent_bright },
    ["@keyword.exception"] = { fg = c.accent_bright },
    ["@keyword.conditional"] = vim.tbl_extend("force", { fg = c.keyword }, keyword_style),
    ["@keyword.conditional.ternary"] = { fg = c.operator },
    ["@keyword.directive"] = { fg = c.macro },
    ["@keyword.directive.define"] = { fg = c.macro },

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = c.punct },
    ["@punctuation.bracket"] = { fg = c.punct },
    ["@punctuation.special"] = { fg = c.accent_soft },

    -- Comments
    ["@comment"] = vim.tbl_extend("force", { fg = c.comment }, comment_style),
    ["@comment.documentation"] = { fg = util.blend(c.fg_dim, c.comment, 0.45), italic = true },
    ["@comment.error"] = { fg = c.on_accent, bg = c.error, bold = true },
    ["@comment.warning"] = { fg = c.on_accent, bg = c.warn, bold = true },
    ["@comment.todo"] = { fg = c.on_accent, bg = c.info, bold = true },
    ["@comment.note"] = { fg = c.on_accent, bg = c.hint, bold = true },

    -- Markup (Markdown, Typst, LaTeX)
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = c.rainbow[1], bold = true },
    ["@markup.heading.1"] = { fg = c.rainbow[1], bold = true },
    ["@markup.heading.2"] = { fg = c.rainbow[2], bold = true },
    ["@markup.heading.3"] = { fg = c.rainbow[3], bold = true },
    ["@markup.heading.4"] = { fg = c.rainbow[4], bold = true },
    ["@markup.heading.5"] = { fg = c.rainbow[5], bold = true },
    ["@markup.heading.6"] = { fg = c.rainbow[6], bold = true },
    ["@markup.quote"] = { fg = c.fg_dim, italic = true },
    ["@markup.math"] = { fg = c.special },
    ["@markup.link"] = { fg = c.info },
    ["@markup.link.label"] = { fg = c.special },
    ["@markup.link.url"] = { fg = c.info, underline = true },
    ["@markup.raw"] = { fg = c.string },
    ["@markup.raw.block"] = { fg = c.fg },
    ["@markup.list"] = { fg = c.keyword, bold = true },
    ["@markup.list.checked"] = { fg = c.ok, bold = true },
    ["@markup.list.unchecked"] = { fg = c.comment },

    -- Diffs
    ["@diff.plus"] = { fg = c.git_add },
    ["@diff.minus"] = { fg = c.git_delete },
    ["@diff.delta"] = { fg = c.git_change },

    -- Tags (HTML, XML, JSX, TSX)
    ["@tag"] = { fg = c.keyword },
    ["@tag.builtin"] = { fg = c.accent_soft },
    ["@tag.attribute"] = { fg = c.stone },
    ["@tag.delimiter"] = { fg = c.punct },

    -- Language-specific refinements
    -- Rust / Blood / Systems
    ["@attribute.rust"] = { fg = c.attribute },
    ["@function.macro.rust"] = { fg = c.macro },
    ["@constant.builtin.rust"] = { fg = c.constant, bold = true },
    ["@storageclass.lifetime.rust"] = { fg = c.accent_soft, italic = true },
    ["@type.qualifier.c"] = { fg = c.keyword },
    ["@type.qualifier.cpp"] = { fg = c.keyword },
    ["@module.cpp"] = { fg = c.fg_dim },
    ["@property.go"] = { fg = c.property },

    -- TypeScript / JavaScript / TSX
    ["@tag.tsx"] = { fg = c.type },
    ["@tag.builtin.tsx"] = { fg = c.keyword },
    ["@tag.attribute.tsx"] = { fg = c.stone, italic = true },
    ["@constructor.typescript"] = { fg = c.type },

    -- Python
    ["@variable.builtin.python"] = { fg = c.accent_soft, italic = true },
    ["@attribute.python"] = { fg = c.macro },
    ["@type.builtin.python"] = { fg = c.type, bold = true },

    -- Lua
    ["@constructor.lua"] = { fg = c.punct },

    -- Fish / Bash / Shell
    ["@variable.parameter.bash"] = { fg = c.stone },
    ["@function.builtin.bash"] = { fg = c.fg_bright },

    -- JSON / YAML / TOML / CSS
    ["@property.json"] = { fg = c.fg_bright },
    ["@property.yaml"] = { fg = c.fg_bright },
    ["@type.toml"] = { fg = c.keyword, bold = true },
    ["@property.toml"] = { fg = c.fg_bright },
    ["@property.css"] = { fg = c.stone },
    ["@type.css"] = { fg = c.keyword },
    ["@string.special.css"] = { fg = c.string },
  }
end

return M
