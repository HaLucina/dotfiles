# Zsh Libraries
use zsh

# ==============================================================================
# Existing User Functions
# ==============================================================================


f_pss() {
    require_args "${funcstack[1]}" 1 "$@" || return 1
    ps aux | grep -E "PID|$1" | grep -v grep
}

f_gre() {
    require_args "${funcstack[1]}" 2 "$@" || return 1
    grep -E "$1" -rl "$2"
}

f_gcm() {
    # Commit and push changes with a commit message check.
    if [ -z "$*" ]; then
        echo "Please enter a commit message."
        return 1
    fi
    git commit -m "$*" && git push
}

f_vz() {
    echo 'Fuzzy open and edit zsh config parts using fzf and nvim.'

    local dir="$HOME/dotfiles/zsh"
    local selected

    selected=$(
        lib_fzf_select_file \
            "Select zsh config: " \
            "" \
            "$dir"
    ) || return 0

    [[ -n "$selected" ]] || return 0

    nvim -- "$selected"
}

f_vn() {
    echo 'Fuzzy open and edit Neovim config parts using fzf and nvim.'

    local core_dir="$HOME/dotfiles/nvim/.config/nvim/lua/my/core"
    local plugins_dir="$HOME/dotfiles/nvim/.config/nvim/lua/my/plugins"
    local selected_dir
    local selected_file

    # Select config directory
    selected_dir=$(
        printf "%s\n%s\n" "$core_dir" "$plugins_dir" |
            fzf \
                --height=40% \
                --reverse \
                --border \
                --prompt="Select config directory: "
    ) || return 0

    [[ -n "$selected_dir" ]] || return 0

    # Select Lua file
    selected_file=$(
        lib_fzf_select_file \
            "Select lua part in ${selected_dir:t}: " \
            "lua" \
            "$selected_dir"
    ) || return 0

    [[ -n "$selected_file" ]] || return 0

    nvim -- "$selected_file"
}

# yazi
# --- Yazi Shell Wrapper ---
f_y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}
