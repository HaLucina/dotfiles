# Vivaldi

## 1. Overview

Vivaldiのデスクトップ起動エントリーとブラウザーUI向けカスタムCSSを管理する。

## 2. Version / Environment

| 項目        | 情報          |
| ----------- | ------------- |
| Application | Vivaldi       |
| Platform    | Linux desktop |
| Version     | 要確認        |

## 3. Directory Structure

_元のTOCにはツリー情報がありません。必要に応じて追記する。_

## 4. Implementation

### Existing documentation / implementation notes

## 目的

Vivaldiのデスクトップ起動エントリーとブラウザーUI向けカスタムCSSを保持する。

## ディレクトリツリー

```text
vivaldi/
└── .config/
    ├── autostart/
    │   └── vivaldi.desktop
    └── css/
        ├── custom.css
        ├── custom.css.bk
        ├── custom_v1.0.css.bk
        ├── tabbar-text-row.txt
        └── tabbar-text.css.bk
```

## ファイル一覧

| ファイル                                                          | 役割                                                       |
| ----------------------------------------------------------------- | ---------------------------------------------------------- |
| [vivaldi.desktop](../vivaldi/.config/autostart/vivaldi.desktop)   | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [custom.css](../vivaldi/.config/css/custom.css)                   | VivaldiブラウザーのUIに適用するカスタムCSS。               |
| [custom.css.bk](../vivaldi/.config/css/custom.css.bk)             | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [custom_v1.0.css.bk](../vivaldi/.config/css/custom_v1.0.css.bk)   | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [tabbar-text-row.txt](../vivaldi/.config/css/tabbar-text-row.txt) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [tabbar-text.css.bk](../vivaldi/.config/css/tabbar-text.css.bk)   | 設定・データファイル。具体的な値と利用側の設定を確認する。 |

## 構成・処理の読み方

- ファイルごとの役割は上の一覧を入口に確認する。
- 実行ファイルは内容を確認してから実行し、OS・ユーザー固有のパスや権限を前提とする処理に注意する。

## ソースコメントから移管した説明

ソースコード内の説明コメントは、コードを実行するために必要なシバン・属性・ツール指示を除き、このREADMEへ移管した。以下はコメントが付いていたファイルと説明内容。

### [custom.css](../vivaldi/.config/css/custom.css)

- **元コメント:** `アクティブなタブの背景を鮮やかな色にして、角を丸くする`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「アクティブなタブの背景を鮮やかな色にして、角を丸くする」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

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
