# Scripts

## 1. Overview

共通コマンドや補助スクリプトを管理するディレクトリ。個々のスクリプトの用途・実行条件を記録する。

## 2. Version / Environment

| 項目            | 情報                                   |
| --------------- | -------------------------------------- |
| Shell / Runtime | 要確認                                 |
| Platform        | Fedora / WSL等（スクリプトごとに確認） |

## 3. Directory Structure

_元のTOCにはツリー情報がありません。必要に応じて追記する。_

## 4. Implementation

### Existing documentation / implementation notes

## 目的

ユーザー共通の実行コマンド、クロスディストリビューション導入スクリプト、READMEツリー同期などを配置する。

## ディレクトリツリー

```text
scripts/
└── .local/
    └── bin/
        ├── hello.rs
        ├── install.sh
        ├── sonic
        ├── sync-readme-tree.sh
        └── test.rs
```

## ファイル一覧

| ファイル                                                         | 役割                                                                                                                 |
| ---------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| [hello.rs](../scripts/.local/bin/hello.rs)                       | Rustで書かれた単体実行用サンプル／コマンド。                                                                         |
| [install.sh](../scripts/.local/bin/install.sh)                   | OS／パッケージマネージャーを判定し、引数または既定値のパッケージを導入するクロスディストリビューション用スクリプト。 |
| [sonic](../scripts/.local/bin/sonic)                             | シェル上で利用する独自コマンド。実装内容はファイル本体を参照。                                                       |
| [sync-readme-tree.sh](../scripts/.local/bin/sync-readme-tree.sh) | README内のディレクトリツリーを更新するための補助スクリプト。                                                         |
| [test.rs](../scripts/.local/bin/test.rs)                         | Rustで書かれた実験用スクリプト。                                                                                     |

## 構成・処理の読み方

- `.local/bin/` 以下はユーザーのPATHに配置する実行コマンド群。
- `install.sh` はパッケージ導入、`sync-readme-tree.sh` はドキュメントのツリー同期を担う。
- RustファイルはRustスクリプト移行・実験用。シェルから実行する場合のビルド方法・実行権限は別途整備する。

## ソースコメントから移管した説明

ソースコード内の説明コメントは、コードを実行するために必要なシバン・属性・ツール指示を除き、このREADMEへ移管した。以下はコメントが付いていたファイルと説明内容。

### [install.sh](../scripts/.local/bin/install.sh)

- **元コメント:** `# Cross-distro installer for dotfiles`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Cross-distro installer for dotfiles」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - Detects common Linux/BSD/macOS package managers`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# - Installs packages passed as arguments (or a sensible default)`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- Installs packages passed as arguments (or a sensible default)」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# - Designed to be idempotent and interactive-safe`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「- Designed to be idempotent and interactive-safe」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# install defaults`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「install defaults」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# install specific packages`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「install specific packages」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Detect distro / package manager`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# Update`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Update」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Install packages function`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Install packages function」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# pacman can fail if some packages are already installed; --needed is a wrapper in some distros`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「pacman can fail if some packages are already installed; --needed is a wrapper in some distros」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。
- **元コメント:** `# Post-install hints`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「Post-install hints」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

### [sonic](../scripts/.local/bin/sonic)

- **元コメント:** `# Constants -----------------------------------------------------------`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# Helpers -------------------------------------------------------------`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# Initialize ----------------------------------------------------------`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。
- **元コメント:** `# Events --------------------------------------------------------------`
  - **意味・Why:** 関数・定数・イベント等のまとまりを示す見出し。関連する処理を探しやすくするための構造化であり、実行時の動作は変えない。

### [sync-readme-tree.sh](../scripts/.local/bin/sync-readme-tree.sh)

- **元コメント:** `# このスクリプトが実行されたことを示すテストメッセージ`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「このスクリプトが実行されたことを示すテストメッセージ」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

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
