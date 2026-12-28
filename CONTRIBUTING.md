# Contributing to Blood Theme

Thank you for your interest in contributing to **Blood Theme**! Whether you are adding a port for a new editor, terminal, or application, refining Treesitter/plugin highlights, or fixing documentation, your contributions are welcome.

## Palette Fidelity

All ports in this repository MUST derive their colors from the canonical palette definitions in [`palette/blood.json`](palette/blood.json) and [`palette/hemo.json`](palette/hemo.json), which are extracted from [blood-lang.org](https://blood-lang.org/).

### Core Design Principles

1. **Blood (primary)**: Warm ink-black ground (`#0a0a0a`), printed crimson (`#dc1f3a`) for keywords and active accents, warm bone foreground (`#e3e1dd`) and white (`#f2f2f2` / `#ffffff`) for functions and attributes, warm gold (`#d1bc8c`) for strings and numbers, warm stone (`#a8a195`) for types, muted ink (`#686868`) for comments and punctuation, and sage (`#9ccb7e`) for additions.
2. **Hemo (secondary)**: Midnight plum ground (`#161127` / `#1d1730`), cotton-candy pink (`#ff8fb1`) for keywords, blush cream (`#f7e6ee` / `#fff3ec`) foreground, lavender (`#cdb8ff`) for types, mint (`#9ff0d0`) for strings and additions, peach (`#ffc9a8`) for numbers, gold (`#ffe6a3`) for warnings/highlights, and sky (`#a8e0ff`) for info.
3. **Both variants**: Any new application subfolder should include **both** `blood` and `hemo` variants whenever applicable.

## Adding a New Application Port

1. Create a top-level lowercase directory named after the application (e.g., `tmux/`, `wezterm/`, `zed/`, `vscode/`, `helix/`).
2. Add theme files for both `blood` and `hemo` following the application's standard naming and format conventions.
3. Add a `README.md` inside the new directory explaining installation and configuration.
4. Update the root [`README.md`](README.md) table of contents and ports table.
5. Verify your theme locally in the target application before opening a pull request.

## Testing Changes

### Neovim

Run a headless Neovim check to verify both colorschemes load without errors:

```bash
nvim --headless -u NONE \
  --cmd "set rtp+=./neovim" \
  -c "colorscheme blood" \
  -c "colorscheme hemo" \
  -c "qa"
```

### Fish Shell

Validate the theme files parse cleanly in Fish:

```bash
fish -c "source ./fish/blood.theme"
```

### Zellij

Validate the `.kdl` theme files with Zellij:

```bash
zellij setup --check
```

## Pull Request Checklist

- [ ] Colors match [`palette/blood.json`](palette/blood.json) and [`palette/hemo.json`](palette/hemo.json).
- [ ] Both `blood` and `hemo` variants are included (when applicable).
- [ ] App-specific `README.md` includes clear installation instructions.
- [ ] Root [`README.md`](README.md) is updated if adding a new port.
- [ ] All checks pass without warnings or errors.
