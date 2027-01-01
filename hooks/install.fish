set -l root (dirname (dirname (status filename)))
set -l fish_cfg $__fish_config_dir
test -n "$fish_cfg"; or set fish_cfg "$HOME/.config/fish"
set -l themes_dir "$fish_cfg/themes"

command mkdir -p "$themes_dir"
command cp -f "$root/fish/blood.theme" "$root/fish/hemo.theme" "$themes_dir/"

if not set -q blood_theme_variant
  set -U blood_theme_variant blood
end

if test -f "$root/conf.d/blood_theme.fish"
  source "$root/conf.d/blood_theme.fish"
end

if functions -q fish_config
  fish_config theme choose "$blood_theme_variant"
  printf 'y\n' | fish_config theme save "$blood_theme_variant" >/dev/null
end

if functions -q omf.theme.set
  omf.theme.set blood-theme >/dev/null 2>&1; or true
end

echo "Installed blood-theme ($blood_theme_variant)."
echo "Switch variants anytime with: blood_theme blood | blood_theme hemo"
