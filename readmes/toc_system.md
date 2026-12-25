# System Environment Management

## 1. Overview

Linux環境および関連する実行環境の設定・ソフトウェア・管理情報を集約するディレクトリ。

各環境で使用するソフトウェアや設定ファイルについて、導入理由・導入方法・設定内容・復元方法などを記録し、環境の把握と再構築を容易にすることを目的とする。

### Managed Environments

| Directory                        | Environment  | Purpose                                             |
| -------------------------------- | ------------ | --------------------------------------------------- |
| [`fedora/`](../system/fedora/)   | Fedora Linux | 現在使用しているFedora環境の棚卸し・管理・再構築    |
| [`wsl/`](../system/wsl/)         | WSL          | WSL固有の設定およびWindows連携用スクリプトの管理    |
| [`lubuntu/`](../system/lubuntu/) | Lubuntu      | 過去に使用していたLubuntu環境の設定資産の保存・管理 |

各環境の目的や管理方法は異なるため、必ずしも共通の構成・管理方式には統一しない。

## 2. Version / Environment

| 項目                     | 情報                        |
| ------------------------ | --------------------------- |
| Host OS                  | Fedora Linux                |
| Repository               | `~/dotfiles/system/`        |
| Management               | Git                         |
| Configuration Management | GNU Stow / Scripts / Manual |
| Automation               | Rust（将来的に導入予定）    |

各環境の詳細なバージョン・利用ツールは、それぞれの管理記録に記載する。

## 3. Directory Structure

```text
system/
├── fedora/
│   └── README.md
│
├── wsl/
│   ├── bin/
│   │   ├── open-settings-location.sh
│   │   ├── recreate-wsl-symlinks.sh
│   │   └── zenhan.exe
│   ├── src/
│   │   ├── dircolors_no_bg
│   │   └── dircolors_origin
│   └── settings.json
│
└── lubuntu/
    └── openbox/
        └── .config/openbox/
            ├── applications.xml
            ├── keyboard.xml
            ├── lubuntu-rc.xml
            ├── create-rc.sh
            ├── src/
            │   ├── applications.xml
            │   └── keyboard.xml
            ├── default/
            │   ├── applications.xml
            │   └── keyboard.xml
            └── bk/
                ├── bk-keys.xml
                ├── origin-lubuntu-rc.xml
                ├── rc-application.xml
                └── rc-key.xml
```

## 4. Implementation

### 4.1 Fedora

現在使用しているFedora環境を対象とした管理プロジェクト。

#### Objectives

- インストール済みソフトウェアの棚卸し
- ソフトウェアの導入元・導入方法の記録
- 導入した理由や用途の記録
- 設定ファイル・環境設定の管理
- 別環境や再インストール後に同じ環境を再構築できるようにする
- 現在の環境と管理記録との差分を確認できるようにする

#### Planned Management Targets

| Category        | Examples                                 |
| --------------- | ---------------------------------------- |
| DNF             | Fedoraのパッケージ管理                   |
| Flatpak         | GUIアプリケーション                      |
| Cargo           | Rust製CLIツール                          |
| npm             | Node.js関連ツール                        |
| Manual / GitHub | 手動導入・GitHubから取得したソフトウェア |
| Source Build    | ソースコードからビルドしたソフトウェア   |
| Configuration   | 設定ファイル・環境変数など               |

#### Future Development

将来的にはRust製CLIツール `envctl` を作成し、環境情報の管理や操作を自動化することを検討する。

想定コマンド：

- `list`：管理対象の一覧表示
- `scan`：現在の環境の調査
- `add`：管理対象の追加
- `remove`：管理対象の削除
- `install`：管理情報に基づくインストール
- `check`：現在の環境と管理情報の照合

※ 管理形式・コマンド仕様は今後の設計・実装で確定する。

### 4.2 WSL

WSL環境で利用する設定ファイルやWindows連携用スクリプトを管理する。

#### Version / Environment

| 項目          | 情報                               |
| ------------- | ---------------------------------- |
| Environment   | WSL                                |
| Distribution  | Ubuntu（詳細なバージョンは要確認） |
| Shell / Tools | 要確認                             |

#### Existing Files

##### `bin/open-settings-location.sh`

Purpose:

Windows Terminalなどの設定ファイルの保存場所をExplorerで開くためのスクリプト。

Note:

- 詳細な実装・使用方法は要確認。

##### `bin/recreate-wsl-symlinks.sh`

Purpose:

WSL環境で使用するシンボリックリンクを再作成するためのスクリプト。

Note:

- 詳細な対象ファイル・使用方法は要確認。

##### `bin/zenhan.exe`

Purpose:

WSL環境からWindows側のIME操作などに利用する実行ファイル。

Note:

- 詳細な利用方法は要確認。

##### `src/dircolors_no_bg`

Purpose:

WSL2（Ubuntu）で使用する `ls` の色設定。

Note:

- `$HOME/.dircolors` から参照する設定ファイルとして使用。
- ディレクトリ名などに背景色が表示されないように調整したもの。

Reference:

- [WSLのターミナルの表示を良い感じにする](https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d)

##### `src/dircolors_origin`

Purpose:

`dircolors` の元設定ファイル。

Note:

- `dircolors_no_bg` の元となった設定。
- 詳細な変更内容は要確認。

Reference:

- [WSLのターミナルの表示を良い感じにする](https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d#%E5%8F%82%E8%80%83%E8%A8%98%E4%BA%8B)

##### `settings.json`

Purpose:

WSL関連の設定情報を管理するファイル。

Note:

- 内容・利用方法は要確認。

### 4.3 Lubuntu / Openbox

過去に使用していたLubuntu環境のOpenbox設定を保存・管理する。

現在のFedora環境で使用することを目的としたものではなく、過去の環境資産として保持する。

#### Version / Environment

| 項目                     | 情報         |
| ------------------------ | ------------ |
| Distribution             | Lubuntu      |
| Window Manager           | Openbox      |
| Openbox Version          | 要確認       |
| Configuration            | XML          |
| Configuration Generation | Shell Script |

#### Directory Structure

```text
openbox/
└── .config/openbox/
    ├── applications.xml
    ├── keyboard.xml
    ├── lubuntu-rc.xml
    ├── create-rc.sh
    ├── src/
    │   ├── applications.xml
    │   └── keyboard.xml
    ├── default/
    │   ├── applications.xml
    │   └── keyboard.xml
    └── bk/
        ├── bk-keys.xml
        ├── origin-lubuntu-rc.xml
        ├── rc-application.xml
        └── rc-key.xml
```

#### Existing Files

##### `keyboard.xml`

Purpose:

Openboxのキーボードショートカット設定。

Note:

- 標準設定をベースに独自のキーバインドを追加・調整したもの。
- ウィンドウ操作、デスクトップ切り替え、アプリケーション起動などの設定を含む。

##### `applications.xml`

Purpose:

Openboxのアプリケーションごとの動作設定。

Note:

- アプリケーションのウィンドウ表示方法などを定義する。

##### `lubuntu-rc.xml`

Purpose:

Lubuntu由来のOpenbox設定ファイル。

Note:

- `keyboard.xml` と `applications.xml` を読み込む構成。
- 実際の適用方法・読み込み先は要確認。

##### `src/`

Purpose:

設定ファイル生成に使用する独自設定の断片を管理する。

##### `default/`

Purpose:

設定ファイル生成に使用するベース設定の断片を管理する。

##### `create-rc.sh`

Purpose:

`src/` と `default/` の設定ファイルを結合し、Openbox用の設定ファイルを生成する。

Note:

- `keyboard.xml` と `applications.xml` を生成する。
- 生成後、`~/.config/openbox/` へのシンボリックリンクを作成する処理を含む。
- 現在のスクリプトは相対パスを前提としているため、実行ディレクトリに依存する。

##### `bk/`

Purpose:

過去の設定ファイルやバックアップを保存する。

Note:

- 元のLubuntu設定や過去のキーバインド設定などを含む。
- 現時点では履歴保存用として扱い、通常の設定適用対象にはしない。

#### Configuration Notes

- Lubuntu固有の設定やコマンドに依存する箇所がある。
- Openbox単体で他のディストリビューションにそのまま適用できるとは限らない。
- 現在の設定が実際にどのように適用されていたかは未確認。

## 5. Usage

各環境の管理方法に従って使用する。

### Fedora

- 環境の棚卸し・記録方法は今後整備する。
- 将来的にRust製CLIによる管理・復元を目指す。

### WSL

- 既存スクリプトや設定ファイルを必要に応じて利用する。
- 各スクリプトの詳細な実行方法は今後確認する。

### Lubuntu / Openbox

- 過去の設定資産として保存する。
- 再利用する場合は、対象環境・依存パッケージ・設定の適用方法を確認してから使用する。

## 6. References

### WSL

- [WSLのターミナルの表示を良い感じにする](https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d)

### Fedora

- 今後、Fedora公式ドキュメントや各パッケージ管理ツールの公式資料を追加する。

### Lubuntu / Openbox

- 今後、OpenboxおよびLubuntuの公式ドキュメント・参考資料を追加する。

## 7. Change Log

| Date       | Changes                                                                                                            |
| ---------- | ------------------------------------------------------------------------------------------------------------------ |
| 2026-12-25 | `wsl/`、`openbox/` を `system/` 配下へ整理する方針に変更。Fedora環境管理の追加を想定して `system/fedora/` を作成。 |
| 2026-12-25 | 既存のWSL・Openboxの管理情報を統合し、`toc_system.md` を作成。                                                     |

## 要確認事項

### General

- `system/` 全体の管理方針・共通ルールを整理する。
- GNU Stowで管理する設定と、Gitのみで管理する記録・スクリプトを区別する。

### Fedora

- インストール済みソフトウェアの棚卸し。
- 各ソフトウェアの導入元・導入方法・用途の確認。
- 管理データの形式・ディレクトリ構成の決定。
- Rust製CLIの設計・実装方針の決定。

### WSL

- WSLのディストリビューション名・バージョンの確認。
- `settings.json` の内容と用途の確認。
- 各スクリプトの実際の動作・使用方法の確認。
- `dircolors_no_bg` と `dircolors_origin` の関係の確認。

### Lubuntu / Openbox

- 元々使用していたLubuntuのバージョン・Openboxのバージョンの確認。
- `lubuntu-rc.xml` の実際の読み込み・適用方法の確認。
- `create-rc.sh` の実行方法と生成物の確認。
- `bk/` 内のバックアップファイルの位置づけの確認。
- 将来再利用する場合に必要なパッケージ・依存関係の確認。
