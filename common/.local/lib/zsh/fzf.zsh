# ==============================================================================
# fzf Utilities
# ==============================================================================

# Select a file using fd and fzf.
#
# Arguments:
#   $1: fzf prompt
#   $2: file extension (empty for all extensions)
#   $3...: search directories (default: current directory)
#
# Output:
#   Selected file path to stdout
#
# Example:
#   selected=$(lib_fzf_select_file "Rust scripts > " rs "$SRC_DIR")

function lib_fzf_select_file() {
    emulate -L zsh

    if (( $# < 2 )); then
        print -u2 "lib_fzf_select_file: expected prompt and extension arguments"
        return 2
    fi

    local prompt="$1"
    local extension="$2"
    shift 2

    # Check dependencies
    command -v fd >/dev/null 2>&1 || {
        print -u2 "lib_fzf_select_file: fd is not installed"
        return 1
    }

    command -v fzf >/dev/null 2>&1 || {
        print -u2 "lib_fzf_select_file: fzf is not installed"
        return 1
    }

    # Preview command
    local preview_cmd

    if command -v bat >/dev/null 2>&1; then
        preview_cmd='bat --style=numbers --color=always --line-range=:300 {}'
    else
        preview_cmd='sed -n "1,300p" {}'
    fi

    # fd arguments
    local -a fd_args
    local -a search_paths

    fd_args=(--type f --hidden --exclude .git)

    if [[ -n "$extension" ]]; then
        fd_args+=(--extension "$extension")
    fi

    if (( $# > 0 )); then
        search_paths=("$@")
    else
        search_paths=(.)
    fi

    # Select file
    local selected

    selected=$(
        fd "${fd_args[@]}" . "${search_paths[@]}" |
            sort |
            fzf \
                --height=90% \
                --reverse \
                --border \
                --preview "$preview_cmd" \
                --preview-window=right:60%:wrap \
                --prompt="$prompt"
    ) || return 0

    [[ -n "$selected" ]] || return 0

    # Return selected path
    print -r -- "$selected"
}
