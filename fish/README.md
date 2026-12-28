# Blood & Hemo for Fish Shell

Fish shell color themes (`.theme`) matching [blood-lang.org](https://blood-lang.org/).

## Installation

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

> **Note:** Make sure your terminal emulator supports truecolor (`24-bit` RGB), or pair this with the included [Ghostty](../ghostty/), [Kitty](../kitty/), or [Alacritty](../alacritty/) themes for full fidelity.
