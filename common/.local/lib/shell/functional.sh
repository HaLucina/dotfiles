# ==============================================================================
# Zsh Functional Programming Extensions (map, filter, fold)
# ==============================================================================
# Inspired by Nicholas Sterling's blog post:
# https://nicholassterling.wordpress.com/2012/03/30/a-zsh-map-function/
#
# These functions allow inline lambda expression strings to process 
# standard input or array elements dynamically.
# ==============================================================================

function map() {
    local fabric="$1"
    shift
    local item

    if (( $# > 0 )); then
        for item in "$@"; do
            eval "${fabric//\$1/\$item}"
        done
    else
        while IFS= read -r item; do
            eval "${fabric//\$1/\$item}"
        done
    fi
}

function filter() {
    local fabric="$1"
    shift
    local item

    if (( $# > 0 )); then
        for item in "$@"; do
            if eval "${fabric//\$1/\$item}" >/dev/null 2>&1; then
                echo "$item"
            fi
        done
    else
        while IFS= read -r item; do
            if eval "${fabric//\$1/\$item}" >/dev/null 2>&1; then
                echo "$item"
            fi
        done
    fi
}

function fold() {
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
    echo "$acc"
}
