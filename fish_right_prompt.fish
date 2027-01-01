function fish_right_prompt --description "Blood theme right prompt showing long command durations"
  if test "$CMD_DURATION" -gt 2000 2>/dev/null
    set -l c_muted 686868
    if test "$blood_theme_variant" = hemo
      set c_muted a4819a
    end
    set -l secs (math -s1 "$CMD_DURATION / 1000")
    set_color $c_muted
    echo -n "$secs"s
    set_color normal
  end
end
