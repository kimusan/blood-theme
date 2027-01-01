set -l root (dirname (dirname (status filename)))
set -l fish_cfg $__fish_config_dir
test -n "$fish_cfg"; or set fish_cfg "$HOME/.config/fish"
set -l themes_dir "$fish_cfg/themes"

command mkdir -p "$themes_dir"
command cp -f "$root/fish/blood.theme" "$root/fish/hemo.theme" "$themes_dir/"

if test -f "$root/conf.d/blood_theme.fish"
  source "$root/conf.d/blood_theme.fish"
end
true
