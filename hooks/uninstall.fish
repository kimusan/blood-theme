set -l fish_cfg $__fish_config_dir
test -n "$fish_cfg"; or set fish_cfg "$HOME/.config/fish"
set -l themes_dir "$fish_cfg/themes"

command rm -f "$themes_dir/blood.theme" "$themes_dir/hemo.theme"
true
