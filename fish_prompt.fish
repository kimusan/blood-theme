function fish_prompt --description "Blood theme prompt for Fish / Oh My Fish"
  set -l last_status $status

  set -l variant blood
  if set -q blood_theme_variant
    switch "$blood_theme_variant"
      case blood hemo
        set variant "$blood_theme_variant"
    end
  end

  if test "$variant" = hemo
    set -f c_accent ff8fb1
    set -f c_err ff5e90
    set -f c_cwd a8e0ff
    set -f c_git cdb8ff
    set -f c_dirty ffe6a3
    set -f c_staged 9ff0d0
    set -f c_ssh ffc9a8
    set -f c_muted a4819a
  else
    set -f c_accent dc1f3a
    set -f c_err ff4258
    set -f c_cwd 7a95ad
    set -f c_git a8a195
    set -f c_dirty d1bc8c
    set -f c_staged 9ccb7e
    set -f c_ssh d1bc8c
    set -f c_muted 686868
  end

  # Vi mode badge when vi key bindings are active
  if test "$fish_key_bindings" = fish_vi_key_bindings
    or test "$fish_key_bindings" = fish_hybrid_key_bindings
    switch $fish_bind_mode
      case default
        set_color --bold $c_accent
        echo -n '[N] '
      case insert
        set_color $c_muted
        echo -n '[I] '
      case replace replace_one
        set_color --bold $c_dirty
        echo -n '[R] '
      case visual
        set_color --bold $c_git
        echo -n '[V] '
    end
    set_color normal
  end

  # SSH host indicator
  if set -q SSH_CONNECTION
    set_color $c_ssh
    echo -n "$USER"(prompt_hostname)" "
    set_color normal
  end

  # Working directory
  if fish_is_root_user
    set_color --bold $c_err
  else
    set_color --bold $c_cwd
  end
  echo -n (prompt_pwd)
  set_color normal

  # Git branch & status
  if command -sq git
    set -l branch (command git symbolic-ref --short HEAD 2>/dev/null; or command git rev-parse --short HEAD 2>/dev/null)
    if test -n "$branch"
      set_color $c_muted
      echo -n ' '
      set_color $c_git
      echo -n "$branch"

      set -l git_porcelain (command git status --porcelain --ignore-submodules=dirty 2>/dev/null)
      if test -n "$git_porcelain"
        set -l has_staged 0
        set -l has_dirty 0
        for line in $git_porcelain
          if string match -qr '^[MADRC]' -- "$line"
            set has_staged 1
          end
          if string match -qr '^.[MADRC?]' -- "$line"
            set has_dirty 1
          end
        end
        if test $has_staged -eq 1
          set_color $c_staged
          echo -n '+'
        end
        if test $has_dirty -eq 1
          set_color $c_dirty
          echo -n '*'
        end
      end
      set_color normal
    end
  end

  # Exit status & prompt glyph
  if test $last_status -ne 0
    set_color --bold $c_err
    echo -n " [$last_status] ❯ "
  else
    set_color --bold $c_accent
    echo -n " ❯ "
  end
  set_color normal
end
