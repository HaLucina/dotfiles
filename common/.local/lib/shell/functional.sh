# ==============================================================================
# Zsh Functional Programming Extensions (Ultimate Full-Spec Version)
# ==============================================================================
# Refactored from Nicholas Sterling's blog post:
# https://nicholassterling.wordpress.com/2012/03/30/a-zsh-map-function/
#
# Credits to Nicholas Sterling for the core concept and shorthand design.
# Custom-tailored with 'lib_' prefix and optimized for halucina's dotfiles.
# Includes the author's envisioned 'fold' and his robust 'TEST' debugger.
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. lib_map & lib_mapa (Evaluate and Print)
# ------------------------------------------------------------------------------
function lib_map() {
    local fabric="$1"; shift
    local item result=0

    if (( $# > 0 )); then
        for item in "$@"; do
            eval "print -- \"${fabric//\$1/\$item}\"" || result=$?
        done
    else
        while IFS= read -r item; do
            eval "print -- \"${fabric//\$1/\$item}\"" || result=$?
        done
    fi
    return $result
}

# Shorthand for arithmetic evaluation (e.g., lib_mapa '2 * $1' 1 2 3)
function lib_mapa() {
    local fabric="\$[ $1 ]"; shift
    lib_map "$fabric" "$@"
}

# ------------------------------------------------------------------------------
# 2. lib_each & lib_eachf (Execute Commands / Side Effects)
# ------------------------------------------------------------------------------
function lib_each() {
    local fabric="$1"; shift
    local item result=0

    if (( $# > 0 )); then
        for item in "$@"; do
            eval "${fabric//\$1/\$item}" || result=$?
        done
    else
        while IFS= read -r item; do
            eval "${fabric//\$1/\$item}" || result=$?
        done
    fi
    return $result
}

# Shorthand for standard commands (e.g., lib_eachf "rm -f" *.tmp)
function lib_eachf() {
    local fabric="$1 \"\$1\""; shift
    lib_each "$fabric" "$@"
}

# ------------------------------------------------------------------------------
# 3. lib_filter, lib_filterf, lib_filtera (Conditional Filtering)
# ------------------------------------------------------------------------------
function lib_filter() {
    local fabric="$1"; shift
    local item

    if (( $# > 0 )); then
        for item in "$@"; do
            if eval "${fabric//\$1/\$item}" >/dev/null 2>&1; then
                print -- "$item"
            fi
        done
    else
        while IFS= read -r item; do
            if eval "${fabric//\$1/\$item}" >/dev/null 2>&1; then
                print -- "$item"
            fi
        done
    fi
    return 0
}

# Shorthand for file tests / commands (e.g., lib_filterf "[ -d ]" *)
function lib_filterf() {
    local fabric="$1 \"\$1\""; shift
    lib_filter "$fabric" "$@"
}

# Shorthand for arithmetic relations (e.g., lib_filtera '$1 > 10' 5 12 8)
function lib_filtera() {
    local fabric="(( $1 ))"; shift
    lib_filter "$fabric" "$@"
}

# ------------------------------------------------------------------------------
# 4. lib_fold (Accumulator / Reduce)
# ------------------------------------------------------------------------------
function lib_fold() {
    local fabric="$1"
    local acc="$2"
    shift 2
    local item

    if (( $# > 0 )); then
        for item in "$@"; do
            acc=$(eval "${fabric//\$1/\$item}")
        done
    else
        while IFS= read -r item; do
            acc=$(eval "${fabric//\$1/\$item}")
        done
    fi
    print -- "$acc"
}

# ------------------------------------------------------------------------------
# 5. lib_test (Functional Debugger / Quoting Verifier)
# ------------------------------------------------------------------------------
# Directly adopted from Sterling's test suite, routing metadata to stderr (u2)
# so it doesn't disrupt standard output pipelines.
function lib_test() {
    print -u2 -- "TEST: ${(qq)@}"
    "$@"
}
