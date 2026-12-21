# =====================================================================
# 1. 補完システム（zstyle）と検索パス（fpath）の事前準備
# =====================================================================

# Remove duplicate entries from fpath
typeset -U fpath
#
# 【公式ルール①】自作コマンドの補完ディレクトリを最優先で fpath に登録
if [ -d "$HOME/.local/share/zsh/site-functions" ]; then
    fpath=("$HOME/.local/share/zsh/site-functions" $fpath)
fi

# 【公式ルール②】zstyle の設定ファイルを一括ループより前に単体で先行読み込み
# (これにより、compinit が走る前にすべての補完スタイルが確定します)
if [ -r "${HOME}/dotfiles/zsh/.shrc/completion.zsh" ]; then
    source "${HOME}/dotfiles/zsh/.shrc/completion.zsh"
fi

# =====================================================================
# 2. 環境変数と基本設定
# =====================================================================
if (( $+commands[dircolors] )) && [ -f ~/.dircolors ]; then
    eval "$(dircolors -b ~/.dircolors)"
fi

setopt histignorealldups sharehistory
bindkey -e
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history
setopt IGNOREEOF
export IGNOREEOF=0

# =====================================================================
# 3. 補完システムの初期化（compinit）
# =====================================================================
# 上記で登録した fpath 内の _obmng や、zstyle の設定がここで一気に紐付けられます
autoload -Uz compinit
compinit

# =====================================================================
# 4. 残りの分割ファイル一括読み込み（completion.sh 以外）
# =====================================================================
shrc_dir="${HOME}/dotfiles/zsh/.shrc"

for shrc_file in "$shrc_dir"/*.zsh; do
    # completion.shrc は上で個別に読み込み済みなのでスキップする
    [[ "$shrc_file" == */completion.zsh ]] && continue
    
    [ -r "$shrc_file" ] && source "$shrc_file"
done

# =====================================================================
# 5. 外部ツールの初期化・対話環境の設定
# =====================================================================
if [[ "$TERM_PROGRAM" == "WezTerm" && -z "$WEZ_STARTUP_LOGO_SHOWN" ]]; then
    export WEZ_STARTUP_LOGO_SHOWN=1

    WEZ_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/wezterm"
    LOGO_FILE="$WEZ_DIR/statuplogo.txt"

    if [[ -f "$LOGO_FILE" ]]; then
        echo
        bat --paging=never --style=plain "$LOGO_FILE"
        echo
    fi
fi

eval "$(starship init zsh)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
