function fish_mode_prompt --description "Handled directly inside fish_prompt when Blood theme is active"
  if set -q OMF_CONFIG; and test -f "$OMF_CONFIG/theme"
    read -l active_theme <"$OMF_CONFIG/theme"
    if test "$active_theme" != blood-theme
      fish_default_mode_prompt
    end
  end
end
