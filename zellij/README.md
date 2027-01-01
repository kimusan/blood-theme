# Blood & Hemo for Zellij

Zellij terminal workspace themes (`.kdl`) and [`zjstatus`](https://github.com/dj95/zjstatus) status bar themes matching [blood-lang.org](https://blood-lang.org/).

## Screenshots

### Blood

![Zellij Blood Theme](screenshot-blood.png)

### Hemo

![Zellij Hemo Theme](screenshot-hemo.png)

## Installation

Copy the theme files into your Zellij themes directory:

```bash
mkdir -p ~/.config/zellij/themes
cp blood.kdl hemo.kdl ~/.config/zellij/themes/
```

Then select your preferred variant in `~/.config/zellij/config.kdl`:

```kdl
theme "blood"
// or:
// theme "hemo"
```

Verify your configuration with:

```bash
zellij setup --check
```

## `zjstatus` Status Bar Plugin

Ready-to-use [`zjstatus`](https://github.com/dj95/zjstatus) layouts are included in [`zjstatus/`](zjstatus/):

- [`zjstatus/blood.kdl`](zjstatus/blood.kdl)
- [`zjstatus/hemo.kdl`](zjstatus/hemo.kdl)

### Option A: Use the included layout

```bash
mkdir -p ~/.config/zellij/layouts
cp zjstatus/blood.kdl ~/.config/zellij/layouts/blood.kdl
cp zjstatus/hemo.kdl ~/.config/zellij/layouts/hemo.kdl
```

Then set `default_layout "blood"` (or `"hemo"`) in `~/.config/zellij/config.kdl`.

### Option B: Paste the `color_*` palette into your existing layout

If you already have a custom `zjstatus` layout (such as `layouts/zen.kdl`), replace its `color_*` block with:

**Blood (`blood`)**:

```kdl
color_bg     "#0a0a0a"
color_bg2    "#1d1d1d"
color_fg     "#e3e1dd"
color_dim    "#686868"
color_accent "#dc1f3a"
color_active "#ff4258"
color_alert  "#d1bc8c"
```

**Hemo (`hemo`)**:

```kdl
color_bg     "#161127"
color_bg2    "#271e39"
color_fg     "#f7e6ee"
color_dim    "#a4819a"
color_accent "#ff8fb1"
color_active "#ff5e90"
color_alert  "#ffe6a3"
```
