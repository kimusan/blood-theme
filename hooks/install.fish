set -l root (dirname (dirname (status filename)))
set -l fish_cfg $__fish_config_dir
test -n "$fish_cfg"; or set fish_cfg "$HOME/.config/fish"
set -l themes_dir "$fish_cfg/themes"

command mkdir -p "$themes_dir"
command cp -f "$root/fish/blood.theme" "$root/fish/hemo.theme" "$themes_dir/"

if functions -q fish_config
  fish_config theme choose blood
  printf 'y\n' | fish_config theme save blood >/dev/null
end

echo "Installed blood and hemo themes to $themes_dir."
echo "Switch anytime with: blood_theme blood | blood_theme hemo"
