# Zsh

## 1. Overview

zshの起動設定、シェル関数、コマンド、補助ライブラリを管理する。共通シェルライブラリの説明も含む。

## 2. Version / Environment

| 項目     | 情報     |
| -------- | -------- |
| Shell    | zsh      |
| Platform | Fedora等 |
| Version  | 要確認   |

## 3. Directory Structure

```text
 zsh
├──  cmd.shrc
├──  completion.shrc
├──  func.shrc
├──  helpers.shrc
├──  prompt.shrc
├──  rprompt.shrc
├──  zprofile
├──  zshenv
└──  zshrc
```

## 4. Implementation

### Existing notes

### Zsh用ライブラリ

`$HOME/dotdiles/common/.local/shell`にzshで用いる為の共通ライブラリを格納している。これらは`bash`を考慮していないので注意。
格納されているライブラリは以下の通り。

```
 common/.local/shell
├──  functional.sh
├──  init.sh
└──  log.sh
```

## init.sh

`$HOME/dotdiles/.zshrc`で`$HOME/dotdiles/common/.local/shell`に格納されているライブラリを読み込むイニシャライズ。

## log.sh

コンソール上で表示するlogのカラーリングを定義したファイル。定義したlogとカラーは以下の通り。

|    環境変数    | ANSI escape code |               実際の効果と用途                |
| :------------: | :--------------: | :-------------------------------------------: |
| LIB_LOG_GREEN  |    \033[0;32m    |      緑色にする（実行に成功した時など）       |
|  LIB_LOG_RED   |    \033[0;31m    |           赤色にする（エラーなど）            |
| LIB_LOG_YELLOW |    \033[1;33m    | 太字（または明るい）黄色 にする（警告用など） |
| LIB_LOG_RESET  |     \033[0m      |            色の指定をリセットする             |

> [!TIP]
> ANSI escape code とは
> ターミナル（画面）に出力する文字の色や装飾（太字など）を変更するための特殊な命令です。
> Linuxのシェルスクリプト（Bashなど）やプログラミング言語でこれを出力すると、文字そのものは表示されず、ターミナルの表示色が切り替わります。

## functional.sh

zshで関数型を使うためのライブラリ。作成した関数は`map` `each` `filter` `fold`の4種。備忘録の為、これらの使い方と、もしライブラリを使わない場合の書き方を記しておく。

### 1. `lib_each`（各要素に命令を実行する）

日常のシェルスクリプトで最も頻出する「リストを回して何かする」処理です。

#### ① ライブラリなし（普段の書き方）

普段は `for` ループを毎回律儀に書きます。

```zsh
# ディレクトリを一括作成する
for x in bin src tests docs; do
    mkdir -p "$x"
done

```

#### ② ライブラリあり

「1つの要素に対する関数」を定義して、1行で流します。

```zsh
make_dir() { mkdir -p "$1" }
lib_each make_dir bin src tests docs

```

#### ③ コマンドライン（ターミナル）上での実戦例

ターミナル上で、「手元にある複数の `.bak` ファイルを一括で削除したい」という時、`for` ループを 3 行に分けて叩くのは面倒ですし、タイポしがちです。

`lib_each` を使えば、使い捨ての匿名関数 `()` を使ってコマンドライン上で一撃で安全に処理できます。

```zsh
# ターミナルで直接叩く：
$ () { del() { rm -f "$1" }; lib_each del *.bak }

```

---

### 2. `lib_filter`（条件に合うものだけを絞り込む）

大量のデータから、特定の条件の行やファイルだけを間引く処理です。

#### ① ライブラリなし（普段の書き方）

標準機能だけでやる場合、ループの中で毎回 `if` 判定を行うか、Zsh 特有の「グロブ予言（Glob Qualifiers）」という非常に特殊な記号（例: `*(/)` でディレクトリのみ）を覚える必要があります。

```zsh
# 普通に書く場合：
for x in *; do
    if [ -d "$x" ]; then
        print -r -- "$x"
    fi
done

# Zshの特殊構文を使う場合（暗号のようになります）：
print -l *(/)

```

#### ② ライブラリあり

```zsh
is_dir() { [ -d "$1" ] }
lib_filter is_dir *

```

#### ③ コマンドライン（ターミナル）上での実戦例

ターミナル上で、「現在のディレクトリにあるファイルの中から、容量が 1MB 以上のファイルだけをリストアップしたい」というケースです。

```zsh
# ターミナルで直接叩く：
$ () { big() { [ -f "$1" ] && (( $(stat -c %s "$1") > 1048576 )) }; lib_filter big * }

```

通常の `find` コマンドだと構文が難解になりがちですが、これなら「1つのファイルを判定するロジック（`big`）」さえ書けば、あとは勝手にフィルターしてくれます。

---

### 3. `lib_map`（データを加工・変換する）

リストの中身を、特定のルールで一斉に書き換える処理です。

#### ① ライブラリなし（普段の書き方）

標準では、空の配列を事前に用意して、ループの中で `+=` で追加していくという泥臭いコードになります。

```zsh
local results=()
for x in apple banana cherry; do
    results+=("${x:u}") # 大文字に変換して配列に追加
done
print -l $results

```

#### ② ライブラリあり

```zsh
to_upper() { print -r -- "${1:u}" }
lib_map to_upper apple banana cherry

```

#### ③ コマンドライン（ターミナル）上での実戦例

ターミナル上で、「入力した複数の単語を、すべて MD5 ハッシュ値に変換して並べたい」というケースです。

```zsh
# ターミナルで直接叩く：
$ () { get_md5() { print -n "$1" | md5sum | cut -d' ' -f1 }; lib_map get_md5 zsh linux fedora }

# 出力結果：
# 711a7a...（zshのハッシュ）
# 93ec52...（linuxのハッシュ）
# f6ea8a...（fedoraのハッシュ）

```

通常なら、パイプや `xargs` の複雑なオプション（`-I {}` など）を駆使しなければなりませんが、`lib_map` なら非常に素直にデータを変換できます。

---

### 4. `lib_fold`（データを1つの値に集約する）

複数の要素を、足し算や文字列結合で「1つの塊」に丸める処理です。

#### ① ライブラリなし（普段の書き方）

「状態を保持する変数」をループの外側に用意し、それをループ内で毎回書き換えます。

```zsh
local total=0
for x in 10 20 30; do
    total=$((total + x))
done
print -r -- "$total"

```

#### ② ライブラリあり

```zsh
add() { print -r -- $(($1 + $2)) }
lib_fold add 0 10 20 30

```

#### ③ コマンドライン（ターミナル）上での実戦例

ターミナル上で、「引数に渡した複数の単語を、すべてスラッシュ（`/`）で繋いだ1本のパス文字列にまとめたい」というケースです。

```zsh
# ターミナルで直接叩く：
$ () { join_path() { print -r -- "${1:+$1/}$2" }; lib_fold join_path "" home halucina dotfiles }

# 出力結果：
home/halucina/dotfiles

```

---

### 🧑‍💻 まとめ：なぜこの自作ライブラリが「最強」なのか

## 5. Usage

既存文書に記載された操作方法・使用例を参照。

## 6. References

必要に応じて公式ドキュメントを追加する。

## 7. Change Log

_既存の説明を新しい構成に移行。_

## 要確認事項

- 既存の説明・ファイルパス・コマンドが現行環境と一致するか確認する。
