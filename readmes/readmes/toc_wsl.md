# WSL

## 1. Overview

WSL環境で利用する設定ファイルやWindows連携用スクリプトを管理する。

## 2. Version / Environment

| 項目 | 情報 |
|---|---|
| Environment | WSL |
| Shell / Tools | 要確認 |

## 3. Directory Structure

```text
 wsl
├──  bin
│   └──  open-settings-location.sh
├──  dircolors_no_bg
├──  dircolors_src
└──  settings.json
```

## 4. Implementation

### Existing notes

#### open-settings-location.sh
Purpose of the file: 
Modify `ls` color settings for WSL2 (Ubuntu).

Note: 
- 

Reference: 
- []()

#### dircolors_no_bg
Purpose of the file: 
Modify `ls` color settings for WSL2 (Ubuntu).

Note: 
- This file is symlinked from `$HOME/.dircolors`.
- Unlike the source file, this version is configured to prevent `ls` from displaying background colors for directory names when used in WSL.

Reference: 
- [WSLのターミナルの表示を良い感じにする](https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d)



#### dircolors_src

Purpose of the file: 
Modify `ls` color settings for WSL2 (Ubuntu).

Note: 
- This file is symlinked from `$HOME/.dircolors`.
- Unlike the source file, this version is configured to prevent `ls` from displaying background colors for directory names when used in WSL.

Reference: 
- https://qiita.com/tomtwinkle/items/41c06f53e81186186e9d#%E5%8F%82%E8%80%83%E8%A8%98%E4%BA%8B

#### settings.json

## 5. Usage

既存文書に記載された操作方法・使用例を参照。

## 6. References

必要に応じて公式ドキュメントを追加する。

## 7. Change Log

_既存の説明を新しい構成に移行。_

## 要確認事項

- 既存の説明・ファイルパス・コマンドが現行環境と一致するか確認する。
