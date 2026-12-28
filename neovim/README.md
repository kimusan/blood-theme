# Blood & Hemo for Neovim (and LazyVim)

Neovim colorschemes faithful to [blood-lang.org](https://blood-lang.org/), with full Treesitter, LSP semantic token, and LazyVim plugin support.

Includes two variants:

- **`blood`** — Warm ink-black ground (`#0a0a0a`), printed crimson (`#dc1f3a`), bone foreground (`#e3e1dd`), warm gold (`#d1bc8c`), stone (`#a8a195`), and sage (`#9ccb7e`).
- **`hemo`** — Midnight plum (`#161127` / `#1d1730`), cotton-candy pink (`#ff8fb1`), cream (`#f7e6ee`), lavender (`#cdb8ff`), mint (`#9ff0d0`), peach (`#ffc9a8`), gold (`#ffe6a3`), and sky (`#a8e0ff`).

## Screenshots

### Blood

![Neovim Blood Theme](screenshot-blood.png)

### Hemo

![Neovim Hemo Theme](screenshot-hemo.png)

## Installation

### LazyVim

Create `~/.config/nvim/lua/plugins/colorscheme.lua`:

```lua
return {
  {
    "kimusan/blood-theme",
    lazy = false,
    priority = 1000,
    init = function(plugin)
      vim.opt.rtp:append(plugin.dir .. "/neovim")
    end,
    config = function()
      require("blood").setup({
        -- variant = "blood", -- "blood" (default) or "hemo"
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
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "blood", -- or "hemo"
    },
  },
}
```

### lazy.nvim (non-LazyVim)

```lua
{
  "kimusan/blood-theme",
  lazy = false,
  priority = 1000,
  init = function(plugin)
    vim.opt.rtp:append(plugin.dir .. "/neovim")
  end,
  config = function()
    require("blood").setup()
    vim.cmd.colorscheme("blood") -- or "hemo"
  end,
}
```

### Local Clone / Manual

Clone the repository and add `neovim/` to your runtimepath:

```lua
vim.opt.rtp:append("~/projects/blood-theme/neovim")
vim.cmd.colorscheme("blood")
```

## Lualine

Lualine themes are included at `lua/lualine/themes/blood.lua` and `lua/lualine/themes/hemo.lua`. LazyVim's `lualine.nvim` (`theme = "auto"`) picks them up automatically, or set explicitly:

```lua
require("lualine").setup({
  options = {
    theme = "blood", -- or "hemo"
  },
})
```

## Supported Plugins

- **LazyVim Core**: `lazy.nvim`, `mason.nvim`, `snacks.nvim` (Dashboard, Notifier, Picker, Input, Indent, Words)
- **Completion & Search**: `blink.cmp`, `nvim-cmp`, `telescope.nvim`, `fzf-lua`, `grug-far.nvim`, `flash.nvim`, `leap.nvim`
- **File Explorer & Buffers**: `neo-tree.nvim`, `oil.nvim`, `mini.files`, `bufferline.nvim`, `lualine.nvim`
- **Git & Diagnostics**: `gitsigns.nvim`, `mini.diff`, `trouble.nvim`, `todo-comments.nvim`
- **UI & Chrome**: `which-key.nvim`, `noice.nvim`, `nvim-notify`, `indent-blankline.nvim`, `nvim-treesitter-context`, `rainbow-delimiters.nvim`
- **Code & Knowledge**: `nvim-treesitter`, LSP semantic tokens, `render-markdown.nvim`, `aerial.nvim`, `outline.nvim`, `copilot.lua`
- **Debugging & Testing**: `nvim-dap`, `nvim-dap-ui`, `neotest`
- **Misc**: `mini.icons`, `mini.statusline`, `mini.pick`, `mini.surround`, `dashboard-nvim`, `alpha-nvim`

## Customization

Override palette colors or highlight groups in `setup()`:

```lua
require("blood").setup({
  on_colors = function(colors)
    -- colors.bg = "#080808"
  end,
  on_highlights = function(highlights, colors)
    highlights.CursorLine = { bg = "#181818" }
  end,
})
```
