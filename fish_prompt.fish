function fish_prompt --description "Blood theme two-line segmented prompt for Fish / Oh My Fish"
  set -l last_status $status

  set -l variant blood
  if set -q blood_theme_variant
    switch "$blood_theme_variant"
      case blood hemo
        set variant "$blood_theme_variant"
    end
  end

  if test "$variant" = hemo
    set -f c_stem 705576
    set -f c_badge_bg ff8fb1
    set -f c_badge_fg 2a1626
    set -f c_norm_bg ff5e90
    set -f c_vis_bg ffe6a3
    set -f c_rep_bg cdb8ff
    set -f c_dir_bg 271e39
    set -f c_dir_fg fff3ec
    set -f c_drop ff8fb1
    set -f c_git_clean_bg 1d1730
    set -f c_git_dirty_bg 352a4a
    set -f c_git_fg f1d5e3
    set -f c_staged 9ff0d0
    set -f c_dirty ffe6a3
    set -f c_untracked ff5e90
    set -f c_ahead a8e0ff
    set -f c_err_bg ff5e90
    set -f c_err_fg 2a1626
    set -f c_chev1 cdb8ff
    set -f c_chev2 ff8fb1
    set -f c_chev3 ff5e90
  else
    set -f c_stem 781224
    set -f c_badge_bg dc1f3a
    set -f c_badge_fg 0a0a0a
    set -f c_norm_bg ff4258
    set -f c_vis_bg d1bc8c
    set -f c_rep_bg b8162e
    set -f c_dir_bg 1d1d1d
    set -f c_dir_fg f2f2f2
    set -f c_drop dc1f3a
    set -f c_git_clean_bg 161616
    set -f c_git_dirty_bg 4b1a26
    set -f c_git_fg e3e1dd
    set -f c_staged 9ccb7e
    set -f c_dirty d1bc8c
    set -f c_untracked ff4258
    set -f c_ahead 7a95ad
    set -f c_err_bg ff4258
    set -f c_err_fg 0a0a0a
    set -f c_chev1 781224
    set -f c_chev2 dc1f3a
    set -f c_chev3 ff4258
  end

  set -l sep (printf '\ue0b0')
  set -l icon_drop (printf '\uf043')
  set -l icon_branch (printf '\ue0a0')
  if set -q blood_theme_ascii; and test "$blood_theme_ascii" = 1
    set sep ''
    set icon_drop '*'
    set icon_branch ''
  end

  # Line 1: ╭─[mode/user][  pwd ][  branch +*? ]
  set_color $c_stem
  echo -n '╭─'

  set -l prev_bg ''

  # Vi mode or root/SSH badge
  set -l badge_text ''
  set -l badge_bg $c_badge_bg
  set -l badge_fg $c_badge_fg

  if test "$fish_key_bindings" = fish_vi_key_bindings
    or test "$fish_key_bindings" = fish_hybrid_key_bindings
    switch $fish_bind_mode
      case default
        set badge_text 'N'
        set badge_bg $c_norm_bg
      case insert
        set badge_text 'I'
        set badge_bg $c_badge_bg
      case replace replace_one
        set badge_text 'R'
        set badge_bg $c_rep_bg
        if test "$variant" = blood
          set badge_fg f2f2f2
        end
      case visual
        set badge_text 'V'
        set badge_bg $c_vis_bg
    end
  end

  if fish_is_root_user
    if test -n "$badge_text"
      set badge_text "$badge_text · root"
    else
      set badge_text 'root'
    end
    set badge_bg $c_err_bg
    set badge_fg $c_err_fg
  else if set -q SSH_CONNECTION
    set -l host_tag "$USER@"(prompt_hostname)
    if test -n "$badge_text"
      set badge_text "$badge_text · $host_tag"
    else
      set badge_text "$host_tag"
    end
  else if test -z "$badge_text"
    set badge_text 'BLOOD'
    if test "$variant" = hemo
      set badge_text 'HEMO'
    end
  end

  set_color --bold -b $badge_bg $badge_fg
  echo -n " $badge_text "
  set prev_bg $badge_bg

  # Directory segment
  if test -n "$sep"
    set_color -b $c_dir_bg $prev_bg
    echo -n "$sep"
  end
  set_color -b $c_dir_bg $c_drop
  echo -n " $icon_drop "
  set_color --bold -b $c_dir_bg $c_dir_fg
  echo -n (prompt_pwd)" "
  set prev_bg $c_dir_bg

  # Git segment
  if command -sq git
    set -l branch (command git symbolic-ref --short HEAD 2>/dev/null; or command git rev-parse --short HEAD 2>/dev/null)
    if test -n "$branch"
      set -l git_porcelain (command git status --porcelain --ignore-submodules=dirty 2>/dev/null)
      set -l has_staged 0
      set -l has_dirty 0
      set -l has_untracked 0

      for line in $git_porcelain
        if string match -qr '^\?\?' -- "$line"
          set has_untracked 1
        else
          if string match -qr '^[MADRC]' -- "$line"
            set has_staged 1
          end
          if string match -qr '^.[MADRC]' -- "$line"
            set has_dirty 1
          end
        end
      end

      set -l git_bg $c_git_clean_bg
      if test $has_staged -eq 1 -o $has_dirty -eq 1 -o $has_untracked -eq 1
        set git_bg $c_git_dirty_bg
      end

      if test -n "$sep"
        set_color -b $git_bg $prev_bg
        echo -n "$sep"
      end

      set_color -b $git_bg $c_git_fg
      if test -n "$icon_branch"
        echo -n " $icon_branch $branch"
      else
        echo -n " $branch"
      end

      if test $has_staged -eq 1
        set_color --bold -b $git_bg $c_staged
        echo -n ' +'
      end
      if test $has_dirty -eq 1
        set_color --bold -b $git_bg $c_dirty
        echo -n ' *'
      end
      if test $has_untracked -eq 1
        set_color --bold -b $git_bg $c_untracked
        echo -n ' ?'
      end

      set -l counts (command git rev-list --left-right --count HEAD...@{upstream} 2>/dev/null)
      if test -n "$counts"
        set -l lr (string split \t -- "$counts")
        if test (count $lr) -eq 2
          if test "$lr[1]" -gt 0
            set_color -b $git_bg $c_ahead
            echo -n " ↑$lr[1]"
          end
          if test "$lr[2]" -gt 0
            set_color -b $git_bg $c_dirty
            echo -n " ↓$lr[2]"
          end
        end
      end

      echo -n ' '
      set prev_bg $git_bg
    end
  end

  # Error status pill if last command failed
  if test $last_status -ne 0
    if test -n "$sep"
      set_color -b $c_err_bg $prev_bg
      echo -n "$sep"
    end
    set_color --bold -b $c_err_bg $c_err_fg
    echo -n " ✗ $last_status "
    set prev_bg $c_err_bg
  end

  # Close final powerline cap
  if test -n "$sep"
    set_color -b normal $prev_bg
    echo -n "$sep"
  end
  set_color normal
  echo

  # Line 2: ╰─❯❯❯
  set_color $c_stem
  echo -n '╰─'
  set_color $c_chev1
  echo -n '❯'
  set_color $c_chev2
  echo -n '❯'
  set_color --bold $c_chev3
  echo -n '❯ '
  set_color normal
end
