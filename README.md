# Blood Theme

Color schemes for editors, shells, and terminals crafted directly from the [Blood programming language](https://blood-lang.org/) homepage.

Includes two faithful variants extracted from `blood-lang.org`:

- **Blood** — Warm ink-black ground (`#0a0a0a`), printed crimson (`#dc1f3a`), bone foreground (`#e3e1dd`), warm gold (`#d1bc8c`), stone gray (`#a8a195`), and sage (`#9ccb7e`).
- **Hemo** — The secondary midnight-plum cotton-candy mode from `blood-lang.org`: deep plum (`#161127` / `#1d1730`), sakura pink (`#ff8fb1`), cream (`#f7e6ee` / `#fff3ec`), lavender (`#cdb8ff`), mint (`#9ff0d0`), peach (`#ffc9a8`), gold (`#ffe6a3`), and sky (`#a8e0ff`).

---

## Included Ports

| Application | Variants | Directory | Previews |
| :--- | :--- | :--- | :--- |
| **Neovim** (Treesitter, LSP, LazyVim) | `blood`, `hemo` | [`neovim/`](neovim/) | [Blood](neovim/screenshot-blood.png) · [Hemo](neovim/screenshot-hemo.png) |
| **Fish Shell** | `blood`, `hemo` | [`fish/`](fish/) | [Blood](fish/screenshot-blood.png) · [Hemo](fish/screenshot-hemo.png) |
| **Ghostty** | `blood`, `hemo` | [`ghostty/`](ghostty/) | [Blood](ghostty/screenshot-blood.png) · [Hemo](ghostty/screenshot-hemo.png) |
| **Kitty** | `blood`, `hemo` | [`kitty/`](kitty/) | [Blood](kitty/screenshot-blood.png) · [Hemo](kitty/screenshot-hemo.png) |
| **Alacritty** | `blood`, `hemo` | [`alacritty/`](alacritty/) | [Blood](alacritty/screenshot-blood.png) · [Hemo](alacritty/screenshot-hemo.png) |
| **Zellij** | `blood`, `hemo` | [`zellij/`](zellij/) | [Blood](zellij/screenshot-blood.png) · [Hemo](zellij/screenshot-hemo.png) |

Machine-readable palette specifications for creating new app themes live in [`palette/blood.json`](palette/blood.json) and [`palette/hemo.json`](palette/hemo.json).

---

## Color Palettes

### Blood (`blood`)

![Blood Color Palette](assets/blood-palette.svg)

#### Surfaces & Ink

| Token | Hex | RGB | `blood-lang.org` Origin / Usage |
| :--- | :--- | :--- | :--- |
| `bg` | `#0a0a0a` | `10, 10, 10` | `--bs-ground` — warm ink-black primary background |
| `bg_deep` | `#050505` | `5, 5, 5` | Deepest backdrop, tab bars, inactive splits |
| `bg_dark` | `#111111` | `17, 17, 17` | Sidebars, inactive panes |
| `bg_surface` | `#161616` | `22, 22, 22` | Floating windows, popups, statusline |
| `bg_highlight` | `#1d1d1d` | `29, 29, 29` | Active cursor line, hovered rows |
| `bg_visual` | `#4b1a26` | `75, 26, 38` | Visual selection, deep crimson tint |
| `bg_search` | `#36171f` | `54, 23, 31` | Non-focused search matches |
| `border` | `#262626` | `38, 38, 38` | `--rule` — hairline split borders and dividers |
| `border_bright` | `#454545` | `69, 69, 69` | Focused float borders |
| `fg` | `#e3e1dd` | `227, 225, 221` | `.home-source` — primary warm bone foreground |
| `fg_bright` | `#f2f2f2` | `242, 242, 242` | `--bs-head-ink` — headings, active items |
| `white` | `#ffffff` | `255, 255, 255` | `.tk-f`, `.tk-a` — functions, attributes |
| `fg_dim` | `#a2a2a2` | `162, 162, 162` | `--bs-ink-2` — secondary ink, modules |
| `stone` | `#a8a195` | `168, 161, 149` | `.tk-t` — types, warm stone gray |
| `comment` | `#686868` | `104, 104, 104` | `--bs-ink-3`, `.tk-c` — comments, autosuggestions |
| `punct` | `#7c7c7c` | `124, 124, 124` | `.tk-p` — delimiters and punctuation |
| `muted` | `#5c5c5c` | `92, 92, 92` | `.bs-colophon` — line numbers, gutters |

#### Accents & Semantics

| Token | Hex | RGB | `blood-lang.org` Origin / Usage |
| :--- | :--- | :--- | :--- |
| `crimson` | `#dc1f3a` | `220, 31, 58` | `--bs-red`, `.tk-k` — keywords, cursor, primary accent |
| `crimson_bright` | `#ff4258` | `255, 66, 88` | `--danger`, `.ic-mark` `-` — errors, deletions |
| `crimson_kick` | `#e8324c` | `232, 50, 76` | `--bs-kick-ink` — active pulses |
| `crimson_soft` | `#d94a5e` | `217, 74, 94` | Operators, builtins, lifetimes, redirections |
| `crimson_deep` | `#b8162e` | `184, 22, 46` | Deep blood badges, indent scopes |
| `gold` | `#d1bc8c` | `209, 188, 140` | `.tk-s`, `.tk-n` — strings, numbers |
| `gold_bright` | `#e2cf9e` | `226, 207, 158` | Constants, warnings |
| `sage` | `#9ccb7e` | `156, 203, 126` | `.ic-mark` `+` — additions, success, ok |
| `steel` | `#7a95ad` | `122, 149, 173` | Info, directories, URLs (ANSI blue) |
| `steel_bright` | `#94b0c9` | `148, 176, 201` | Bright ANSI blue, links |
| `verdigris` | `#78a8a3` | `120, 168, 163` | Hints, escapes, regexps (ANSI cyan) |
| `plum` | `#b86b86` | `184, 107, 134` | Macros, directives (ANSI magenta) |

#### Diff Backgrounds (`blood`)

| Token | Hex | RGB | Origin |
| :--- | :--- | :--- | :--- |
| `diff_add` | `#172015` | `23, 32, 21` | `#86b36a21` over `#0a0a0a` |
| `diff_delete` | `#250d11` | `37, 13, 17` | `#dc1f3a1f` over `#0a0a0a` |
| `diff_change` | `#1f1b14` | `31, 27, 20` | Warm gold-tinted surface |
| `diff_text` | `#342c1d` | `52, 44, 29` | Changed inline span |

---

### Hemo (`hemo`)

![Hemo Color Palette](assets/hemo-palette.svg)

#### Surfaces & Ink

| Token | Hex | RGB | `hemo.css` Origin / Usage |
| :--- | :--- | :--- | :--- |
| `bg` | `#161127` | `22, 17, 39` | `.bs-term`, `pre` — midnight plum code ground |
| `bg_deep` | `#140f24` | `20, 15, 36` | `body` — deep night sky backdrop |
| `bg_dark` | `#120d21` | `18, 13, 33` | Sidebars, inactive panes |
| `bg_surface` | `#1d1730` | `29, 23, 48` | `--bs-ground` — elevated surfaces, floats |
| `bg_highlight` | `#271e39` | `39, 30, 57` | Cursor line, stitched pills |
| `bg_visual` | `#352a4a` | `53, 42, 74` | `.bg-chips` — visual selection |
| `border` | `#544061` | `84, 64, 97` | Terminal card rim, split dividers |
| `border_bright` | `#705576` | `112, 85, 118` | Focused borders |
| `fg` | `#f7e6ee` | `247, 230, 238` | `.bs-code` — primary blush-white code ink |
| `fg_bright` | `#fff3ec` | `255, 243, 236` | `--hm-cream` — headings, active text |
| `white` | `#fff3f6` | `255, 243, 246` | `.tk-f`, `.tk-a` — functions, attributes |
| `fg_dim` | `#f1d5e3` | `241, 213, 227` | `--hm-blush` — secondary ink, parameters |
| `stone` | `#c5b0ce` | `197, 176, 206` | `--hm-mute` — muted lavender ink |
| `punct` | `#c497ad` | `196, 151, 173` | `.tk-p` — punctuation and delimiters |
| `comment` | `#a4819a` | `164, 129, 154` | `.tk-c` — comments |

#### Accents & Semantics

| Token | Hex | RGB | `hemo.css` Origin / Usage |
| :--- | :--- | :--- | :--- |
| `pink` | `#ff8fb1` | `255, 143, 177` | `--bs-red`, `.tk-k` — keywords, primary accent |
| `pink_bright` | `#ff93ae` | `255, 147, 174` | `--hm-pink` — operators, redirections |
| `pink_hot` | `#ff5e90` | `255, 94, 144` | `--danger` — errors, deletions |
| `lav` | `#cdb8ff` | `205, 184, 255` | `--hm-lav`, `.tk-t` — types, macros |
| `mint` | `#9ff0d0` | `159, 240, 208` | `--hm-mint`, `.tk-s` — strings, additions |
| `peach` | `#ffc9a8` | `255, 201, 168` | `--hm-peach`, `.tk-n` — numbers |
| `gold` | `#ffe6a3` | `255, 230, 163` | `--hm-gold` — constants, warnings |
| `sky` | `#a8e0ff` | `168, 224, 255` | `--hm-sky` — info, directories, links |
| `cocoa` | `#2a1626` | `42, 22, 38` | `--hm-cocoa` — dark ink on pastel badges |

---

## Quick Start

### Interactive Installer

Run the step-by-step installer from a local clone or directly via `curl`:

```bash
./install.sh
# or:
curl -fsSL https://raw.githubusercontent.com/kimusan/blood-theme/master/install.sh | bash
```

Options: `./install.sh --variant hemo --yes` (non-interactive) or `./install.sh --dry-run`.

### Neovim / LazyVim

Add to `~/.config/nvim/lua/plugins/colorscheme.lua`:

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
      require("blood").setup()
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

See [`neovim/README.md`](neovim/README.md) for all configuration options, lualine setup, and supported plugins.

### Fish Shell

Using **Oh My Fish**:

```fish
omf install https://github.com/kimusan/blood-theme
# Switch anytime with: blood_theme blood | blood_theme hemo
```

Or manually via `fish_config`:

```fish
mkdir -p ~/.config/fish/themes
cp fish/blood.theme fish/hemo.theme ~/.config/fish/themes/
fish_config theme choose blood
fish_config theme save blood
```

See [`fish/README.md`](fish/README.md) for details.

### Terminals & Multiplexers (Ghostty, Kitty, Alacritty, Zellij)

- **Ghostty**: copy `ghostty/blood` and `ghostty/hemo` to `~/.config/ghostty/themes/` and set `theme = blood` (see [`ghostty/README.md`](ghostty/README.md)).
- **Kitty**: copy `kitty/*.conf` to `~/.config/kitty/themes/` and `include themes/blood.conf` (see [`kitty/README.md`](kitty/README.md)).
- **Alacritty**: copy `alacritty/*.toml` to `~/.config/alacritty/themes/` and import in `alacritty.toml` (see [`alacritty/README.md`](alacritty/README.md)).
- **Zellij**: copy `zellij/blood.kdl` and `zellij/hemo.kdl` to `~/.config/zellij/themes/` and set `theme "blood"` in `config.kdl` (see [`zellij/README.md`](zellij/README.md)).

---

## Other Projects Using This Theme

- **[Mastui](https://github.com/kimusan/mastui)**
- **[espressoMail](https://github.com/kimusan/espressomail)**

---

## Contributing

Contributions and ports for new applications are very welcome! Please read [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) before opening a pull request.

## License

Released under the [MIT License](LICENSE).
