#!/usr/bin/env bash
set -euo pipefail

# Blood Theme Interactive Installer
# https://github.com/kimusan/blood-theme

REPO_URL="https://github.com/kimusan/blood-theme.git"
VARIANT="blood"
ASSUME_YES=0
DRY_RUN=0
TMP_CLONE=""
TMP_LOG=""

# ------------------------------------------------------------------------------
# Colors (Blood palette: https://blood-lang.org/)
# ------------------------------------------------------------------------------
if [[ -t 1 ]] && [[ -z "${NO_COLOR:-}" ]]; then
  RST=$'\033[0m'
  BOLD=$'\033[1m'
  DIM=$'\033[2m'
  ITALIC=$'\033[3m'

  C_CRIMSON=$'\033[38;2;220;31;58m'      # #dc1f3a
  C_BRIGHT=$'\033[38;2;255;66;88m'      # #ff4258
  C_DEEP=$'\033[38;2;184;22;46m'        # #b8162e
  C_DRIP=$'\033[38;2;120;18;36m'        # #781224
  C_GOLD=$'\033[38;2;209;188;140m'      # #d1bc8c
  C_SAGE=$'\033[38;2;156;203;126m'      # #9ccb7e
  C_STEEL=$'\033[38;2;122;149;173m'     # #7a95ad
  C_STONE=$'\033[38;2;168;161;149m'     # #a8a195
  C_FG=$'\033[38;2;227;225;221m'        # #e3e1dd
  C_WHITE=$'\033[38;2;242;242;242m'     # #f2f2f2
  C_MUTED=$'\033[38;2;104;104;104m'     # #686868
  C_RULE=$'\033[38;2;64;64;64m'         # #404040
else
  RST="" BOLD="" DIM="" ITALIC=""
  C_CRIMSON="" C_BRIGHT="" C_DEEP="" C_DRIP=""
  C_GOLD="" C_SAGE="" C_STEEL="" C_STONE=""
  C_FG="" C_WHITE="" C_MUTED="" C_RULE=""
fi

cleanup() {
  printf '\033[?25h' 2>/dev/null || true
  if [[ -n "$TMP_CLONE" && -d "$TMP_CLONE" ]]; then
    rm -rf "$TMP_CLONE"
  fi
  if [[ -n "$TMP_LOG" && -f "$TMP_LOG" ]]; then
    rm -f "$TMP_LOG"
  fi
}
trap cleanup EXIT INT TERM

# ------------------------------------------------------------------------------
# CLI Arguments
# ------------------------------------------------------------------------------
usage() {
  cat <<EOF
${C_CRIMSON}${BOLD}blood-theme installer${RST}

Usage: ./install.sh [OPTIONS]

Options:
  -v, --variant <blood|hemo>   Select default active theme variant (default: blood)
  -y, --yes                    Install all detected sub-themes without prompting
      --dry-run                Preview actions without writing files
  -h, --help                   Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -v|--variant)
      [[ $# -lt 2 ]] && { echo "Missing value for $1" >&2; exit 1; }
      VARIANT="$2"
      shift 2
      ;;
    -y|--yes)
      ASSUME_YES=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "$VARIANT" != "blood" && "$VARIANT" != "hemo" ]]; then
  echo "Invalid variant '$VARIANT' (expected 'blood' or 'hemo')" >&2
  exit 1
fi

# ------------------------------------------------------------------------------
# UI Helpers
# ------------------------------------------------------------------------------
print_logo() {
  printf '\n'
  printf '  %s██████╗ ██╗      ██████╗  ██████╗ ██████╗ %s\n' "${C_BRIGHT}${BOLD}" "${RST}"
  printf '  %s██╔══██╗██║     ██╔═══██╗██╔═══██╗██╔══██╗%s\n' "${C_CRIMSON}${BOLD}" "${RST}"
  printf '  %s██████╔╝██║     ██║   ██║██║   ██║██║  ██║%s\n' "${C_CRIMSON}${BOLD}" "${RST}"
  printf '  %s██╔══██╗██║     ██║   ██║██║   ██║██║  ██║%s\n' "${C_DEEP}${BOLD}" "${RST}"
  printf '  %s██████╔╝███████╗╚██████╔╝╚██████╔╝██████╔╝%s\n' "${C_DEEP}${BOLD}" "${RST}"
  printf '  %s╚═════╝ ╚══════╝ ╚═════╝  ╚═════╝ ╚═════╝ %s\n' "${C_DRIP}" "${RST}"
  printf '  %s ┃   ╷     ╷       ┃        ╷       ┃   ╵ %s\n' "${C_CRIMSON}" "${RST}"
  printf '  %s ╹   •     ╹       ┃        •       ╹     %s\n' "${C_DEEP}" "${RST}"
  printf '  %s                   •                      %s\n' "${C_DRIP}" "${RST}"
  printf '  %sblood-theme%s %s·%s %sblood-lang.org color schemes%s\n' \
    "${C_WHITE}${BOLD}" "${RST}" "${C_CRIMSON}" "${RST}" "${C_STONE}" "${RST}"
  printf '  %s──────────────────────────────────────────%s\n\n' "${C_RULE}" "${RST}"
}

step_header() {
  local idx="$1" total="$2" title="$3" badge="${4:-}"
  printf '\n%s[%s/%s]%s %s%s%s' \
    "${C_CRIMSON}${BOLD}" "$idx" "$total" "${RST}" \
    "${C_WHITE}${BOLD}" "$title" "${RST}"
  if [[ -n "$badge" ]]; then
    printf ' %s(%s)%s' "${C_MUTED}" "$badge" "${RST}"
  fi
  printf '\n'
}

info_line() {
  printf '  %s•%s %s%s%s\n' "${C_MUTED}" "${RST}" "${C_FG}" "$1" "${RST}"
}

hint_line() {
  printf '  %s›%s %s%s%s\n' "${C_GOLD}" "${RST}" "${C_GOLD}" "$1" "${RST}"
}

skip_line() {
  printf '  %s– %s%s\n' "${C_MUTED}" "$1" "${RST}"
}

ok_line() {
  printf '  %s✓%s %s%s%s\n' "${C_SAGE}${BOLD}" "${RST}" "${C_FG}" "$1" "${RST}"
}

err_line() {
  printf '  %s✗%s %s%s%s\n' "${C_BRIGHT}${BOLD}" "${RST}" "${C_BRIGHT}" "$1" "${RST}"
}

prompt_yn() {
  local question="$1" default="${2:-y}"
  if [[ "$ASSUME_YES" -eq 1 ]]; then
    return 0
  fi

  local hint="[Y/n]"
  [[ "$default" == "n" ]] && hint="[y/N]"

  local answer=""
  printf '  %s?%s %s%s%s %s%s%s ' \
    "${C_CRIMSON}${BOLD}" "${RST}" \
    "${C_FG}" "$question" "${RST}" \
    "${C_MUTED}" "$hint" "${RST}"

  if [[ -r /dev/tty ]]; then
    read -r answer </dev/tty || answer=""
  else
    read -r answer || answer=""
  fi

  answer="${answer,,}"
  if [[ -z "$answer" ]]; then
    [[ "$default" == "y" ]]
  elif [[ "$answer" == "y" || "$answer" == "yes" ]]; then
    return 0
  else
    return 1
  fi
}

choose_variant() {
  if [[ "$ASSUME_YES" -eq 1 ]]; then
    info_line "Active variant: ${C_CRIMSON}${VARIANT}${RST}"
    return 0
  fi

  printf '%sChoose your default active theme variant:%s\n' "${C_WHITE}${BOLD}" "${RST}"
  printf '  %s1)%s %sblood%s %s— warm ink-black & printed crimson (default)%s\n' \
    "${C_CRIMSON}${BOLD}" "${RST}" "${C_WHITE}${BOLD}" "${RST}" "${C_MUTED}" "${RST}"
  printf '  %s2)%s %shemo%s  %s— midnight plum & cotton-candy pastel%s\n' \
    "${C_CRIMSON}${BOLD}" "${RST}" "${C_WHITE}${BOLD}" "${RST}" "${C_MUTED}" "${RST}"
  printf '  %s?%s Select %s[1/2]%s %s(default: 1)%s: ' \
    "${C_CRIMSON}${BOLD}" "${RST}" "${C_MUTED}" "${RST}" "${C_MUTED}" "${RST}"

  local choice=""
  if [[ -r /dev/tty ]]; then
    read -r choice </dev/tty || choice=""
  else
    read -r choice || choice=""
  fi

  case "${choice,,}" in
    2|hemo|h) VARIANT="hemo" ;;
    *)        VARIANT="blood" ;;
  esac
  ok_line "Selected variant: ${C_GOLD}${VARIANT}${RST} (both variants will be copied where supported)"
}

# Run a command quietly with an animated Blood spinner.
# Usage: run_with_spinner "Label" cmd [args...]
run_with_spinner() {
  local label="$1"
  shift

  if [[ "$DRY_RUN" -eq 1 ]]; then
    ok_line "[dry-run] $label"
    return 0
  fi

  TMP_LOG="$(mktemp)"
  local frames=('⠋' '⠙' '⠹' '⠸' '⠼' '⠴' '⠦' '⠧' '⠇' '⠏')

  "$@" >"$TMP_LOG" 2>&1 &
  local pid=$!

  local i=0
  printf '\033[?25l' 2>/dev/null || true
  while kill -0 "$pid" 2>/dev/null; do
    local frame="${frames[$((i % ${#frames[@]}))]}"
    printf '\r  %s%s%s %s%s%s' "${C_CRIMSON}" "$frame" "${RST}" "${C_FG}" "$label" "${RST}"
    i=$((i + 1))
    sleep 0.07
  done

  local rc=0
  wait "$pid" || rc=$?
  printf '\r\033[2K'
  printf '\033[?25h' 2>/dev/null || true

  if [[ "$rc" -eq 0 ]]; then
    ok_line "$label"
  else
    err_line "$label"
    if [[ -s "$TMP_LOG" ]]; then
      sed 's/^/    /' "$TMP_LOG" | head -n 6 >&2
    fi
  fi
  rm -f "$TMP_LOG"
  TMP_LOG=""
  return "$rc"
}

# Backup cfg if present, replace matching line or append replacement.
update_config_line() {
  local cfg="$1" pattern="$2" replacement="$3"
  mkdir -p "$(dirname "$cfg")"
  [[ -f "$cfg" ]] && cp -f "$cfg" "${cfg}.bak"
  if [[ -f "$cfg" ]] && grep -qE "$pattern" "$cfg"; then
    awk -v pat="$pattern" -v rep="$replacement" '
      !done && $0 ~ pat { print rep; done=1; next }
      { print }
    ' "$cfg" >"${cfg}.tmp" && mv "${cfg}.tmp" "$cfg"
  else
    printf '\n%s\n' "$replacement" >>"$cfg"
  fi
}

# ------------------------------------------------------------------------------
# Source Resolution (local repo or curl | bash)
# ------------------------------------------------------------------------------
SCRIPT_SRC="${BASH_SOURCE[0]:-$0}"
SCRIPT_DIR="$(cd -- "$(dirname -- "$SCRIPT_SRC")" 2>/dev/null && pwd || pwd)"
if [[ -f "$SCRIPT_DIR/palette/blood.json" && -d "$SCRIPT_DIR/neovim" ]]; then
  SRC_DIR="$SCRIPT_DIR"
else
  TMP_CLONE="$(mktemp -d)"
  SRC_DIR="$TMP_CLONE/blood-theme"
fi

XDG_CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
XDG_DATA="${XDG_DATA_HOME:-$HOME/.local/share}"

INSTALLED_SUMMARY=()
NOTES_SUMMARY=()

# ------------------------------------------------------------------------------
# Main Wizard
# ------------------------------------------------------------------------------
print_logo

if [[ -n "$TMP_CLONE" ]]; then
  command -v git >/dev/null 2>&1 || {
    err_line "git is required to download blood-theme"
    exit 1
  }
  run_with_spinner "Fetching blood-theme repository" \
    git clone --depth 1 --quiet "$REPO_URL" "$SRC_DIR"
fi

choose_variant

# 1. Neovim / LazyVim
NVIM_CFG="$XDG_CFG/nvim"
NVIM_STATUS="not detected"
command -v nvim >/dev/null 2>&1 && NVIM_STATUS="detected"
[[ -d "$NVIM_CFG/lua/plugins" ]] && NVIM_STATUS="LazyVim detected"

step_header 1 6 "Neovim / LazyVim" "$NVIM_STATUS"
if prompt_yn "Install Neovim colorscheme?" "y"; then
  if [[ -d "$NVIM_CFG/lua/plugins" ]]; then
    NVIM_PLUGIN_FILE="$NVIM_CFG/lua/plugins/blood-theme.lua"
    write_lazyvim_spec() {
      mkdir -p "$NVIM_CFG/lua/plugins"
      [[ -f "$NVIM_PLUGIN_FILE" ]] && cp -f "$NVIM_PLUGIN_FILE" "${NVIM_PLUGIN_FILE}.bak"
      cat >"$NVIM_PLUGIN_FILE" <<EOF
return {
  {
    "kimusan/blood-theme",
    lazy = false,
    priority = 1000,
    init = function(plugin)
      vim.opt.rtp:append(plugin.dir .. "/neovim")
    end,
    config = function()
      require("blood").setup({
        variant = "${VARIANT}",
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "${VARIANT}",
    },
  },
}
EOF
    }
    run_with_spinner "Writing LazyVim spec to $NVIM_PLUGIN_FILE" write_lazyvim_spec
    INSTALLED_SUMMARY+=("Neovim (LazyVim spec -> $NVIM_PLUGIN_FILE)")
  else
    NVIM_PACK_DIR="$XDG_DATA/nvim/site/pack/blood/start/blood-theme"
    install_nvim_pack() {
      mkdir -p "$(dirname "$NVIM_PACK_DIR")"
      rm -rf "$NVIM_PACK_DIR"
      cp -R "$SRC_DIR/neovim" "$NVIM_PACK_DIR"
    }
    run_with_spinner "Installing Neovim package to $NVIM_PACK_DIR" install_nvim_pack
    INSTALLED_SUMMARY+=("Neovim ($NVIM_PACK_DIR)")
    NOTES_SUMMARY+=("Neovim: add 'vim.cmd.colorscheme(\"${VARIANT}\")' to your init.lua")
    hint_line "Add to init.lua: vim.cmd.colorscheme(\"${VARIANT}\")"
  fi
else
  skip_line "Skipped Neovim"
fi

# 2. Fish Shell
FISH_THEMES_DIR="$XDG_CFG/fish/themes"
OMF_DIR="${OMF_PATH:-$XDG_DATA/omf}"
OMF_CFG="${OMF_CONFIG:-$XDG_CFG/omf}"
HAS_OMF=0
FISH_STATUS="not detected"
if command -v fish >/dev/null 2>&1; then
  FISH_STATUS="detected"
  if [[ -f "$OMF_DIR/init.fish" ]]; then
    HAS_OMF=1
    FISH_STATUS="Oh My Fish detected"
  fi
fi

step_header 2 6 "Fish Shell" "$FISH_STATUS"
if prompt_yn "Install Fish shell themes?" "y"; then
  install_fish_themes() {
    mkdir -p "$FISH_THEMES_DIR"
    cp -f "$SRC_DIR/fish/blood.theme" "$SRC_DIR/fish/hemo.theme" "$FISH_THEMES_DIR/"
    if command -v fish >/dev/null 2>&1; then
      fish -c "fish_config theme choose ${VARIANT}; and printf 'y\n' | fish_config theme save ${VARIANT} >/dev/null"
    fi
  }
  run_with_spinner "Installing and activating Fish '${VARIANT}' theme" install_fish_themes
  INSTALLED_SUMMARY+=("Fish ($FISH_THEMES_DIR)")

  if [[ "$HAS_OMF" -eq 1 ]] && prompt_yn "Install & activate Oh My Fish theme (blood-theme)?" "y"; then
    install_omf_theme() {
      local omf_url="${BLOOD_OMF_URL:-https://github.com/kimusan/blood-theme}"
      OMF_PATH="$OMF_DIR" OMF_CONFIG="$OMF_CFG" XDG_CONFIG_HOME="$XDG_CFG" XDG_DATA_HOME="$XDG_DATA" \
        fish -c '
          source "$OMF_PATH/init.fish"
          set -g fish_function_path "$OMF_PATH/pkg/omf/functions" "$OMF_PATH/pkg/omf/functions/"{cli,core,index,packages,repo,themes,util,bundle} $fish_function_path
          source "$OMF_PATH/pkg/omf/functions/omf.fish"
          set -U blood_theme_variant "'"${VARIANT}"'"

          if test -d "$OMF_PATH/pkg/blood-theme"
            omf remove blood-theme >/dev/null 2>&1; or rm -rf "$OMF_PATH/pkg/blood-theme"
          end

          if test -d "$OMF_PATH/themes/blood-theme"
            if test -d "$OMF_PATH/themes/blood-theme/.git"
              omf update blood-theme >/dev/null 2>&1; or true
            end
            source "$OMF_PATH/themes/blood-theme/hooks/install.fish" >/dev/null 2>&1
          else
            omf install "'"$omf_url"'" >/dev/null 2>&1
              or omf.packages.install "'"$omf_url"'" >/dev/null 2>&1
          end

          if functions -q blood_theme
            blood_theme "'"${VARIANT}"'" >/dev/null 2>&1
          end
        '
    }
    run_with_spinner "Installing Oh My Fish theme (blood-theme · ${VARIANT})" install_omf_theme
    INSTALLED_SUMMARY+=("Oh My Fish ($OMF_DIR/themes/blood-theme)")
  fi
else
  skip_line "Skipped Fish Shell"
fi

# 3. Ghostty
GHOSTTY_DIR="$XDG_CFG/ghostty"
GHOSTTY_THEMES="$GHOSTTY_DIR/themes"
GHOSTTY_STATUS="not detected"
command -v ghostty >/dev/null 2>&1 && GHOSTTY_STATUS="detected"

step_header 3 6 "Ghostty" "$GHOSTTY_STATUS"
if prompt_yn "Install Ghostty themes?" "y"; then
  install_ghostty() {
    mkdir -p "$GHOSTTY_THEMES"
    cp -f "$SRC_DIR/ghostty/blood" "$SRC_DIR/ghostty/hemo" "$GHOSTTY_THEMES/"
  }
  run_with_spinner "Copying Ghostty themes to $GHOSTTY_THEMES" install_ghostty
  INSTALLED_SUMMARY+=("Ghostty ($GHOSTTY_THEMES)")

  if prompt_yn "Set 'theme = ${VARIANT}' in $GHOSTTY_DIR/config?" "n"; then
    configure_ghostty() {
      update_config_line "$GHOSTTY_DIR/config" '^[[:space:]]*theme[[:space:]]*=' "theme = ${VARIANT}"
    }
    run_with_spinner "Updating Ghostty config" configure_ghostty
  else
    hint_line "Add to ~/.config/ghostty/config: theme = ${VARIANT}"
    NOTES_SUMMARY+=("Ghostty: add 'theme = ${VARIANT}' to $GHOSTTY_DIR/config")
  fi
else
  skip_line "Skipped Ghostty"
fi

# 4. Kitty
KITTY_DIR="$XDG_CFG/kitty"
KITTY_THEMES="$KITTY_DIR/themes"
KITTY_STATUS="not detected"
command -v kitty >/dev/null 2>&1 && KITTY_STATUS="detected"

step_header 4 6 "Kitty" "$KITTY_STATUS"
if prompt_yn "Install Kitty themes?" "y"; then
  install_kitty() {
    mkdir -p "$KITTY_THEMES"
    cp -f "$SRC_DIR/kitty/blood.conf" "$SRC_DIR/kitty/hemo.conf" "$KITTY_THEMES/"
  }
  run_with_spinner "Copying Kitty themes to $KITTY_THEMES" install_kitty
  INSTALLED_SUMMARY+=("Kitty ($KITTY_THEMES)")

  if prompt_yn "Include 'themes/${VARIANT}.conf' in $KITTY_DIR/kitty.conf?" "n"; then
    configure_kitty() {
      update_config_line "$KITTY_DIR/kitty.conf" '^[[:space:]]*include[[:space:]]+themes/(blood|hemo)\.conf' "include themes/${VARIANT}.conf"
    }
    run_with_spinner "Updating Kitty config" configure_kitty
  else
    hint_line "Add to ~/.config/kitty/kitty.conf: include themes/${VARIANT}.conf"
    NOTES_SUMMARY+=("Kitty: add 'include themes/${VARIANT}.conf' to $KITTY_DIR/kitty.conf")
  fi
else
  skip_line "Skipped Kitty"
fi

# 5. Alacritty
ALACRITTY_DIR="$XDG_CFG/alacritty"
ALACRITTY_THEMES="$ALACRITTY_DIR/themes"
ALACRITTY_STATUS="not detected"
command -v alacritty >/dev/null 2>&1 && ALACRITTY_STATUS="detected"

step_header 5 6 "Alacritty" "$ALACRITTY_STATUS"
if prompt_yn "Install Alacritty themes?" "y"; then
  install_alacritty() {
    mkdir -p "$ALACRITTY_THEMES"
    cp -f "$SRC_DIR/alacritty/blood.toml" "$SRC_DIR/alacritty/hemo.toml" "$ALACRITTY_THEMES/"
  }
  run_with_spinner "Copying Alacritty themes to $ALACRITTY_THEMES" install_alacritty
  INSTALLED_SUMMARY+=("Alacritty ($ALACRITTY_THEMES)")
  hint_line "Import in ~/.config/alacritty/alacritty.toml under [general]:"
  hint_line "  import = [\"~/.config/alacritty/themes/${VARIANT}.toml\"]"
  NOTES_SUMMARY+=("Alacritty: import \"~/.config/alacritty/themes/${VARIANT}.toml\" under [general] in $ALACRITTY_DIR/alacritty.toml")
else
  skip_line "Skipped Alacritty"
fi

# 6. Zellij
ZELLIJ_DIR="$XDG_CFG/zellij"
ZELLIJ_THEMES="$ZELLIJ_DIR/themes"
ZELLIJ_LAYOUTS="$ZELLIJ_DIR/layouts"
ZJSTATUS_LAYOUT=""
if compgen -G "$ZELLIJ_LAYOUTS/*.kdl" >/dev/null 2>&1; then
  ZJSTATUS_LAYOUT="$(grep -l "zjstatus" "$ZELLIJ_LAYOUTS"/*.kdl 2>/dev/null | head -n 1 || true)"
fi

ZELLIJ_STATUS="not detected"
if command -v zellij >/dev/null 2>&1; then
  ZELLIJ_STATUS="detected"
  [[ -n "$ZJSTATUS_LAYOUT" ]] && ZELLIJ_STATUS="detected · zjstatus"
fi

step_header 6 6 "Zellij" "$ZELLIJ_STATUS"
if prompt_yn "Install Zellij themes?" "y"; then
  install_zellij() {
    mkdir -p "$ZELLIJ_THEMES" "$ZELLIJ_LAYOUTS"
    cp -f "$SRC_DIR/zellij/blood.kdl" "$SRC_DIR/zellij/hemo.kdl" "$ZELLIJ_THEMES/"
    cp -f "$SRC_DIR/zellij/zjstatus/blood.kdl" "$ZELLIJ_LAYOUTS/blood.kdl"
    cp -f "$SRC_DIR/zellij/zjstatus/hemo.kdl" "$ZELLIJ_LAYOUTS/hemo.kdl"
  }
  run_with_spinner "Copying Zellij & zjstatus themes to $ZELLIJ_DIR" install_zellij
  INSTALLED_SUMMARY+=("Zellij ($ZELLIJ_THEMES)")

  if prompt_yn "Set 'theme \"${VARIANT}\"' in $ZELLIJ_DIR/config.kdl?" "n"; then
    configure_zellij() {
      update_config_line "$ZELLIJ_DIR/config.kdl" '^[[:space:]]*theme[[:space:]]+"[^"]+"' "theme \"${VARIANT}\""
      if command -v zellij >/dev/null 2>&1; then
        zellij --config-dir "$ZELLIJ_DIR" setup --check >/dev/null
      fi
    }
    run_with_spinner "Updating and validating Zellij config" configure_zellij
  else
    hint_line "Add to ~/.config/zellij/config.kdl: theme \"${VARIANT}\""
    NOTES_SUMMARY+=("Zellij: add 'theme \"${VARIANT}\"' to $ZELLIJ_DIR/config.kdl")
  fi

  if [[ -n "$ZJSTATUS_LAYOUT" ]] && grep -qE '^[[:space:]]*color_bg[[:space:]]+' "$ZJSTATUS_LAYOUT"; then
    if prompt_yn "Apply '${VARIANT}' zjstatus palette to $(basename "$ZJSTATUS_LAYOUT")?" "n"; then
      configure_zjstatus() {
        local c_bg c_bg2 c_fg c_dim c_accent c_active c_alert
        if [[ "$VARIANT" == "hemo" ]]; then
          c_bg="#161127" c_bg2="#271e39" c_fg="#f7e6ee" c_dim="#a4819a"
          c_accent="#ff8fb1" c_active="#ff5e90" c_alert="#ffe6a3"
        else
          c_bg="#0a0a0a" c_bg2="#1d1d1d" c_fg="#e3e1dd" c_dim="#686868"
          c_accent="#dc1f3a" c_active="#ff4258" c_alert="#d1bc8c"
        fi
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_bg[[:space:]]+'     "                color_bg     \"${c_bg}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_bg2[[:space:]]+'    "                color_bg2    \"${c_bg2}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_fg[[:space:]]+'     "                color_fg     \"${c_fg}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_dim[[:space:]]+'    "                color_dim    \"${c_dim}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_accent[[:space:]]+' "                color_accent \"${c_accent}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_active[[:space:]]+' "                color_active \"${c_active}\""
        update_config_line "$ZJSTATUS_LAYOUT" '^[[:space:]]*color_alert[[:space:]]+'  "                color_alert  \"${c_alert}\""
      }
      run_with_spinner "Updating zjstatus colors in $(basename "$ZJSTATUS_LAYOUT")" configure_zjstatus
    fi
  fi

  if prompt_yn "Set 'default_layout \"${VARIANT}\"' in $ZELLIJ_DIR/config.kdl?" "n"; then
    configure_zellij_layout() {
      update_config_line "$ZELLIJ_DIR/config.kdl" '^[[:space:]]*default_layout[[:space:]]+"[^"]+"' "default_layout \"${VARIANT}\""
    }
    run_with_spinner "Setting Zellij default_layout to '${VARIANT}'" configure_zellij_layout
  fi

  if [[ -f "$ZELLIJ_DIR/config.kdl" ]] && grep -qE '^[[:space:]]*session_serialization[[:space:]]+true' "$ZELLIJ_DIR/config.kdl"; then
    hint_line "Run 'zellij delete-session <name>' before restarting so new_tab_template reloads"
    NOTES_SUMMARY+=("Zellij: run 'zellij delete-session <name>' (instead of kill-session) to refresh cached new_tab_template")
  fi
else
  skip_line "Skipped Zellij"
fi

# ------------------------------------------------------------------------------
# Summary
# ------------------------------------------------------------------------------
printf '\n  %s──────────────────────────────────────────%s\n' "${C_RULE}" "${RST}"
printf '  %sInstallation complete%s\n\n' "${C_CRIMSON}${BOLD}" "${RST}"

if [[ ${#INSTALLED_SUMMARY[@]} -eq 0 ]]; then
  skip_line "No themes were installed."
else
  for item in "${INSTALLED_SUMMARY[@]}"; do
    ok_line "$item"
  done
fi

if [[ ${#NOTES_SUMMARY[@]} -gt 0 ]]; then
  printf '\n  %sNext steps:%s\n' "${C_GOLD}${BOLD}" "${RST}"
  for note in "${NOTES_SUMMARY[@]}"; do
    hint_line "$note"
  done
fi
printf '\n'
