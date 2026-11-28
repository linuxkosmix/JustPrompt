
# ── USER CONFIGURATION ─────────────────────

# Distribution name
JP_DISTRO="openSUSE"

# Distribution segment
JP_DISTRO_BG="green"
JP_DISTRO_FG="black"

# Directory segment
JP_PATH_BG="blue"
JP_PATH_FG="white"

# Git branch segment
JP_GIT_BG="green"
JP_GIT_FG="black"

# Command prompt color
JP_PROMPT_FG="white"

# Symbols
JP_FOLDER_ICON=""
JP_GIT_ICON=""
JP_PROMPT_SYMBOL="❯"

# ── END OF USER CONFIGURATION ───────────────


# Git integration
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats '%b'

# Prompt renderer
function _justprompt_precmd() {
    vcs_info

    local prompt_string=""
    local branch="${vcs_info_msg_0_}"

    # Distribution segment
    prompt_string+="%K{$JP_DISTRO_BG}"
    prompt_string+="%F{$JP_DISTRO_FG} $JP_DISTRO %f"

    # Directory segment
    prompt_string+="%K{$JP_PATH_BG}"
    prompt_string+="%F{$JP_DISTRO_BG}"
    prompt_string+="%F{$JP_PATH_FG} $JP_FOLDER_ICON %~ %f"

    # Git segment (only inside repositories)
    if [[ -n "$branch" ]]; then
        branch="${branch//\%/%%}"

        prompt_string+="%K{$JP_GIT_BG}"
        prompt_string+="%F{$JP_PATH_BG}"
        prompt_string+="%F{$JP_GIT_FG} $JP_GIT_ICON $branch %f"

        # Git segment ending
        prompt_string+="%k%F{$JP_GIT_BG}%f"
    else
        # Directory segment ending
        prompt_string+="%k%F{$JP_PATH_BG}%f"
    fi

    # Final two-line prompt
    PROMPT="${prompt_string}"$'\n'"%F{$JP_PROMPT_FG}$JP_PROMPT_SYMBOL%f "
}

# Register prompt hook
autoload -Uz add-zsh-hook
add-zsh-hook precmd _justprompt_precmd
