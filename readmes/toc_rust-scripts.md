# Rust Scripts

## 1. Overview

Rustを日常的なスクリプト・CLIツールの実装に利用するための開発環境。Cargoプロジェクトをdotfiles内で管理し、必要な実行バイナリをコマンドとして利用する。

## 2. Version / Environment

| 項目            | 情報                         |
| --------------- | ---------------------------- |
| OS              | Fedora Linux（主な開発環境） |
| Language        | Rust                         |
| Build / Package | Cargo                        |
| Shell           | zsh                          |
| Editor          | Neovim                       |

## 3. Directory Structure

_元のTOCにはツリー情報がありません。必要に応じて追記する。_

## 4. Implementation

### Existing documentation / implementation notes

## 1. 概要

Fedora Linux上で、Rustを日常的なスクリプト・CLIツールの開発に利用するための環境。

シェルスクリプト（sh / zsh）で行っていたファイル操作、データ処理、Git操作などを、必要に応じてRustで実装できるようにする。

Rustで作成したプログラムはCargoでビルドし、GNU Stowで管理している既存のコマンド配置先にインストールする。

これにより、Rust製のプログラムを通常のシェルコマンドと同じ感覚で実行できる。

### 参考資料

- [Rust Scripting Part 2 — axlefublr](https://axlefublr.github.io/rust-scripting-pt-2/)

ブログ作者がfishで実現しているRustスクリプト管理の仕組みを参考に、Fedora + zsh + Neovimの環境に合わせて構築している。

## 2. 基本方針

### 2-1. 使用する技術

| 技術         | 用途                                 |
| ------------ | ------------------------------------ |
| Fedora Linux | 開発環境                             |
| Rust         | スクリプト・CLIツールの実装          |
| Cargo        | プロジェクト管理・ビルド             |
| Neovim       | Rustソースコードの編集               |
| zsh          | 対話的なシェル環境・操作の自動化     |
| fzf          | スクリプトの一覧選択（今後実装予定） |
| GNU Stow     | dotfilesとコマンドの管理             |

### 2-2. 基本的な役割分担

すべてをRustに置き換えるのではなく、それぞれの得意分野を利用する。

| 作業                           | 使用するもの |
| ------------------------------ | ------------ |
| PATH・環境変数の設定           | zsh          |
| コマンドの別名・簡単なラッパー | zsh          |
| コマンドの連続実行             | sh / zsh     |
| 複雑なファイル操作             | Rust         |
| JSON・CSVの解析や加工          | Rust         |
| 複雑な条件分岐・データ処理     | Rust         |
| エラー処理が重要な自動化       | Rust         |
| 大きくなりそうなCLIツール      | Rust         |

zshは操作環境やコマンド同士をつなぐ役割として残し、処理の本体をRustに任せる。

## 3. ディレクトリ構成

Rustスクリプト専用のCargoプロジェクトをdotfiles内に作成する。

```text
~/dotfiles/
├── rust-scripts/
│   ├── Cargo.toml
│   ├── Cargo.lock
│   ├── template.rs
│   ├── src/
│   │   ├── lib.rs
│   │   ├── prelude.rs
│   │   └── bin/
│   │       ├── hello.rs
│   │       └── test.rs
│   └── target/
│       └── release/
│           ├── hello
│           └── test
│
└── scripts/
    └── .local/
        └── bin/
            ├── hello.rs
            └── test.rs
```

### ディレクトリ・ファイルの役割

| 場所                  | 役割                                  |
| --------------------- | ------------------------------------- |
| `rust-scripts/`       | Rustスクリプト専用のCargoプロジェクト |
| `Cargo.toml`          | プロジェクト設定・依存関係            |
| `Cargo.lock`          | 依存関係のバージョン固定              |
| `template.rs`         | 新規スクリプトの雛形                  |
| `src/lib.rs`          | 共通ライブラリの入口                  |
| `src/prelude.rs`      | よく使うimportの集約                  |
| `src/bin/`            | 個別の実行プログラムのソースコード    |
| `target/release/`     | Cargoが生成する実行バイナリ           |
| `scripts/.local/bin/` | Stowで管理する実行ファイルの配置先    |

### 重要な区別

`rust-scripts/src/bin/` にある `.rs` はRustのソースコード。

一方、`scripts/.local/bin/` に配置する `.rs` はコンパイル済みの実行バイナリ。

拡張子は同じだが、中身は異なる。

## 4. 環境構築

### 4-1. Cargoプロジェクトの作成

```bash
mkdir -p ~/dotfiles/rust-scripts
cd ~/dotfiles/rust-scripts

cargo init --lib --vcs none

mkdir -p src/bin
```

`--lib` を指定して、実行プログラムだけでなく共通ライブラリも持つ構成にする。

`--vcs none` は、親ディレクトリのdotfiles側でGit管理するため、Cargoによる別のGitリポジトリ作成を避ける目的。

### 4-2. Cargo.toml

```toml
[package]
name = "rust-scripts"
version = "0.1.0"
edition = "2024"

[dependencies]
```

依存ライブラリとして `anyhow` を追加する。

```bash
cargo add anyhow
```

`anyhow` はエラー処理を簡潔にするためのクレート。

### 4-3. 共通ライブラリ

`src/lib.rs`：

```rust
pub mod prelude;
```

`src/prelude.rs`：

```rust
#![allow(unused_imports)]

pub use anyhow::Context;
pub use anyhow::Result;
pub use anyhow::bail;
pub use anyhow::ensure;

pub use std::env;
pub use std::fs;
pub use std::fs::File;
pub use std::io;
pub use std::io::{BufRead, Read, Write};
pub use std::path::{Path, PathBuf};
```

頻繁に使う標準ライブラリやエラー処理関連の型・関数を集約する。

各スクリプトでは、

```rust
use rust_scripts::prelude::*;
```

と記述するだけで、まとめて利用できる。

実際に必要なものが増えたら、`prelude.rs` に追加していく。

### 4-4. テンプレート

プロジェクトのルートに `template.rs` を作成する。

```rust
#![allow(unused_imports)]
#![allow(unused_variables)]
#![allow(dead_code)]

use rust_scripts::prelude::*;

fn main() -> Result<()> {
    println!("Hello, world!");

    Ok(())
}
```

新しいスクリプトを作成するときに、このファイルをコピーして利用する。

## 5. サンプルスクリプト

### 5-1. hello.rs

`src/bin/hello.rs`：

```rust
use rust_scripts::prelude::*;

fn main() -> Result<()> {
    println!("Hello from Rust Scripts!");
    println!("This is hello.rs");

    Ok(())
}
```

### 5-2. test.rs

`src/bin/test.rs`：

```rust
use rust_scripts::prelude::*;

fn main() -> Result<()> {
    let message = "Rust scripting environment is working!";

    println!("{message}");

    let current_dir = env::current_dir()?;
    println!("Current directory: {}", current_dir.display());

    Ok(())
}
```

`test.rs` は動作確認や一時的な実験に利用する。

### 5-3. Cargoから実行

プロジェクトのルートで実行する。

```bash
cargo run --bin hello
cargo run --bin test
```

これで各プログラムをコンパイル・実行できる。

## 6. ビルドとコマンド配置

Cargoでreleaseビルドし、既存のdotfiles管理下に配置する。

### 6-1. hello.rs

```bash
cargo build --release --bin hello

install -Dm755 \
    target/release/hello \
    ~/dotfiles/scripts/.local/bin/hello.rs
```

### 6-2. test.rs

```bash
cargo build --release --bin test

install -Dm755 \
    target/release/test \
    ~/dotfiles/scripts/.local/bin/test.rs
```

`install -Dm755` は、実行ファイルを指定先に配置し、実行権限を設定する。

### 6-3. GNU Stow

dotfilesのルートから実行する。

```bash
cd ~/dotfiles
stow -R -t ~ scripts
```

または、作業ディレクトリに関係なく実行する場合：

```bash
stow -R -d ~/dotfiles -t ~ scripts
```

### 6-4. 直接実行

```bash
hello.rs
test.rs
```

Cargoを毎回呼び出す必要はない。

`~/.local/bin/` がPATHに含まれており、Stowによってコマンドが正しく配置されていれば、通常のシェルコマンドと同じように実行できる。

## 7. Rustスクリプトの活用例

Rustスクリプトは、シェルで行っていた作業のうち、処理が複雑になりやすいものや、データを安全に扱いたいものに利用できる。

### 7-1. ファイル整理

例えば、Downloads内のPDFや画像を種類ごとに分類する。

`src/bin/file-organizer.rs`：

```rust
use rust_scripts::prelude::*;

fn main() -> Result<()> {
    // 整理するフォルダ
    let download_dir = PathBuf::from(
        env::var("HOME")?
    ).join("Downloads");

    // 移動先
    let pdf_dir = PathBuf::from(
        env::var("HOME")?
    ).join("Documents/PDF");

    let image_dir = PathBuf::from(
        env::var("HOME")?
    ).join("Pictures");

    // 移動先のフォルダを作成
    fs::create_dir_all(&pdf_dir)?;
    fs::create_dir_all(&image_dir)?;

    // Downloads内のファイルを調べる
    for entry in fs::read_dir(&download_dir)? {
        let entry = entry?;
        let path = entry.path();

        // 拡張子を取得
        let Some(extension) = path.extension()
            .and_then(|ext| ext.to_str())
        else {
            continue;
        };

        // 拡張子によって移動先を決める
        let destination_dir = match extension.to_lowercase().as_str() {
            "pdf" => Some(&pdf_dir),
            "jpg" | "jpeg" | "png" | "webp" => Some(&image_dir),
            _ => None,
        };

        // 対象外なら何もしない
        let Some(destination_dir) = destination_dir else {
            continue;
        };

        // ファイル名を取得
        let Some(file_name) = path.file_name() else {
            continue;
        };

        let destination = destination_dir.join(file_name);

        // 同名ファイルがあれば上書きしない
        if destination.exists() {
            println!("SKIP: {}", path.display());
            continue;
        }

        // ファイルを移動
        fs::rename(&path, &destination)?;

        println!(
            "MOVE: {} -> {}",
            path.display(),
            destination.display()
        );
    }

    Ok(())
}
```

実行：

```bash
cargo run --bin file-organizer
```

この例では、標準ライブラリの `std::fs` や `std::path` を利用している。

主な処理：

| Rustの機能             | 用途                             |
| ---------------------- | -------------------------------- |
| `PathBuf`              | ファイルパスの構築               |
| `env::var()`           | 環境変数の取得                   |
| `fs::create_dir_all()` | ディレクトリ作成                 |
| `fs::read_dir()`       | ディレクトリ内のファイル一覧取得 |
| `path.extension()`     | 拡張子の取得                     |
| `match`                | 拡張子による分類                 |
| `fs::rename()`         | ファイル移動                     |
| `?`                    | エラーの呼び出し元への伝播       |

※ 実際にファイルを移動するプログラムなので、試す場合はテスト用フォルダで実行する。

### 7-2. 今後の活用候補

| 分野         | 実装例                               |
| ------------ | ------------------------------------ |
| ファイル操作 | ファイル整理、重複検出、バックアップ |
| Git          | 複数リポジトリの状態確認、作業補助   |
| JSON         | 設定ファイルの読み込み・編集・検証   |
| CSV          | データ集計、変換、統合               |
| Obsidian     | 保管庫の同期補助、設定ファイル管理   |
| dotfiles     | 設定ファイルの検査・更新             |
| CLI          | 自作コマンド、日常作業の自動化       |

これらは今後の開発候補であり、まだ実装済みではない。

## 8. 今後の操作を簡単にする（zsh Helper）

現在は、新しいスクリプトの作成・ビルド・配置を手動で行っている。

今後はブログ作者がfishで実現している `wks` に相当する機能を、zshで実装する予定。

### 8-1. 目標とする操作

| コマンド           | 動作                                                  |
| ------------------ | ----------------------------------------------------- |
| `rust hello`       | `hello.rs` をテンプレートから新規作成してNeovimで開く |
| `rust edit hello`  | 既存の `hello.rs` をNeovimで開く                      |
| `rust test`        | `test.rs` をテンプレートから作り直す                  |
| `rust`             | fzfで既存スクリプトを選択して編集                     |
| `rust build`       | 全スクリプトをビルドして配置                          |
| `rust build hello` | `hello` だけビルドして配置                            |

### 8-2. Helperの配置先

```text
~/dotfiles/scripts/.local/bin/rust
```

zshスクリプトとして実装し、GNU Stowで管理する。

### 8-3. 実装方針

- Helperはzshで実装する。
- Rustのソースコードは `rust-scripts/src/bin/` で管理する。
- テンプレートは `rust-scripts/template.rs` を使用する。
- ビルドにはCargoを使用する。
- 実行ファイルは `scripts/.local/bin/` に配置する。
- fzfが必要な機能では、未インストール時に分かりやすくエラーを表示する。
- 新規作成時は既存ファイルの上書きを防止する。
- ビルド失敗時に古い実行ファイルを成功したものとして扱わない。

### 8-4. 実装予定の手順

1. 必要なコマンドと既存のdotfiles構成を確認する。
2. Helperファイルを作成する。
3. 新規作成・編集機能を実装する。
4. fzfによる一覧選択を実装する。
5. 全体ビルド・個別ビルドを実装する。
6. GNU Stow経由でコマンドとして実行できることを確認する。

## 9. 今後の拡張

### Android対応

PC側のRustスクリプト環境を完成させた後、Android向けのクロスコンパイルを検討する。

想定している方向性：

- Fedora上でRustプログラムを開発する。
- Android ARM64向けにクロスコンパイルする。
- 生成した実行ファイルをTermux上で利用する。
- ObsidianのPC・Mobile間の管理や同期補助などに応用する。

Android側にRust開発環境を構築することを前提とせず、PC側でビルドしたバイナリをAndroidで実行する方式を検討する。

※ Android対応は今後の計画であり、現時点では未実装。

## 10. 現在の進捗

- [x] Cargoプロジェクトを初期化
- [x] `anyhow` を追加
- [x] `lib.rs` と `prelude.rs` を作成
- [x] `template.rs` を作成
- [x] `hello.rs` と `test.rs` を作成
- [x] Cargoから両方のプログラムを実行
- [x] releaseビルド
- [x] `scripts/.local/bin/` に実行ファイルを配置
- [x] GNU Stowで既存のコマンド管理に統合
- [x] `hello.rs` と `test.rs` の直接実行を確認
- [ ] zsh Helperの作成
- [ ] fzfによるスクリプト選択
- [ ] 全体ビルド・個別ビルドの自動化
- [ ] Android向けクロスコンパイルの検討

---

## 参考リンク

- [Rust Scripting Part 2 — axlefublr](https://axlefublr.github.io/rust-scripting-pt-2/)

この環境は、Rustを単に学習するためだけでなく、日常のCLI環境や自動化を少しずつRust中心に再構築していくための基盤として運用する。

## 5. Usage

既存文書内の操作手順・実行例を参照。

## 6. References

必要に応じて各ソース・ツールの公式資料を追加する。

## 7. Change Log

_既存内容を新しい構成に移行。_

## 要確認事項

- 既存の説明・パス・キーマップ・コマンドが現在のソースと一致するか確認する。
