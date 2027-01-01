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

# OMF's `omf remove` resets $OMF_CONFIG/theme to `default` without removing
# the old `fish_prompt.fish` symlink, which makes `omf.check.fish_prompt` fail
# on reinstall. Clear a leftover blood-theme symlink before activating.
set -l user_prompt "$fish_cfg/functions/fish_prompt.fish"
if test -L "$user_prompt"
  set -l prompt_target (readlink "$user_prompt" 2>/dev/null)
  if string match -q '*/blood-theme/fish_prompt.fish' -- "$prompt_target"
    command rm -f "$user_prompt"
  end
end

if functions -q omf.theme.set
  if not omf.theme.set blood-theme
    echo "blood-theme: could not activate automatically; run 'omf theme blood-theme' (or check 'omf doctor')." >&2
  end
end

echo "Installed blood-theme ($blood_theme_variant)."
echo "Switch variants anytime with: blood_theme blood | blood_theme hemo"
true
