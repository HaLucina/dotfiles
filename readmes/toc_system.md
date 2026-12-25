# System Environment Management

## 1. Overview

Linux環境および関連する実行環境の設定・ソフトウェア・管理情報を集約するディレクトリ。

各環境で使用するソフトウェアや設定ファイルについて、導入理由・導入方法・設定内容・復元方法などを記録し、環境の把握と再構築を容易にすることを目的とする。

特にFedora環境については、現在のPCの状態を把握・管理するとともに、別のPCやOS再インストール後に必要なソフトウェアや設定を再構築できるようにする。

### Managed Environments

| Directory | Environment | Purpose |
| --- | --- | --- |
| [`fedora/`](../system/fedora/) | Fedora Linux | 現在使用しているFedora環境の棚卸し・管理・再構築 |
| [`wsl/`](../system/wsl/) | WSL | WSL固有の設定およびWindows連携用スクリプトの管理 |
| [`lubuntu/`](../system/lubuntu/) | Lubuntu | 過去に使用していたLubuntu環境の設定資産の保存・管理 |

各環境の目的や管理方法は異なるため、必ずしも共通の構成・管理方式には統一しない。

## 2. Version / Environment

| 項目 | 情報 |
| --- | --- |
| Host OS | Fedora Linux |
| Repository | `~/dotfiles/system/` |
| Management | Git |
| Configuration Management | GNU Stow / Scripts / Manual |
| Automation | Rust（将来的に導入予定） |

各環境の詳細なバージョン・利用ツールは、それぞれの管理記録に記載する。

## 3. Directory Structure

```text
system/
├── fedora/
│   ├── system.toml
│   ├── packages/
│   │   ├── dnf.toml
│   │   ├── flatpak.toml
│   │   └── cargo.toml
│   ├── repositories/
│   │   └── repositories.toml
│   ├── settings/
│   │   └── settings.toml
│   └── scripts/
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

単なるインストール履歴の保存ではなく、現在の環境を把握し、今後も使用したいソフトウェアや設定を管理することを目的とする。

また、管理情報を別のPCでも利用できるようにし、必要なソフトウェアや設定を再構築できる状態を目指す。

#### Objectives

- 現在のOS・システム環境の情報を記録する。
- インストール済みソフトウェアを棚卸しする。
- 今後も使用するソフトウェアを管理対象として選定する。
- ソフトウェアの導入元・導入方法を記録する。
- ソフトウェアの用途・導入理由を記録する。
- システム設定・環境設定を管理する。
- 別環境や再インストール後に必要な環境を再構築できるようにする。
- 現在の環境と管理情報との差分を確認できるようにする。

#### Management Policy

Fedora環境の管理では、次の2つを区別する。

1. **現在の環境情報**
   - 現在のOSやカーネル、各種ツールのバージョンなど。
   - 現在のPCに何が導入されているかを把握するための情報。
   - 現在の状態を記録するものであり、別PCに同じバージョンを強制するためのものではない。

2. **再構築するための管理情報**
   - 今後も使用したいソフトウェア。
   - ソフトウェアの導入方法や取得元。
   - 再構築に必要なシステム設定や環境設定。
   - 別PCで環境を構築するときに参照する情報。

現在インストールされているものをすべて再構築対象にするわけではない。OSの標準構成や依存パッケージなど、個別に管理する必要がないものは管理対象から除外する。

#### Configuration Management

ホームディレクトリ内のアプリケーション設定と、システム環境の管理は分離する。

| Management Target | Location / Method | Purpose |
| --- | --- | --- |
| Application Configuration | `~/dotfiles/` 内の各設定ディレクトリ | Neovim、WezTerm、zshなどの設定ファイル管理 |
| Configuration Deployment | GNU Stow | ホームディレクトリへのシンボリックリンク作成 |
| Software Installation | `system/fedora/packages/` | DNF・Flatpak・Cargoなどによるソフトウェア導入情報の管理 |
| Repository Management | `system/fedora/repositories/` | パッケージ取得元・リポジトリの管理 |
| System Settings | `system/fedora/settings/` | OS・システムレベルの設定管理 |
| Environment Information | `system/fedora/system.toml` | 現在の環境情報の記録 |
| Automation | `system/fedora/scripts/` | 環境管理・再構築用スクリプト |

GNU Stowで管理するホームディレクトリの設定と、Gitで管理する環境情報・インストール情報・スクリプトを混同しない。

`system/` 全体をGNU Stowの対象にはしない。

#### Directory / File Details

##### `system.toml`

現在使用しているFedora環境の基本情報を記録する。

記録対象の例：

- OS名・バージョン・エディション
- アーキテクチャ
- カーネルバージョン
- 使用しているシェル
- DNF・Flatpak・Rustなどのツール情報

このファイルは現在の環境を把握するためのスナップショットとして扱う。

別PCでの再構築時に、記録されたOSやカーネルのバージョンをそのまま固定することは目的としない。

##### `packages/dnf.toml`

DNFで管理するソフトウェアの情報を記録する。

記録対象の例：

- パッケージ名
- 用途
- 導入理由

現在インストールされているパッケージのうち、今後も使用したいものを選定して登録する。

##### `packages/flatpak.toml`

Flatpakで管理するアプリケーションの情報を記録する。

記録対象の例：

- アプリケーション名
- アプリケーションID
- ブランチ
- インストール方式
- 用途
- 導入理由

##### `packages/cargo.toml`

Cargoで導入するRust製CLIツールなどの情報を記録する。

記録対象の例：

- パッケージ名
- 用途
- 導入理由

##### `repositories/repositories.toml`

ソフトウェアの取得元となるリポジトリやリモートの情報を記録する。

記録対象の例：

- DNFリポジトリ
- Flatpakリモート
- リポジトリのURLや識別情報
- 有効・無効の状態

パッケージの再構築に必要な取得元を把握できるようにする。

##### `settings/settings.toml`

システムレベルの設定情報を記録する。

記録対象の例：

- OS・システム関連の設定
- 環境変数
- システムサービス
- その他、再構築に必要な設定

NeovimやWezTermなど、ホームディレクトリ内のアプリケーション設定は既存のdotfiles側で管理する。

##### `scripts/`

環境の調査・確認・再構築などに使用するスクリプトを管理する。

将来的にはRust製CLIツールから利用することも想定する。

#### Planned Management Targets

| Category | Examples |
| --- | --- |
| DNF | Fedoraのパッケージ管理 |
| Flatpak | GUIアプリケーション |
| Cargo | Rust製CLIツール |
| npm | Node.js関連ツール |
| Manual / GitHub | 手動導入・GitHubから取得したソフトウェア |
| Source Build | ソースコードからビルドしたソフトウェア |
| Configuration | 設定ファイル・環境変数など |

管理対象や導入方法は、実際に使用しているソフトウェアを確認しながら追加する。

すべてのカテゴリを最初から用意する必要はなく、必要になったものから管理対象に加える。

#### Reconstruction Flow

別PCや再インストール後の環境構築では、次の手順を想定する。

1. Fedoraをインストールする。
2. dotfilesリポジトリを取得する。
3. `system/fedora/system.toml` を参照し、必要な基本環境を確認する。
4. `repositories/repositories.toml` を参照し、必要な取得元を設定する。
5. `packages/` 内の各TOMLを参照し、必要なソフトウェアをインストールする。
6. `settings/settings.toml` を参照し、必要なシステム設定を適用する。
7. GNU Stowを使用して、Neovim・WezTerm・zshなどのホームディレクトリ設定を展開する。
8. 現在の環境と管理情報を照合し、不足や差異を確認する。

実際の再構築手順や自動化の範囲は、手動で再現できることを確認したうえで決定する。

#### Future Development

将来的にはRust製CLIツール `envctl` を作成し、環境情報の管理や操作を自動化することを検討する。

想定コマンド：

- `list`：管理対象の一覧表示
- `scan`：現在の環境の調査
- `add`：管理対象の追加
- `remove`：管理対象の削除
- `install`：管理情報に基づくインストール
- `check`：現在の環境と管理情報の照合

将来的には、現在の環境と管理情報の差分表示や、再構築に必要な情報の確認なども検討する。

※ 管理形式・コマンド仕様は今後の設計・実装で確定する。

### 4.2 WSL

WSL環境で利用する設定ファイルやWindows連携用スクリプトを管理する。

#### Version / Environment

| 項目 | 情報 |
| --- | --- |
| Environment | WSL |
| Distribution | Ubuntu（詳細なバージョンは要確認） |
| Shell / Tools | 要確認 |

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

- [WSLのターミナルの表示を良い感じにする](https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d#参考記事)

##### `settings.json`

Purpose:

WSL関連の設定情報を管理するファイル。

Note:

- 内容・利用方法は要確認。

### 4.3 Lubuntu / Openbox

過去に使用していたLubuntu環境のOpenbox設定を保存・管理する。

現在のFedora環境で使用することを目的としたものではなく、過去の環境資産として保持する。

#### Version / Environment

| 項目 | 情報 |
| --- | --- |
| Distribution | Lubuntu |
| Window Manager | Openbox |
| Openbox Version | 要確認 |
| Configuration | XML |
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

- `system.toml` で現在の環境情報を確認する。
- `packages/` で再構築対象のソフトウェアを確認する。
- `repositories/` で必要な取得元を確認する。
- `settings/` でシステム設定を確認する。
- ホームディレクトリ内のアプリケーション設定はGNU Stowで展開する。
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

| Date | Changes |
| --- | --- |
| 2026-12-25 | `wsl/`、`openbox/` を `system/` 配下へ整理する方針に変更。Fedora環境管理の追加を想定して `system/fedora/` を作成。 |
| 2026-12-25 | 既存のWSL・Openboxの管理情報を統合し、`toc_system.md` を作成。 |
| 2026-12-26 | Fedoraの管理方針・TOML構成・再構築手順を統合。Fedora専用READMEではなく、本ファイルで環境全体の管理情報を集約する方針に変更。 |

## 8. 要確認事項

### General

- `system/` 全体の管理方針・共通ルールを整理する。
- GNU Stowで管理する設定と、Gitのみで管理する記録・スクリプトを区別する。

### Fedora

- インストール済みソフトウェアから、今後も使用する管理対象を選定する。
- 各ソフトウェアの導入元・導入方法・用途を確認する。
- DNF・Flatpak・Cargoなどの管理情報を整理する。
- TOMLの項目・構造を必要最小限に確定する。
- リポジトリ・システム設定の管理方法を確定する。
- 手動で別PCに環境を再構築できることを確認する。
- Rust製CLI `envctl` の設計・実装方針を決定する。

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
