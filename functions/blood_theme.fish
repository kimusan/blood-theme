function blood_theme --description "Switch between Blood and Hemo Fish shell color themes"
  set -l variant $argv[1]
  if test -z "$variant"
    set variant blood
  end

  switch $variant
    case blood hemo
      set -U blood_theme_variant $variant

      set -l root (dirname (dirname (status filename)))
      set -l fish_cfg $__fish_config_dir
      test -n "$fish_cfg"; or set fish_cfg "$HOME/.config/fish"
      set -l themes_dir "$fish_cfg/themes"

      if not test -f "$themes_dir/$variant.theme"
        command mkdir -p "$themes_dir"
        command cp -f "$root/fish/blood.theme" "$root/fish/hemo.theme" "$themes_dir/"
      end

      if functions -q fish_config
        fish_config theme choose $variant
        and printf 'y\n' | fish_config theme save $variant >/dev/null
      end

      if test -f "$root/conf.d/blood_theme.fish"
        source "$root/conf.d/blood_theme.fish"
      end
    case -h --help
      echo "Usage: blood_theme [blood|hemo]"
    case '*'
      echo "blood_theme: unknown variant '$variant' (expected 'blood' or 'hemo')" >&2
      return 1
  end
end
