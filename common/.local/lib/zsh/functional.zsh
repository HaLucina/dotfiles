# ==============================================================================
# Zsh Functional Programming Extensions (Modern Safe Edition 2026)
# ==============================================================================
# Refactored from Nicholas Sterling's blog post:
# https://nicholassterling.wordpress.com/2012/03/30/a-zsh-map-function/
#
# Credits to Nicholas Sterling for the core concept and shorthand design.
# Custom-tailored with 'lib_' prefix and optimized for halucina's dotfiles.
# Completely removed 'eval' and string substitution for maximum security.
# Optimized with 'whence -w' for fast shell startup and safe execution.
#
# 【大原則】
# 安全性を最大化するため、高階関数に渡すのは「定義済みの関数名」のみです。
# 
# 【基本の使い方 2ステップ】
#   1. 1つの要素（$1）に対してやりたい処理を小さな関数（部品）として作る。
#   2. その関数名と、処理したいリストを lib_each や lib_map に渡す。
#
# 【ターミナルでのヘルプ確認】
#   $ lib_functional_help
# ==============================================================================

# ------------------------------------------------------------------------------
# internal: function/callable existence check (Ultra-fast memory hash lookup)
# ------------------------------------------------------------------------------
function lib__is_callable() {
    # whence -w は zsh 内部のコマンド情報を利用して callable を最速判定します。
    whence -w "$1" >/dev/null 2>&1
}

# ------------------------------------------------------------------------------
# 1. lib_map (Transform elements and yield standard output)
# ------------------------------------------------------------------------------
# 概要: リスト（または標準入力）の各要素に関数を適用し、結果を標準出力に流す。
# 例: 
#   to_upper() { print -r -- "${1:u}" }
#   lib_map to_upper apple banana     # 出力: APPLE / BANANA
# ------------------------------------------------------------------------------
function lib_map() {
    emulate -L zsh
    setopt localoptions

    local fn="$1"
    shift

    lib__is_callable "$fn" || return 1

    local x res

    if (( $# > 0 )); then
        for x in "$@"; do
            # コマンド置換で受けることで、部品関数が単に値を返す（あるいはprintする）
            # どちらのパターンでも、1要素1ストリームとして安全にマッピングします。
            res="$("$fn" "$x")"
            print -r -- "$res"
        done
    else
        while IFS= read -r x || [[ -n $x ]]; do
            res="$("$fn" "$x")"
            print -r -- "$res"
        done
    fi
}

# ------------------------------------------------------------------------------
# 2. lib_each (Execute commands for side effects)
# ------------------------------------------------------------------------------
# 概要: 各要素に対して関数を実行する（ファイル操作など、副作用を目的とする処理）。
# 例:
#   make_dir() { mkdir -p "$1" }
#   lib_each make_dir bin src tests
# ------------------------------------------------------------------------------
function lib_each() {
    emulate -L zsh
    setopt localoptions

    local fn="$1"
    shift

    lib__is_callable "$fn" || return 1

    local x

    if (( $# > 0 )); then
        for x in "$@"; do
            "$fn" "$x"
        done
    else
        while IFS= read -r x || [[ -n $x ]]; do
            "$fn" "$x"
        done
    fi
}

# ------------------------------------------------------------------------------
# 3. lib_filter (Conditional Filtering)
# ------------------------------------------------------------------------------
# 概要: 各要素に関数を適用し、成功（戻り値0）した要素だけを抽出して出力する。
# 例:
#   is_dir() { [ -d "$1" ] }
#   lib_filter is_dir *
# ------------------------------------------------------------------------------
function lib_filter() {
    emulate -L zsh
    setopt localoptions

    local fn="$1"
    shift

    lib__is_callable "$fn" || return 1

    local x

    if (( $# > 0 )); then
        for x in "$@"; do
            if "$fn" "$x"; then
                print -r -- "$x"
            fi
        done
    else
        while IFS= read -r x || [[ -n $x ]]; do
            if "$fn" "$x"; then
                print -r -- "$x"
            fi
        done
    fi
    return 0
}

# ------------------------------------------------------------------------------
# 4. lib_fold (Accumulator / Reduce)
# ------------------------------------------------------------------------------
# 概要: 複数の要素を1つの値にまとめあげる。関数は第一引数に「acc」、第二に「要素」を取る。
# 例:
#   sum() { print -r -- $(($1 + $2)) }
#   lib_fold sum 0 10 20 30          # 出力: 60
# ------------------------------------------------------------------------------
function lib_fold() {
    emulate -L zsh
    setopt localoptions

    local fn="$1"
    local acc="$2"
    shift 2

    lib__is_callable "$fn" || return 1

    local x

    if (( $# > 0 )); then
        for x in "$@"; do
            acc="$("$fn" "$acc" "$x")"
        done
    else
        while IFS= read -r x || [[ -n $x ]]; do
            acc="$("$fn" "$acc" "$x")"
        done
    fi

    print -r -- "$acc"
}

# ------------------------------------------------------------------------------
# 5. lib_test (Functional Debugger / Quoting Verifier)
# ------------------------------------------------------------------------------
function lib_test() {
    emulate -L zsh
    print -u2 -r -- "TEST: ${(qqq)@}"
    "$@"
}

# ------------------------------------------------------------------------------
# Help System: ターミナル用チートシート表示コマンド
# ------------------------------------------------------------------------------
function lib_functional_help() {
    cat << 'EOF'
======================================================================
 Zsh Functional Programming Cheat Sheet (Modern Safe Edition)
======================================================================
【ルール】渡すのは「文字列の処理」ではなく「定義済みの関数名」のみ！

💡 1. lib_each (各要素に命令を実行する)
----------------------------------------------------------------------
  # 例: 複数のディレクトリを一括作成
  make_dir() { mkdir -p "$1" }
  lib_each make_dir bin src tests docs

💡 2. lib_filter (条件に合うものだけを絞り込む)
----------------------------------------------------------------------
  # 例: 読み込める shrc ファイルだけを抽出
  is_shrc() { [ -r "$1" ] && [[ "$1" == */*.shrc ]] }
  lib_filter is_shrc ~/dotfiles/zsh/.shrc/*

💡 3. lib_map (要素を加工して次へ流す)
----------------------------------------------------------------------
  # 例: パスから絶対パスへと変換
  get_abs() { cd "$1" && pwd }
  lib_map get_abs ./src ./tests

💡 4. lib_fold (リストを1つの値に集約する)
----------------------------------------------------------------------
  # 例: 数値の合計値を計算する
  add() { print -r -- $(($1 + $2)) }
  lib_fold add 0 10 20 30   # 結果: 60

🚀 5. パイプライン連携 (これぞ関数型！)
----------------------------------------------------------------------
  is_target()  { [ -r "$1" ] && [[ "$1" != */completion.shrc ]] }
  source_file() { source "$1" }

  lib_filter is_target ~/dotfiles/zsh/.shrc/*.shrc | lib_each source_file
======================================================================
EOF
}
