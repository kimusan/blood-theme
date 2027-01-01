function fish_right_prompt --description "Blood theme right prompt showing command duration"
  if test "$CMD_DURATION" -gt 1500 2>/dev/null
    set -l c_bg 161616
    set -l c_fg d1bc8c
    if test "$blood_theme_variant" = hemo
      set c_bg 1d1730
      set c_fg ffe6a3
    end
    set -l secs (math -s1 "$CMD_DURATION / 1000")
    set_color -b $c_bg $c_fg
    echo -n " "$secs"s "
    set_color normal
  end
end
