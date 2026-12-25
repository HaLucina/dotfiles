# Neovim

## 1. Overview

このディレクトリは、Neovimのユーザー設定を管理する。設定はLuaモジュールに分割し、エディタ本体の基本設定とプラグイン固有の設定を分離している。

設定の読み込みは `init.lua` を起点とし、基本設定を `lua/my/core/`、プラグイン管理を `lua/my/lazy.lua`、個々のプラグイン設定を `lua/my/plugins/` に配置する構成。

このTOCは、ソースコードを読んでいる途中で各ファイル・関数の役割や実装理由を思い出し、必要に応じて公式ドキュメントへ移動するためのリファレンスとして使用する。

## 2. Version / Environment

| 項目                   | 情報             |
| ---------------------- | ---------------- |
| Editor                 | Neovim           |
| Configuration language | Lua              |
| Plugin manager         | lazy.nvim        |
| Plugin lock file       | `lazy-lock.json` |
| Neovim version         | 要確認           |

## 3. Directory Structure

### File Tree

<details>
<summary>Neovim configuration</summary>

```text
.
├── init.lua
├── lazy-lock.json
└── lua
    ├── err.md
    └── my
        ├── core
        │   ├── functions.lua
        │   ├── highlights.lua
        │   ├── ime.lua
        │   ├── init.lua
        │   ├── keymaps.lua
        │   └── options.lua
        ├── lazy.lua
        └── plugins
            ├── alpha.lua
            ├── auto-session.lua
            ├── autopairs.lua
            ├── bufferline.lua
            ├── colorscheme.lua
            ├── comment.lua
            ├── dressing.lua
            ├── formatting.lua
            ├── gitsigns.lua
            ├── indent-blankline.lua
            ├── init.lua
            ├── lazygit.lua
            ├── linting.lua
            ├── lsp
            │   └── mason.lua
            ├── lualine.lua
            ├── nvim-cmp.lua
            ├── nvim-tree.lua
            ├── surround.lua
            ├── telescope.lua
            ├── todo-comments.lua
            ├── treesitter.lua
            ├── trouble.lua
            ├── vim-maximizer.lua
            └── which-key.lua
```

</details>

## TOC

- [1. Overview](#1-overview)
- [2. Version / Environment](#2-version--environment)
- [3. Directory Structure](#3-directory-structure)
- [4. Implementation](#4-implementation)
  - [Entry Points](#entry-points)
    - [init.lua](#initlua-entry)
    - [lazy.lua](#lazy-lua)
  - [Core](#core)
    - [core/init.lua](#coreinitlua)
    - [functions.lua](#functionslua)
    - [highlights.lua](#highlightslua)
    - [ime.lua](#imelua)
    - [keymaps.lua](#keymapslua)
    - [options.lua](#optionslua)
  - [Plugins](#plugins)
    - [plugins/init.lua](#pluginsinitlua)
    - [alpha.lua](#alpha-lua)
    - [auto-session.lua](#auto-sessionlua)
    - [autopairs.lua](#autopairslua)
    - [bufferline.lua](#bufferlinelua)
    - [colorscheme.lua](#colorschemelua)
    - [comment.lua](#commentlua)
    - [dressing.lua](#dressinglua)
    - [formatting.lua](#formattinglua)
    - [gitsigns.lua](#gitsignslua)
    - [indent-blankline.lua](#indent-blanklinelua)
    - [lazygit.lua](#lazygitlua)
    - [linting.lua](#lintinglua)
    - [lsp/mason.lua](#lspmasonlua)
    - [lualine.lua](#lualinelua)
    - [nvim-cmp.lua](#nvim-cmplua)
    - [nvim-tree.lua](#nvim-treelua)
    - [surround.lua](#surroundlua)
    - [telescope.lua](#telescopelua)
    - [todo-comments.lua](#todo-commentslua)
    - [treesitter.lua](#treesitterlua)
    - [trouble.lua](#troublelua)
    - [vim-maximizer.lua](#vim-maximizerlua)
    - [which-key.lua](#which-keylua)
- [5. Usage](#5-usage)
- [6. References](#6-references)
- [7. Change Log](#7-change-log)
- [要確認事項](#要確認事項)

---

## 4. Implementation

### Entry Points

<a id="initlua-entry"></a>

#### `init.lua`

**Source:** [init.lua](../nvim/.config/nvim/init.lua)

**What**

Neovim設定のエントリーポイント。個別の設定を各モジュールに分離し、起動時に読み込む。

**How**

既存の構成では、主に次のモジュールを読み込む。

```lua
require("my.core")
require("my.lazy")
```

設定モジュールの追加・読み込み順を変更する場合は、このファイルを確認する。

<a id="lazy-lua"></a>

#### `lua/my/lazy.lua`

**Source:** [lazy.lua](../nvim/.config/nvim/lua/my/lazy.lua)

**What**

lazy.nvimのセットアップを行う。プラグインの取得・ロードと、プラグイン設定の読み込みを管理する。

**How**

- プラグイン管理画面は `:Lazy` で開く。
- 既存メモでは、UI上で `I` を押して不足プラグインをインストールし、`Q` で閉じる操作を記録している。
- プラグインの再読み込み方法などは、使用中のlazy.nvimのバージョンと実際のUIで再確認する。

### Core

`lua/my/core/` は、プラグインに依存しないNeovim本体の基本設定や共通処理をまとめる。

<a id="coreinitlua"></a>

#### `lua/my/core/init.lua`

**Source:** [core/init.lua](../nvim/.config/nvim/lua/my/core/init.lua)

**What**

Core配下の設定モジュールをまとめて読み込むためのモジュール。

**How**

`require("my.core")` から呼び出される。読み込み対象や順序を変更するときに確認する。

<a id="functionslua"></a>

#### `lua/my/core/functions.lua`

**Source:** [functions.lua](../nvim/.config/nvim/lua/my/core/functions.lua)

**What**

複数の設定から利用する独自関数をまとめる。

**Why**

キーマップなどから呼び出す処理を共通化し、同じ処理や無名関数を各所に重複して書かずに済むようにする。

**How**

既存メモには `push_key_is` について、引数 `Keys` を関数へ渡すためのラッパーとして利用する説明がある。

```lua
f.push_key_is('Keys', f.myfunc)
```

`f` は `functions.lua` モジュール内で定義した関数を示すための参照名として使われている。実際の引数や戻り値は現行ソースを確認する。

<a id="highlightslua"></a>

#### `lua/my/core/highlights.lua`

**Source:** [highlights.lua](../nvim/.config/nvim/lua/my/core/highlights.lua)

**What**

ウィンドウのフォーカス状態に応じた外観の制御と、全角スペースの可視化を行う。

**How**

既存メモに記録されている処理：

- 非アクティブウィンドウの表示を暗くするため、`NormalNC` などのハイライトを利用する。
- `generate_winhl_str` は、ハイライトグループを調べ、`winhighlight` に設定する文字列を生成する。
- `render_appearance` はハイライト定義を反映し、`matchadd` で全角スペースを強調する。
- `WinEnter` / `WinLeave` に応じてウィンドウのハイライト設定を切り替える。
- `ColorScheme` 発生時に、カラースキーム変更後のハイライトグループを再確認する。

**Notes**

上記は既存TOCに残されていた説明に基づく。関数名・イベント・現在の実装が一致しているかは現行ソースで確認する。

<a id="imelua"></a>

#### `lua/my/core/ime.lua`

**Source:** [ime.lua](../nvim/.config/nvim/lua/my/core/ime.lua)

**What**

IME（日本語入力など）の状態に関係する設定・処理を置くファイルと考えられる。

**Notes**

既存TOCには別ファイルの説明が誤って重複していたため、具体的な動作・利用API・切り替え条件は未確認。現行ソースを確認して追記する。

<a id="keymapslua"></a>

#### `lua/my/core/keymaps.lua`

**Source:** [keymaps.lua](../nvim/.config/nvim/lua/my/core/keymaps.lua)

**What**

Neovim本体およびプラグインに関するキーマップを定義する。

**Why**

キーマップを一か所に集約し、操作と説明を把握しやすくする。

**How**

既存メモには `push_key_is` を使う理由として、キー入力を関数の引数として渡す際に、キーマップごとに無名関数を書く冗長さを減らすことが記録されている。

例：

```lua
vim.keymap.set('n', 'j', function() myfunc('j') end)
```

このような記述を共通関数で短くする意図がある。現在のキーマップ一覧や各キーの割り当ては、[全キーマップ一覧](toc_ALLKeyMap.md)も参照する。

**References**

- [Neovim Lua Guide - Mapping](https://neovim.io/doc/user/lua.html#lua-guide-mappings)

<a id="optionslua"></a>

#### `lua/my/core/options.lua`

**Source:** [options.lua](../nvim/.config/nvim/lua/my/core/options.lua)

**What**

Neovimの標準オプションを設定する。

**Notes**

既存TOCにはlazy.nvimの説明が誤って重複していたため、具体的なオプションと設定理由は未確認。現行ソースを確認して追記する。

### Plugins

`lua/my/plugins/` には、プラグインの宣言や個別設定を配置する。プラグインの読み込み方式・依存関係・設定内容は各ファイルを参照する。

<a id="pluginsinitlua"></a>

#### `lua/my/plugins/init.lua`

**Source:** [plugins/init.lua](../nvim/.config/nvim/lua/my/plugins/init.lua)

**What**

プラグイン定義をまとめるためのファイル。既存メモでは `plenary.nvim` が共通ユーティリティライブラリとして挙げられている。

**Notes**

現行ファイルがプラグイン一覧の集約・読み込みをどのように行っているか、また `plenary.nvim` の依存関係が現在も有効かは要確認。

<a id="alpha-lua"></a>

#### `lua/my/plugins/alpha.lua`

**Source:** [alpha.lua](../nvim/.config/nvim/lua/my/plugins/alpha.lua)

**What**

既存メモでは、Neovim起動時のダッシュボード（グリーター）を表示する設定として説明されている。

**How**

以前のメモには `VimEnter` によるロード、ヘッダーやダッシュボードテーマ、ダッシュボード上のキーマップ設定が記録されている。

**Notes**

現在のプラグイン設定・ロードイベント・キー操作は現行ソースで確認する。

<a id="auto-sessionlua"></a>

#### `lua/my/plugins/auto-session.lua`

**Source:** [auto-session.lua](../nvim/.config/nvim/lua/my/plugins/auto-session.lua)

**What**

既存メモでは、作業ディレクトリごとのNeovimセッション保存・復元を行うプラグインとして説明されている。

**How**

以前のメモに記録されているキーマップ：

- `Space WS`：セッションを保存。
- `Space WR`：セッションを復元。

**Notes**

自動復元の有効・無効や除外ディレクトリなど、現在の設定値は現行ソースで確認する。

<a id="autopairslua"></a>

#### `lua/my/plugins/autopairs.lua`

**Source:** [autopairs.lua](../nvim/.config/nvim/lua/my/plugins/autopairs.lua)

**What**

既存メモでは、括弧や引用符などの閉じ文字を自動入力するプラグイン設定として説明されている。

**Notes**

以前のメモではnvim-cmpやTree-sitterとの連携が記録されている。現在の依存関係・設定内容は現行ソースで確認する。

<a id="bufferlinelua"></a>

#### `lua/my/plugins/bufferline.lua`

**Source:** [bufferline.lua](../nvim/.config/nvim/lua/my/plugins/bufferline.lua)

**What**

既存メモでは、バッファ／タブの表示を整えるプラグイン設定として説明されている。

**Notes**

以前のメモには `mode = "tabs"` や `nvim-web-devicons` への依存が記録されている。現在の設定は現行ソースで確認する。

<a id="colorschemelua"></a>

#### `lua/my/plugins/colorscheme.lua`

**Source:** [colorscheme.lua](../nvim/.config/nvim/lua/my/plugins/colorscheme.lua)

**What**

カラースキーム関連の設定を管理する。

**Notes**

旧メモにはTokyoNightの利用や優先ロード設定が記録されているが、現在のファイル名・使用テーマと一致するかは未確認。

<a id="commentlua"></a>

#### `lua/my/plugins/comment.lua`

**Source:** [comment.lua](../nvim/.config/nvim/lua/my/plugins/comment.lua)

**What**

既存メモでは、コードのコメントアウトを支援するプラグイン設定として説明されている。

**How**

以前のメモには `GCC`（現在行のコメント切り替え）や `GC` とモーションを組み合わせる操作が記録されている。

**Notes**

旧メモにあるプラグイン名やキー操作が現行設定と一致するか確認する。

<a id="dressinglua"></a>

#### `lua/my/plugins/dressing.lua`

**Source:** [dressing.lua](../nvim/.config/nvim/lua/my/plugins/dressing.lua)

**What**

既存メモでは、入力UIや選択UIなどNeovimの標準UIを改善するプラグイン設定として説明されている。

**Notes**

以前のメモではファイル名変更時の入力UIやLSPのコードアクションUIへの利用が記録されている。現在の設定を確認する。

<a id="formattinglua"></a>

#### `lua/my/plugins/formatting.lua`

**Source:** [formatting.lua](../nvim/.config/nvim/lua/my/plugins/formatting.lua)

**What**

フォーマッター関連の設定を管理する。

**Notes**

使用するフォーマッター、ファイルタイプごとの対応、実行タイミング、Masonとの連携は未確認。現行ソースを確認して追記する。

<a id="gitsignslua"></a>

#### `lua/my/plugins/gitsigns.lua`

**Source:** [gitsigns.lua](../nvim/.config/nvim/lua/my/plugins/gitsigns.lua)

**What**

既存メモでは、Gitの変更行（hunk）をサインカラムなどに表示し、変更単位の操作を可能にするプラグイン設定として説明されている。

**How**

以前のメモに記録されている操作例：

- `] + H` / `[ + H`：次／前のhunkへ移動。
- `Space HS` / `Space HU`：hunkをステージ／ステージ解除。
- `Space HR`：hunkをリセット。
- `Space HB`：行のblameを表示。
- `Space HD`：差分を表示。

**Notes**

上記のキー割り当ては既存メモ由来。実際のキー表記・割り当ては現行ソースと [全キーマップ一覧](toc_ALLKeyMap.md) で確認する。

<a id="indent-blanklinelua"></a>

#### `lua/my/plugins/indent-blankline.lua`

**Source:** [indent-blankline.lua](../nvim/.config/nvim/lua/my/plugins/indent-blankline.lua)

**What**

既存メモでは、インデントガイドを表示するプラグイン設定として説明されている。

**Notes**

Tree-sitterを利用したスコープ強調について旧メモに記録がある。現在の設定・イベントは現行ソースで確認する。

<a id="lazygitlua"></a>

#### `lua/my/plugins/lazygit.lua`

**Source:** [lazygit.lua](../nvim/.config/nvim/lua/my/plugins/lazygit.lua)

**What**

既存メモでは、Neovim内からLazyGitのTUIを起動するためのプラグイン設定として説明されている。

**How**

旧メモには `Space LG` でLazyGitを起動する操作が記録されている。LazyGit本体は別途インストールが必要。

**Notes**

現在のコマンド・キーマップ・依存関係を確認する。

<a id="lintinglua"></a>

#### `lua/my/plugins/linting.lua`

**Source:** [linting.lua](../nvim/.config/nvim/lua/my/plugins/linting.lua)

**What**

リンター関連の設定を管理する。

**How**

以前のメモには、ファイルタイプごとのリンター指定と、`BufEnter` / `BufWritePost` / `InsertLeave` などのイベントでリンティングを実行する構成が記録されている。

**Notes**

旧メモには `Space L` による手動実行、Mason経由のインストールが記載されている。現在の設定を確認する。

<a id="lspmasonlua"></a>

#### `lua/my/plugins/lsp/mason.lua`

**Source:** [lsp/mason.lua](../nvim/.config/nvim/lua/my/plugins/lsp/mason.lua)

**What**

既存メモでは、LSPサーバーや開発用ツールのインストール・管理にMasonを利用する設定として説明されている。

**How**

以前のメモに記録されている操作：

- `:Mason`：MasonのUIを開く。
- `I`：選択したツールをインストール。
- `X`：インストール済みツールを削除。

**Notes**

旧メモでは `mason-lspconfig.nvim` や `mason-tool-installer.nvim` との連携が記録されている。現在の依存関係・設定方法は現行ソースで確認する。

<a id="lualinelua"></a>

#### `lua/my/plugins/lualine.lua`

**Source:** [lualine.lua](../nvim/.config/nvim/lua/my/plugins/lualine.lua)

**What**

既存メモでは、Neovimのステータスラインをカスタマイズするプラグイン設定として説明されている。

**Notes**

以前のメモにはモード別カラー、非アクティブウィンドウ、lazy.nvimの更新状態表示などが記録されている。現在の設定を確認する。

<a id="nvim-cmplua"></a>

#### `lua/my/plugins/nvim-cmp.lua`

**Source:** [nvim-cmp.lua](../nvim/.config/nvim/lua/my/plugins/nvim-cmp.lua)

**What**

既存メモでは、入力補完候補を表示・選択するnvim-cmpの設定として説明されている。

**How**

旧メモに記録されている操作例：

- `Ctrl + J` / `Ctrl + K`：候補を上下に移動。
- `Ctrl + E`：補完を中止。
- `Ctrl + Space`：補完メニューを開く。
- `Enter`：候補を確定。

以前のメモではLSP、バッファ、パス、LuaSnipなどを補完ソースとして挙げている。

**Notes**

過去のメモにはblink.cmpへの移行検討もある。現在nvim-cmpを継続利用しているか、lockファイルと現行設定を確認する。

<a id="nvim-treelua"></a>

#### `lua/my/plugins/nvim-tree.lua`

**Source:** [nvim-tree.lua](../nvim/.config/nvim/lua/my/plugins/nvim-tree.lua)

**What**

ファイルツリー関連の設定を管理する。

**Notes**

旧TOCには個別の説明がなかったため、表示方法・キーマップ・ファイル操作時の連携は未確認。

<a id="surroundlua"></a>

#### `lua/my/plugins/surround.lua`

**Source:** [surround.lua](../nvim/.config/nvim/lua/my/plugins/surround.lua)

**What**

既存メモでは、テキストの周囲に括弧・引用符・タグなどを追加、削除、変更するプラグイン設定として説明されている。

**How**

旧メモに記録されている操作の概略：

- `ys`：モーションで指定したテキストを囲む。
- `ds`：周囲の記号を削除。
- `cs`：周囲の記号を変更。

**Notes**

実際のキーマップ・対応対象はプラグインのバージョンと現行設定で確認する。

<a id="telescopelua"></a>

#### `lua/my/plugins/telescope.lua`

**Source:** [telescope.lua](../nvim/.config/nvim/lua/my/plugins/telescope.lua)

**What**

既存メモでは、ファイル・文字列・バッファなどを絞り込んで検索するファジーファインダーとして説明されている。

**How**

以前のメモに記録されているキーマップ例：

- `Space FS`：プロジェクト内の文字列検索。
- `Space FR`：最近開いたファイル。
- `Space FC`：カーソル下の単語を検索。
- `Space FT`：TODOコメントを検索。

検索結果をQuickfixへ送った後、`:cgetexpr` や `:SaveQuickfix` コマンドでファイルに保存する手順も旧メモに記録されている。

**Notes**

旧メモには `plenary.nvim` や `telescope-fzf-native` などの依存関係が記載されている。現在の依存関係・キー割り当ては現行ソースで確認する。

<a id="todo-commentslua"></a>

#### `lua/my/plugins/todo-comments.lua`

**Source:** [todo-comments.lua](../nvim/.config/nvim/lua/my/plugins/todo-comments.lua)

**What**

既存メモでは、`TODO` / `HACK` / `BUG` などのコメントを強調表示・検索するプラグイン設定として説明されている。

**How**

旧メモに記録されている操作例：

- `]T` / `[T`：次／前のTODOコメントへ移動。
- TelescopeやTroubleとの連携で一覧表示。

**Notes**

現在のキーワード・キーマップ・連携先を確認する。

<a id="treesitterlua"></a>

#### `lua/my/plugins/treesitter.lua`

**Source:** [treesitter.lua](../nvim/.config/nvim/lua/my/plugins/treesitter.lua)

**What**

既存メモでは、構文解析を利用したハイライトやインデントなどを提供するTree-sitter関連の設定として説明されている。

**How**

以前のメモには、パーサーのインストール対象、`TSUpdate`、増分選択、`:inspect tree` などが記録されている。

**Notes**

現在のプラグイン構成・設定APIは現行ソースと利用中のnvim-treesitterのバージョンで確認する。

<a id="troublelua"></a>

#### `lua/my/plugins/trouble.lua`

**Source:** [trouble.lua](../nvim/.config/nvim/lua/my/plugins/trouble.lua)

**What**

既存メモでは、診断やTODOなどを一覧表示するUIとして説明されている。

**How**

旧メモに記録されているキーマップ例：

- `Space XX`：Trouble UIを切り替える。
- `Space XW`：ワークスペース全体の診断。
- `Space XD`：現在のバッファの診断。
- `Space XT`：TODO一覧。

**Notes**

現在のTroubleのバージョン・コマンド・キーマップを確認する。

<a id="vim-maximizerlua"></a>

#### `lua/my/plugins/vim-maximizer.lua`

**Source:** [vim-maximizer.lua](../nvim/.config/nvim/lua/my/plugins/vim-maximizer.lua)

**What**

既存メモでは、現在の分割ウィンドウを最大化し、再実行で元のサイズへ戻すプラグイン設定として説明されている。

**How**

旧メモに `Space SM` の操作が記録されている。現行の割り当てはソースで確認する。

<a id="which-keylua"></a>

#### `lua/my/plugins/which-key.lua`

**Source:** [which-key.lua](../nvim/.config/nvim/lua/my/plugins/which-key.lua)

**What**

既存メモでは、リーダーキーなどを押した後に続けて入力できるキーマップを表示するプラグイン設定として説明されている。

**How**

以前のメモには、キーマップに `desc` / descriptionを設定し、which-keyに操作説明を表示させる運用が記録されている。

**Notes**

現在の遅延ロード方式・timeout設定・表示内容は現行ソースで確認する。

## 5. Usage

- Neovimを起動すると、`init.lua` からCoreとプラグイン管理の設定が読み込まれる。
- プラグイン管理画面は `:Lazy` から開く。
- キーマップの全体像は [toc_ALLKeyMap.md](toc_ALLKeyMap.md) を参照する。
- 個別の設定内容や動作を確認するときは、ImplementationのSourceリンクから該当Luaファイルを開く。

## 6. References

- [Neovim Documentation](https://neovim.io/doc/user/)
- [Neovim Lua Guide](https://neovim.io/doc/user/lua-guide.html)
- [lazy.nvim Documentation](https://lazy.folke.io/)
- [Neovim関連記事（eiji.page）](https://eiji.page/blog/tag/neovim/)
- [Neovim Config Without Plugins in 2025](https://boltless.me/posts/neovim-config-without-plugins-2025/)
- [blink.cmp紹介記事（eiji.page）](https://eiji.page/blog/neovim-blink-cmp-intro/)
- [Neovim設定の参考動画：How I Setup Neovim To Make It AMAZING in 2024](https://www.youtube.com/watch?v=JcE_F1nLqCg)

## 7. Change Log

### 2026-12-23

- TOCを共通テンプレートに沿って再構成。
- Implementationを機能単位ではなくソースファイル単位に整理。
- File Treeを折りたたみ可能な形式で掲載。
- TOC内のリンクを、このファイル内の見出しへ移動するリンクに統一。
- 既存メモの内容を可能な範囲で引き継ぎ、現行ソースとの整合性が不明な内容を要確認事項へ分離。

## 要確認事項

以下はアップロードされた既存TOCとFile Treeからは確定できないため、現行のNeovim設定ファイルを確認して修正する。

1. Neovimの実使用バージョン。
2. `lua/my/core/ime.lua` の具体的な機能・利用API。
3. `lua/my/core/options.lua` の設定項目と採用理由。
4. `lua/my/core/functions.lua` の現行関数一覧、特に `push_key_is` の実際のシグネチャ・戻り値。
5. `lua/my/plugins/init.lua` がプラグイン定義をどのように集約しているか。`plenary.nvim` の依存関係が現行でも正しいか。
6. 各プラグインの現在のバージョン、ロード条件、依存関係、キー割り当て。既存TOCの操作説明は古い可能性がある。
7. `nvim-cmp` を現在も使用しているか。blink.cmpへの移行メモは検討段階の情報として残っている。
8. 以前のメモにあったNeovim v0.11標準機能への移行・プラグイン削減案を、今後も検討事項として残すか。
9. 旧メモに登場する `smart-splits.lua`、TokyoNight、`nvim-lspconfig` などは、現在のFile Treeに同名の設定ファイルがない。削除済み・統合済み・記録違いのいずれかを確認する。
10. 既存メモにあった `nvim-lspconfig` の説明は `which-key.lua` を参照していたため、実際のLSP設定がどこにあるか確認する。

---

> このTOC内の説明は、既存のドキュメントに残されていた情報を整理したもの。現行ソースを直接確認できていない項目は、確定情報として扱わず「要確認事項」に残している。
