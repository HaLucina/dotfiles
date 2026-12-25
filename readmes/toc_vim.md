# Vim

## 1. Overview

Vimの設定、プラグイン管理、関連スクリプトを管理するディレクトリ。

## 2. Version / Environment

| 項目           | 情報                         |
| -------------- | ---------------------------- |
| Editor         | Vim                          |
| Plugin manager | dein.vim等（現行構成を確認） |
| Version        | 要確認                       |

## 3. Directory Structure

```text
 vim
├──  autoload
│   └──  plug.vim
├──  dein
│   ├──  dein.toml
│   ├──  dein.vimrc
│   └──  deinSettings.vim
├──  init
│   ├──  basic-few-lines.vim
│   ├──  basic-one-line.vim
│   ├──  color.vim
│   ├──  hugoDict.txt
│   ├──  hugoThumbnailDict.txt
│   ├──  mapping.vim
│   ├──  mycommand.vim
│   └──  template-commands.vim
├──  init.vim
├──  plugged
│   ├──  bitly.vim
│   ├──  fern-git-status.vim
│   ├──  fern-renderer-nerdfont.vim
│   ├──  fern.vim
│   ├──  fzf
│   ├──  fzf.vim
│   ├──  gitv
│   ├──  glyph-palette.vim
│   ├──  nerdfont.vim
│   ├──  open-browser.vim
│   ├──  previm
│   ├──  sudo.vim
│   ├──  TweetVim
│   ├──  twibill.vim
│   ├──  unite-outline
│   ├──  unite.vim
│   ├──  vim-airline
│   ├──  vim-airline-themes
│   ├──  vim-code-dark
│   ├──  vim-fugitive
│   ├──  vim-gitgutter
│   ├──  vim-markdown
│   ├──  vim-quickrun
│   ├──  vim-table-mode
│   └──  webapi-vim
└──  plugins
    ├──  plug-fern.vim
    ├──  plug-fzf.vim
    ├──  plug-glyph-palette.vim
    ├──  plug-vim-airline.vim
    ├──  plug-vim-gitgutter.vim
    ├──  plugin-open-browser.vim
    ├──  plugin-tweetvim.vim
    └──  plugin-vim-quickrun.vim
```

## 4. Implementation

### Existing notes

## 5. Usage

既存文書に記載された操作方法・使用例を参照。

## 6. References

必要に応じて公式ドキュメントを追加する。

## 7. Change Log

_既存の説明を新しい構成に移行。_

## 要確認事項

- 既存の説明・ファイルパス・コマンドが現行環境と一致するか確認する。
