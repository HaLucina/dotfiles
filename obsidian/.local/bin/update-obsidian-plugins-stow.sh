#!/bin/bash

# MyLib ---------------------------------------------------------------

source "$HOME/.local/lib/shell/log.sh"

# Constants -----------------------------------------------------------

DOTFILES_DIR="$HOME/dotfiles"
OBSIDIAN_PKG="obsidian"
REAL_PLUGINS_DIR="$HOME/Documents/obsidian/.obsidian/plugins"
DOT_PLUGINS_DIR="$DOTFILES_DIR/obsidian/Documents/obsidian/.obsidian/plugins"

# Core Logic (Functional Approach) ------------------------------------

# 1. 未管理のプラグインを特定し、data.jsonを移動する関数
# 引数: プラグインのフルパス
sync_plugin_setting() {
    local plugin_path="$1"
    local plugin_name=$(basename "$plugin_path")
    local target_dot_dir="$DOT_PLUGINS_DIR/$plugin_name"

    # 「dotfiles側に未存在」かつ「data.jsonが存在」する場合のみ実行 (Filter & Map)
    if [[ ! -d "$target_dot_dir" && -f "$plugin_path/data.json" ]]; then
        lib_log_info "New plugin detected: $plugin_name"
        mkdir -p "$target_dot_dir"
        mv "$plugin_path/data.json" "$target_dot_dir/"
    fi
}

# 2. メイン処理のパイプライン化
process_plugins() {
    # 外部コマンド(xargs)先の別シェルでも共通関数が動くようにexportする
    export -f lib_log_info sync_plugin_setting
    export DOT_PLUGINS_DIR

    # 手続き的なループの代わりに、findの結果をxargsで処理(イテレート)
    find "$REAL_PLUGINS_DIR" -maxdepth 1 -mindepth 1 -type d -print0 | \
        xargs -0 -I {} bash -c 'sync_plugin_setting "$@"' _ {}
}

relink_stow() {
    lib_log_info "Restructuring symbolic links with GNU Stow..."
    cd "$DOTFILES_DIR" && {
        stow -D "$OBSIDIAN_PKG"
        stow -v -R --no-folding "$OBSIDIAN_PKG"
    }
}

# Execute -------------------------------------------------------------

process_plugins
relink_stow

lib_log_success "All processes completed elegantly."
exit 0
