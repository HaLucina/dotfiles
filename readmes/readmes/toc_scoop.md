# Scoop

## 1. Overview

Windows環境で利用するScoop関連の設定・導入・同期スクリプトを管理する。

## 2. Version / Environment

| 項目 | 情報 |
|---|---|
| Platform | Windows |
| Tool | Scoop |
| Version | 要確認 |

## 3. Directory Structure

_元のTOCにはツリー情報がありません。必要に応じて追記する。_

## 4. Implementation

### Existing documentation / implementation notes

## 目的

Windows向けScoopの導入・アプリ一覧のエクスポート／インポートなどの補助スクリプトと参照リンクを保持する。

## ディレクトリツリー

```text
scoop/
├── bin/
│   ├── _install-scoop.ps1
│   ├── _sync-export.ps1
│   ├── _sync-import.ps1
│   ├── export_apps_txt.bat
│   ├── import_apps_txt.bat
│   ├── install-scoop.bat
│   └── SetupPython_UserMode.bat
├── #U9ad8#U6a5f#U80fd#U306aPowerShell#U304c#U3042#U308b#U306e#U306b#U3001#U306a#U305c#U30b3#U30de#U30f3#U30c9#U30d7#U30ed#U30f3#U30d7#U30c8#U306f#U4eca#U3082#U4f7f#U308f#U308c#U308b#U306e#U304b#Uff1f - #U30d3#U30e5#U30fc#U30ed#U30fc#U307f#U304b#U307f.url
├── PowerShell#U3092#U907f#U3051#U3066Python#U306b#U3057#U306a#U3055#U308c#U3001#U4e8b#U6545#U3089#U306c#U3046#U3061#U306b#Uff5c#U306a#U308b#U30fc#U3089#U307c.url
└── Python#U52c9#U5f37#U8a18#U3010#U4ed8#U9332#U3011Users#U6a29#U9650#U306e#U307f#U3067Python#U5c0e#U5165#U3092#U8a66#U3059#Uff08#Uff11#Uff09#Uff5c#U660e#U65e5#U592a.url
```

## ファイル一覧

| ファイル | 役割 |
|---|---|
| [#U9ad8#U6a5f#U80fd#U306aPowerShell#U304c#U3042#U308b#U306e#U306b#U3001#U306a#U305c#U30b3#U30de#U30f3#U30c9#U30d7#U30ed#U30f3#U30d7#U30c8#U306f#U4eca#U3082#U4f7f#U308f#U308c#U308b#U306e#U304b#Uff1f - #U30d3#U30e5#U30fc#U30ed#U30fc#U307f#U304b#U307f.url](../scoop/%23U9ad8%23U6a5f%23U80fd%23U306aPowerShell%23U304c%23U3042%23U308b%23U306e%23U306b%23U3001%23U306a%23U305c%23U30b3%23U30de%23U30f3%23U30c9%23U30d7%23U30ed%23U30f3%23U30d7%23U30c8%23U306f%23U4eca%23U3082%23U4f7f%23U308f%23U308c%23U308b%23U306e%23U304b%23Uff1f%20-%20%23U30d3%23U30e5%23U30fc%23U30ed%23U30fc%23U307f%23U304b%23U307f.url) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [PowerShell#U3092#U907f#U3051#U3066Python#U306b#U3057#U306a#U3055#U308c#U3001#U4e8b#U6545#U3089#U306c#U3046#U3061#U306b#Uff5c#U306a#U308b#U30fc#U3089#U307c.url](../scoop/PowerShell%23U3092%23U907f%23U3051%23U3066Python%23U306b%23U3057%23U306a%23U3055%23U308c%23U3001%23U4e8b%23U6545%23U3089%23U306c%23U3046%23U3061%23U306b%23Uff5c%23U306a%23U308b%23U30fc%23U3089%23U307c.url) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [Python#U52c9#U5f37#U8a18#U3010#U4ed8#U9332#U3011Users#U6a29#U9650#U306e#U307f#U3067Python#U5c0e#U5165#U3092#U8a66#U3059#Uff08#Uff11#Uff09#Uff5c#U660e#U65e5#U592a.url](../scoop/Python%23U52c9%23U5f37%23U8a18%23U3010%23U4ed8%23U9332%23U3011Users%23U6a29%23U9650%23U306e%23U307f%23U3067Python%23U5c0e%23U5165%23U3092%23U8a66%23U3059%23Uff08%23Uff11%23Uff09%23Uff5c%23U660e%23U65e5%23U592a.url) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [SetupPython_UserMode.bat](../scoop/bin/SetupPython_UserMode.bat) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [_install-scoop.ps1](../scoop/bin/_install-scoop.ps1) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [_sync-export.ps1](../scoop/bin/_sync-export.ps1) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [_sync-import.ps1](../scoop/bin/_sync-import.ps1) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [export_apps_txt.bat](../scoop/bin/export_apps_txt.bat) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [import_apps_txt.bat](../scoop/bin/import_apps_txt.bat) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |
| [install-scoop.bat](../scoop/bin/install-scoop.bat) | 設定・データファイル。具体的な値と利用側の設定を確認する。 |

## 構成・処理の読み方

- ファイルごとの役割は上の一覧を入口に確認する。
- 実行ファイルは内容を確認してから実行し、OS・ユーザー固有のパスや権限を前提とする処理に注意する。

## ソースコメントから移管した説明

ソースコード内の説明コメントは、コードを実行するために必要なシバン・属性・ツール指示を除き、このREADMEへ移管した。以下はコメントが付いていたファイルと説明内容。

### [_install-scoop.ps1](../scoop/bin/_install-scoop.ps1)

- **元コメント:** `# 必須バケツの追加`
  - **意味・Why:** 実装の役割や対象を補足する注記。本文が示す内容は「必須バケツの追加」。採用理由まではコメントに明記されていないため、根拠のないWhyは追加せず、実装と合わせて読む。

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
