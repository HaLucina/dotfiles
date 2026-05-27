# ==============================================================================
# Auto Shell Library Loader
# ==============================================================================
typeset -g _SHELL_LIB_DIR="${0:A:h}"
if [[ "$_SHELL_LIB_DIR" == "." ]]; then
    _SHELL_LIB_DIR="$HOME/.local/lib/shell"
fi

# 起動速度最優先のため、シンプルな組み込みループで安全に source
if [ -d "$_SHELL_LIB_DIR" ]; then
    for _lib_file in "$_SHELL_LIB_DIR"/*.sh; do
        if [ -f "$_lib_file" ] && [[ "${_lib_file:t}" != "init.sh" ]]; then
            source "$_lib_file"
        fi
    done
fi

unset _SHELL_LIB_DIR _lib_file
