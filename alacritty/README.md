# Blood & Hemo for Alacritty

## Screenshots

### Blood

![Alacritty Blood Theme](screenshot-blood.png)

### Hemo

![Alacritty Hemo Theme](screenshot-hemo.png)

## Installation

Copy the theme files into your Alacritty themes directory:

```bash
mkdir -p ~/.config/alacritty/themes
cp blood.toml hemo.toml ~/.config/alacritty/themes/
```

Import your preferred variant in `~/.config/alacritty/alacritty.toml`:

```toml
[general]
import = ["~/.config/alacritty/themes/blood.toml"]
# or:
# import = ["~/.config/alacritty/themes/hemo.toml"]
```
