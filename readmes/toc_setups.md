# Setups

## 1. Overview

dotfilesを利用した環境構築・初期セットアップを行うスクリプト群を管理する。

## 2. Version / Environment

| 項目     | 情報                                  |
| -------- | ------------------------------------- |
| Shell    | POSIX sh / Bash等（各ファイルで確認） |
| Platform | Fedora / WSL等                        |

## 3. Directory Structure

_元のTOCにはツリー情報がありません。必要に応じて追記する。_

## 4. Implementation

### Existing documentation / implementation notes

## 目的

dotfilesの初期導入をOS判定、パッケージ導入、Git設定、keyd、フォント、Stow、ユーザーディレクトリ正規化に分割して実行する。

## ディレクトリツリー

```text
setups/
├── lib/
│   ├── common.sh
│   ├── detect-os.sh
│   ├── font-setup.sh
│   ├── github.sh
│   ├── keyd.sh
│   ├── packages.sh
│   ├── stow.sh
│   ├── user-dirs.sh
│   └── windows.sh
├── design_document.md
├── install.sh
├── runner.sh
└── usage.txt
```

## ファイル一覧

| ファイル                                           | 役割                                                                                                                                                   |
| -------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [design_document.md](../setups/design_document.md) | 設定・データファイル。具体的な値と利用側の設定を確認する。                                                                                             |
| [install.sh](../setups/install.sh)                 | CLIオプションを解析し、環境変数を設定してrunner.shへ処理を委譲する入口。                                                                               |
| [common.sh](../setups/lib/common.sh)               | 色付きログ、DRY_RUN対応のコマンド実行、既存ファイルを退避してシンボリックリンクを作る共通関数。                                                        |
| [detect-os.sh](../setups/lib/detect-os.sh)         | WSLかどうかと/etc/os-releaseを使ってOS_TYPE等を設定する。                                                                                              |
| [font-setup.sh](../setups/lib/font-setup.sh)       | JetBrainsMono Nerd Fontの有無を確認して導入し、Ptyxisのフォント設定を調整する。                                                                        |
| [github.sh](../setups/lib/github.sh)               | GitHub CLIの導入と、環境変数または対話入力によるGit global user.name/email設定。                                                                       |
| [keyd.sh](../setups/lib/keyd.sh)                   | WSLではkeyd処理をスキップし、必要ならFedoraでビルドを試み、設定を/etc/keydへ配置する。                                                                 |
| [packages.sh](../setups/lib/packages.sh)           | apt/dnfを検出し、未導入パッケージだけをインストールする。                                                                                              |
| [stow.sh](../setups/lib/stow.sh)                   | Stow対象ディレクトリを検出して再適用し、bashrc/bash_profileのリンクも補完する。                                                                        |
| [user-dirs.sh](../setups/lib/user-dirs.sh)         | GUIセッションでXDGユーザーディレクトリを英語名へ正規化し、日本語名フォルダの内容を移動する。                                                           |
| [windows.sh](../setups/lib/windows.sh)             | WSLからWindowsユーザー名を取得し、Windows側StartupへAHKファイルをコピーする。                                                                          |
| [runner.sh](../setups/runner.sh)                   | セットアップ処理のオーケストレーター。各libを読み込み、パッケージ・Git・keyd・Windows資産・フォント・Stow・XDGユーザーディレクトリ処理を順に呼び出す。 |
| [usage.txt](../setups/usage.txt)                   | 設定・データファイル。具体的な値と利用側の設定を確認する。                                                                                             |

## 構成・処理の読み方

- `install.sh` が引数を読み取り、`runner.sh` へ引き渡す。
- `runner.sh` が `lib/*.sh` を読み込み、検出・導入・設定適用を順番に実行する。
- `--dry-run` は `run` 経由のコマンドを実行せず表示する。ただし、スクリプト内の `run` を通らない処理は別途確認が必要。
- `--no-pkg` / `--no-stow` / `--no-keyd` で主要工程を個別にスキップできる。詳細は [usage.txt](../setups/usage.txt)。
- `DOTFILES` は既定で `$HOME/dotfiles`。異なるclone先では環境変数で指定する。

## ソースコメントから移管した説明

ソースコード内の説明コメントは、コードを実行するために必要なシバン・属性・ツール指示を除き、このREADMEへ移管した。以下はコメントが付いていたファイルと説明内容。

### [install.sh](../setups/install.sh)

- **元コメント:** `# setup/install.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setup/install.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Entrypoint: parse CLI args and delegate to runner.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Entrypoint: parse CLI args and delegate to runner.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# エントリポイント：CLI引数を解析して runner.sh に委譲します`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「エントリポイント：CLI引数を解析して runner.sh に委譲します」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Default flags (exported for runner/lib to use)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Default flags (exported for runner/lib to use)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# parse args`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「parse args」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Environment defaults`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Environment defaults」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# path to dotfiles (default $HOME/dotfiles)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「path to dotfiles (default $HOME/dotfiles)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Delegate to runner`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Delegate to runner」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [common.sh](../setups/lib/common.sh)

- **元コメント:** `# setup/lib/common.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setup/lib/common.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Shared helpers: logging, run-with-dry-run, backup_and_link、等`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# 共有ユーティリティ：ログ、DRY RUN 実行、バックアップ+リンク等`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「共有ユーティリティ：ログ、DRY RUN 実行、バックアップ+リンク等」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# ----- colors (only if stdout is a terminal) -----`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「----- colors (only if stdout is a terminal) -----」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# log: simple prefix logger`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# 英語ログ`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「英語ログ」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 日本語ログの例も入れておく`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「日本語ログの例も入れておく」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# （日本語も同じ関数で出力可）`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「（日本語も同じ関数で出力可）」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# err: error logger`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「err: error logger」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# run: execute command or print if DRY_RUN`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# backup_and_link: backup existing target (if not symlink) and create symlink`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「backup_and_link: backup existing target (if not symlink) and create symlink」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# $1 = source (file in dotfiles), $2 = dest (absolute target path)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「$1 = source (file in dotfiles), $2 = dest (absolute target path)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 既存ファイルがあれば .bak にリネームしてからシンボリックを貼る`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「既存ファイルがあれば .bak にリネームしてからシンボリックを貼る」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# If source does not exist, no-op`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If source does not exist, no-op」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# destination is a symlink; replace it`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「destination is a symlink; replace it」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# backup original`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「backup original」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [detect-os.sh](../setups/lib/detect-os.sh)

- **元コメント:** `# setup/lib/detect-os.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setup/lib/detect-os.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Detect OS and WSL; set variables: OS_TYPE, IS_WSL, OS_ID, OS_PRETTY`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Detect OS and WSL; set variables: OS_TYPE, IS_WSL, OS_ID, OS_PRETTY」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# OS と WSL の判定を行い、変数を設定します`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「OS と WSL の判定を行い、変数を設定します」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# WSL detection (modern env vars + /proc/version)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「WSL detection (modern env vars + /proc/version)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [font-setup.sh](../setups/lib/font-setup.sh)

- **元コメント:** `# setups/lib/font-setup.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/font-setup.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Nerd Font installation and Ptyxis terminal configuration`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Nerd Font installation and Ptyxis terminal configuration」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 1. フォントがシステムに認識されているか確認`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「1. フォントがシステムに認識されているか確認」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# GitHubから最新のJetBrainsMonoをダウンロード`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「GitHubから最新のJetBrainsMonoをダウンロード」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 2. Ptyxisの設定適用 (Fedora / GNOME)`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「2. Ptyxisの設定適用 (Fedora / GNOME)」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# Ptyxisがインストールされている場合のみ実行`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「Ptyxisがインストールされている場合のみ実行」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# アプリ全体の設定をオフにする`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「アプリ全体の設定をオフにする」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# 全プロファイルUUIDに対してループ処理`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「全プロファイルUUIDに対してループ処理」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [github.sh](../setups/lib/github.sh)

- **元コメント:** `# setups/lib/github.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/github.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Install GitHub CLI (gh) and configure global git user name/email`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Install GitHub CLI (gh) and configure global git user name/email」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# GitHub CLI (gh) をインストールし、git の user.name / user.email を設定します`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「GitHub CLI (gh) をインストールし、git の user.name / user.email を設定します」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# install_github_cli: try package manager first, then fallback to official install script`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「install_github_cli: try package manager first, then fallback to official install script」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# On Ubuntu, recommend official apt repo; fallback to apt if available (may not be latest)`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「On Ubuntu, recommend official apt repo; fallback to apt if available (may not be latest)」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# If still not installed, fallback to official installer script`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If still not installed, fallback to official installer script」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# configure_git_user: set git global user.name and user.email`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「configure_git_user: set git global user.name and user.email」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Use env vars GIT_NAME and GIT_EMAIL if provided; otherwise prompt interactively`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「Use env vars GIT_NAME and GIT_EMAIL if provided; otherwise prompt interactively」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# If git isn't installed, skip (packages module should have installed git)`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If git isn't installed, skip (packages module should have installed git)」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# If env vars present, use them`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If env vars present, use them」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# Otherwise prompt the user (interactive)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Otherwise prompt the user (interactive)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [keyd.sh](../setups/lib/keyd.sh)

- **元コメント:** `# setups/lib/keyd.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/keyd.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Deploy keyd configuration and build on Fedora if necessary.`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Deploy keyd configuration and build on Fedora if necessary.」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# keyd の配置、および Fedora でのビルドをサポートします`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「keyd の配置、および Fedora でのビルドをサポートします」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Skip on WSL`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Skip on WSL」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# If keyd binary exists, prefer it; otherwise handle Fedora build fallback`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If keyd binary exists, prefer it; otherwise handle Fedora build fallback」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# Deploy configuration from DOTFILES/keyd/default.conf -> /etc/keyd/default.conf`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Deploy configuration from DOTFILES/keyd/default.conf -> /etc/keyd/default.conf」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [packages.sh](../setups/lib/packages.sh)

- **元コメント:** `# setups/lib/packages.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/packages.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Package installation helper for apt and dnf (with idempotency checks)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Package installation helper for apt and dnf (with idempotency checks)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# apt/dnf 対応のパッケージインストーラ（既にインストール済みはスキップ）`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「apt/dnf 対応のパッケージインストーラ（既にインストール済みはスキップ）」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# Default packages (modify as needed)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Default packages (modify as needed)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# ここでデフォルトのパッケージを定義します（既にインストールされているものはスキップされる）`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「ここでデフォルトのパッケージを定義します（既にインストールされているものはスキップされる）」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# Detect package manager`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# install_packages: main entry`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「install_packages: main entry」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 引数があればそれをインストール対象に、無ければ DEFAULT_PKGS を使います`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「引数があればそれをインストール対象に、無ければ DEFAULT_PKGS を使います」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [stow.sh](../setups/lib/stow.sh)

- **元コメント:** `# setups/lib/stow.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/stow.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Run GNU stow for top-level targets and ensure bash links (.bashrc/.bash_profile)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Run GNU stow for top-level targets and ensure bash links (.bashrc/.bash_profile)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Top-level の stow ターゲットを自動検出して stow を実行し、bash のシンボリック作成も行います`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Top-level の stow ターゲットを自動検出して stow を実行し、bash のシンボリック作成も行います」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# ensure_bash_links:`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「ensure_bash_links:」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Ensure bash/bashrc and bash/bash_profile in the repository are linked to ~/.bashrc and ~/.bash_profile`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「Ensure bash/bashrc and bash/bash_profile in the repository are linked to ~/.bashrc and ~/.bash_profile」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# リポジトリ内の bash/bashrc および bash/bash_profile をホームへシンボリックします`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「リポジトリ内の bash/bashrc および bash/bash_profile をホームへシンボリックします」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Prefer non-dot filenames (bash/bashrc) then fallback to dot variant (bash/.bashrc)`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「Prefer non-dot filenames (bash/bashrc) then fallback to dot variant (bash/.bashrc)」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# Explanation: how to make stow create ~/.bashrc automatically`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Explanation: how to make stow create ~/.bashrc automatically」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 説明: stow によって ~/.bashrc を自動生成したい場合の方法`
  - **意味・Why:** 設定または処理の狙いを示す注記。本文の意図は「説明: stow によって ~/.bashrc を自動生成したい場合の方法」。この挙動を変更する場合は、コメントが示していた利用条件・回避したい問題を先に再確認する。
- **元コメント:** `# 1) Repo に dot-file を置く方法：`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「1) Repo に dot-file を置く方法：」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - Put a file named ".bashrc" inside the "bash" folder in the repo (bash/.bashrc).`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- Put a file named ".bashrc" inside the "bash" folder in the repo (bash/.bashrc).」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - Then run: (cd $DOTFILES && stow -t $HOME bash)`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# - This will create $HOME/.bashrc as a symlink to $DOTFILES/bash/.bashrc.`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- This will create $HOME/.bashrc as a symlink to $DOTFILES/bash/.bashrc.」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# 2) Repo without dot (your preference):`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「2) Repo without dot (your preference):」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - Keep file as bash/bashrc (no leading dot) and let this script create the link to ~/.bashrc`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- Keep file as bash/bashrc (no leading dot) and let this script create the link to ~/.bashrc」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - This repo uses option 2 by default (we look for bash/bashrc first and create symlink).`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- This repo uses option 2 by default (we look for bash/bashrc first and create symlink).」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `#`
  - **意味・Why:** 見出しの区切り・空コメント。コードの動作には影響せず、設定ブロックを視覚的に整理する目的。
- **元コメント:** `# Choose whichever fits your workflow. If you prefer stow-native dot-files, rename`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Choose whichever fits your workflow. If you prefer stow-native dot-files, rename」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# bash/bashrc -> bash/.bashrc in the repo (git mv) so stow handles it directly.`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「bash/bashrc -> bash/.bashrc in the repo (git mv) so stow handles it directly.」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [user-dirs.sh](../setups/lib/user-dirs.sh)

- **元コメント:** `# setups/lib/user-dirs.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/lib/user-dirs.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Normalize XDG user dirs: rename Japanese folder names to English equivalents`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Normalize XDG user dirs: rename Japanese folder names to English equivalents」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# xdg-user-dirs を用いて日本語ディレクトリ名を英語へ変換する (あなたのスクリプトを組み込み)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「xdg-user-dirs を用いて日本語ディレクトリ名を英語へ変換する (あなたのスクリプトを組み込み)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# If running in WSL headless / server, skip`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「If running in WSL headless / server, skip」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# run as a dry run if DRY_RUN`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「run as a dry run if DRY_RUN」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [windows.sh](../setups/lib/windows.sh)

- **元コメント:** `# setup/lib/windows.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setup/lib/windows.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# On WSL, copy Windows-side assets (e.g. AHK files) into Windows user's Startup folder.`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「On WSL, copy Windows-side assets (e.g. AHK files) into Windows user's Startup folder.」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# WSL上で Windows の AHK 等を Windows 側に配置するヘルパー`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「WSL上で Windows の AHK 等を Windows 側に配置するヘルパー」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Attempt to detect Windows username`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Attempt to detect Windows username」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Also consider chgkey or other windows assets`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Also consider chgkey or other windows assets」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# No automatic destination assumed; user may want different location.`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「No automatic destination assumed; user may want different location.」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [runner.sh](../setups/runner.sh)

- **元コメント:** `# setups/runner.sh`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/runner.sh」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Orchestrator: load libs and perform installation steps`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Orchestrator: load libs and perform installation steps」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# オーケストレータ：ライブラリを読み込んでインストール手順を実行します`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「オーケストレータ：ライブラリを読み込んでインストール手順を実行します」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Ensure scripts are executable (apply chmod +x to setups/*.sh and setups/lib/*.sh)`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「Ensure scripts are executable (apply chmod +x to setups/_.sh and setups/lib/_.sh)」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# setups/*.sh と setups/lib/*.sh に実行権を付与します（setup 時に一度実行）`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「setups/_.sh と setups/lib/_.sh に実行権を付与します（setup 時に一度実行）」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# sets OS_TYPE, IS_WSL, OS_ID, OS_PRETTY`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「sets OS_TYPE, IS_WSL, OS_ID, OS_PRETTY」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Install packages unless NO_PKG specified`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Install packages unless NO_PKG specified」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Ensure GitHub CLI installed, then configure git user`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「Ensure GitHub CLI installed, then configure git user」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# Keyd setup (unless disabled)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Keyd setup (unless disabled)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Windows assets (WSL -> Windows copy)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Windows assets (WSL -> Windows copy)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `#`
  - **意味・Why:** 見出しの区切り・空コメント。コードの動作には影響せず、設定ブロックを視覚的に整理する目的。
- **元コメント:** `# Font and Terminal setup`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Font and Terminal setup」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# stow / linking`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「stow / linking」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# ensure bashrc & bash_profile are symlinked`
  - **意味・Why:** 設計上の条件・目的を説明する注記。本文から読み取れる意図は「ensure bashrc & bash_profile are symlinked」。実装変更時には、この条件が今も必要かを確認する。
- **元コメント:** `# Normalize user dirs (xdg-user-dirs) - run at end`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Normalize user dirs (xdg-user-dirs) - run at end」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

## 更新時の注意

- ソースコードの処理変更を行った場合は、ファイル一覧・処理説明・キーマップ／設定値の説明も同時に更新する。
- 相対リンクはこのREADMEが `readmes/` にあることを前提に `../<directory>/...` とする。
- 外部由来のコード、生成物、バックアップは、必要性を確認せずにコメント削除・整形・置換しない。

## 5. Usage

既存文書内の操作手順・実行例を参照。

## 6. References

必要に応じて各ソース・ツールの公式資料を追加する。

## 7. Change Log

_既存内容を新しい構成に移行。_

## 要確認事項

- 既存の説明・パス・キーマップ・コマンドが現在のソースと一致するか確認する。
