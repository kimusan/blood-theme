# Blood & Hemo for Fish Shell

Fish shell color themes (`.theme`) matching [blood-lang.org](https://blood-lang.org/).

## Screenshots

### Blood

![Fish Blood Theme](screenshot-blood.png)

### Hemo

![Fish Hemo Theme](screenshot-hemo.png)

## Installation

### Oh My Fish (OMF)

Install directly as an Oh My Fish package (this installs the color schemes without overwriting your existing prompt theme):

```fish
omf install https://github.com/kimusan/blood-theme
```

Switch between variants anytime with the included `blood_theme` function:

```fish
blood_theme blood
# or:
blood_theme hemo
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
