# Blood & Hemo for Fish Shell

Fish shell color themes (`.theme`) matching [blood-lang.org](https://blood-lang.org/).

## Screenshots

### Blood

![Fish Blood Theme](screenshot-blood.png)

### Hemo

![Fish Hemo Theme](screenshot-hemo.png)

## Installation

### Oh My Fish (OMF)

Install directly as an Oh My Fish theme (provides both the Blood/Hemo Fish color schemes and a matching prompt):

```fish
omf install https://github.com/kimusan/blood-theme
```

You can inspect or re-select it with `omf theme`:

```fish
omf theme
omf theme blood-theme
```

Switch between the `blood` and `hemo` color variants anytime with:

```fish
blood_theme blood
# or:
blood_theme hemo
```

If your terminal does not use a Nerd Font, enable ASCII prompt separators with:

```fish
set -U blood_theme_ascii 1
```

To uninstall via OMF:

```fish
omf remove blood-theme
```

### Manual / `fish_config`

Copy the theme files into your Fish themes directory:

```fish
mkdir -p ~/.config/fish/themes
cp blood.theme hemo.theme ~/.config/fish/themes/
```

Then preview or apply the theme using `fish_config`:

```fish
# Apply Blood
fish_config theme choose blood
fish_config theme save blood

# Or apply Hemo
fish_config theme choose hemo
fish_config theme save hemo
```

> **Note:** Make sure your terminal emulator supports truecolor (`24-bit` RGB), or pair this with the included [Ghostty](../ghostty/), [Kitty](../kitty/), [Alacritty](../alacritty/), or [Zellij](../zellij/) themes for full fidelity.
