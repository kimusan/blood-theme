# Blood & Hemo for Zellij

Zellij terminal workspace themes (`.kdl`) matching [blood-lang.org](https://blood-lang.org/).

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
