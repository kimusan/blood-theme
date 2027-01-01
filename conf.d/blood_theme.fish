# Apply Blood or Hemo Fish syntax & pager colors globally so OMF themes
# take precedence over any color files in ~/.config/fish/conf.d/.

# Suppress Fish's default [I]/[N] prefix while blood-theme is active so the
# prompt's own Blood mode badge is never duplicated.
function fish_mode_prompt --description "Handled directly inside fish_prompt when Blood theme is active"
  if set -q OMF_CONFIG; and test -f "$OMF_CONFIG/theme"
    read -l active_theme <"$OMF_CONFIG/theme"
    if test "$active_theme" != blood-theme
      fish_default_mode_prompt
    end
  end
end

set -l __variant blood
if set -q blood_theme_variant
  switch "$blood_theme_variant"
    case blood hemo
      set __variant "$blood_theme_variant"
  end
end

if test "$__variant" = hemo
  set -g fish_color_normal f7e6ee
  set -g fish_color_command fff3f6
  set -g fish_color_keyword ff8fb1
  set -g fish_color_quote 9ff0d0
  set -g fish_color_redirection ff93ae --bold
  set -g fish_color_end ff8fb1
  set -g fish_color_error ff5e90 --bold
  set -g fish_color_param f1d5e3
  set -g fish_color_valid_path --underline
  set -g fish_color_option cdb8ff
  set -g fish_color_comment a4819a
  set -g fish_color_selection fff3ec --bold --background=352a4a
  set -g fish_color_operator ff93ae
  set -g fish_color_escape a8e0ff
  set -g fish_color_autosuggestion 81658f
  set -g fish_color_cwd a8e0ff
  set -g fish_color_cwd_root ff5e90
  set -g fish_color_user 9ff0d0
  set -g fish_color_host cdb8ff
  set -g fish_color_host_remote ffc9a8
  set -g fish_color_status ff5e90
  set -g fish_color_cancel --reverse
  set -g fish_color_match --background=4b274b
  set -g fish_color_search_match fff3ec --bold --background=352a4a
  set -g fish_color_history_current fff3ec --bold

  set -g fish_pager_color_progress 2a1626 --background=ff8fb1
  set -g fish_pager_color_completion f7e6ee
  set -g fish_pager_color_prefix ff8fb1 --bold --underline
  set -g fish_pager_color_description c5b0ce
  set -g fish_pager_color_selected_background --background=352a4a
  set -g fish_pager_color_selected_prefix fff3ec --bold --underline
  set -g fish_pager_color_selected_completion fff3ec
  set -g fish_pager_color_selected_description ffe6a3
else
  set -g fish_color_normal e3e1dd
  set -g fish_color_command f2f2f2
  set -g fish_color_keyword dc1f3a
  set -g fish_color_quote d1bc8c
  set -g fish_color_redirection d94a5e --bold
  set -g fish_color_end dc1f3a
  set -g fish_color_error ff4258 --bold
  set -g fish_color_param e3e1dd
  set -g fish_color_valid_path --underline
  set -g fish_color_option a8a195
  set -g fish_color_comment 686868 --italics
  set -g fish_color_selection f2f2f2 --bold --background=4b1a26
  set -g fish_color_operator d94a5e
  set -g fish_color_escape 78a8a3
  set -g fish_color_autosuggestion 686868
  set -g fish_color_cwd 7a95ad
  set -g fish_color_cwd_root ff4258
  set -g fish_color_user 9ccb7e
  set -g fish_color_host a8a195
  set -g fish_color_host_remote d1bc8c
  set -g fish_color_status ff4258
  set -g fish_color_cancel --reverse
  set -g fish_color_match --background=36171f
  set -g fish_color_search_match f2f2f2 --bold --background=4b1a26
  set -g fish_color_history_current f2f2f2 --bold

  set -g fish_pager_color_progress 0a0a0a --background=dc1f3a
  set -g fish_pager_color_completion e3e1dd
  set -g fish_pager_color_prefix ff4258 --bold --underline
  set -g fish_pager_color_description a8a195 --italics
  set -g fish_pager_color_selected_background --background=4b1a26
  set -g fish_pager_color_selected_prefix f2f2f2 --bold --underline
  set -g fish_pager_color_selected_completion f2f2f2
  set -g fish_pager_color_selected_description d1bc8c --italics
end

set -l __blood_root (dirname (dirname (status filename)))
if test -f "$__blood_root/fish_prompt.fish"
  source "$__blood_root/fish_prompt.fish"
end
if test -f "$__blood_root/fish_right_prompt.fish"
  source "$__blood_root/fish_right_prompt.fish"
end
true
