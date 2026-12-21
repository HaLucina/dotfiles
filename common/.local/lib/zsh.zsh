# ==============================================================================
# Zsh Library Loader
# ==============================================================================

# Library directory
typeset -g ZSH_LIB_DIR="$HOME/.local/lib/zsh"

# Loaded library cache
typeset -gA _ZSH_LIB_LOADED

# ------------------------------------------------------------------------------
# Internal loader
# ------------------------------------------------------------------------------

_zsh_lib_load() {
    emulate -L zsh

    local name="$1"
    local file="$2"

    # Skip already loaded libraries
    [[ -n "${_ZSH_LIB_LOADED[$name]-}" ]] && return 0

    # Check library file
    if [[ ! -f "$file" ]]; then
        print -u2 "use: library not found: $name"
        return 1
    fi

    # Load library
    source "$file" || return 1

    # Mark as loaded
    _ZSH_LIB_LOADED[$name]=1
}

# ------------------------------------------------------------------------------
# Public loader
# ------------------------------------------------------------------------------

use() {
    emulate -L zsh

    local target="$1"
    local file
    local module

    case "$target" in
        zsh)
            # Load all Zsh libraries
            for file in "$ZSH_LIB_DIR"/*.zsh; do
                [[ -f "$file" ]] || continue

                _zsh_lib_load "${file:t:r}" "$file" || return 1
            done
            ;;

        zsh::*)
            # Load a specific Zsh library
            module="${target#zsh::}"
            file="$ZSH_LIB_DIR/$module.zsh"

            _zsh_lib_load "$module" "$file"
            ;;

        *)
            print -u2 "use: unknown library: $target"
            return 1
            ;;
    esac
}
