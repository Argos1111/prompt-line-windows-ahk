# リポジトリ ガイドライン

## プロジェクト構成とモジュール整理
- ソース: `prompt-line-ahkver.ahk`（ルート）。AHK v2 の GUI、ホットキー、貼り付け処理が含まれます。
- バイナリ: `prompt-line-ahkver.exe`（利便性のため同梱。スクリプト変更時は再ビルド）。
- アセット: `prompt-line.ico`（トレイ/ウィンドウのアイコン）。
- ドキュメント: `README.md`、`LICENSE`。現時点で `tests/` はありません。

## ビルド・テスト・開発コマンド
- ローカル実行（AHK v2）: `AutoHotkey64.exe .\prompt-line-ahkver.ahk`
- EXE ビルド（Ahk2Exe）: `Ahk2Exe.exe /in .\prompt-line-ahkver.ahk /out .\prompt-line-ahkver.exe /icon .\prompt-line.ico`
- 手動スモークテスト: 起動 → `Ctrl+Shift+Space` → 入力 → `Ctrl+Enter` で貼り付け、`Esc` でキャンセル、`Ctrl+Shift+T` でテーマ切替。

## コーディング規約と命名
- 言語: AutoHotkey v2 のみ（`#Requires AutoHotkey v2.0`）。
- インデント: 半角スペース 2。Windows では CRLF を使用。
- 文字コード: UTF-8。UI 文言は簡潔に、コメントは英語推奨。
- 命名: グローバルは `g` + CamelCase（例: `gGui`, `gEdit`）、関数は PascalCase（例: `ShowPrompt`, `ApplyTheme`）。
- 構成: 上部に GUI 構築、その後ホットキー宣言、最後にハンドラ/ユーティリティを配置。

## テスト指針
- 自動テストは未整備。Windows 10/11 で手動検証します。
- 確認項目: ウィンドウが中央表示される、編集欄へ自動フォーカス、直前のアプリに貼り付けられる、テーマが切り替わる、アイコンが表示される、クリップボード経由の貼り付けが成功する。
- 不具合報告時は Windows と AutoHotkey v2 のバージョンを明記してください。

## コミット / プルリクエスト
- コミット: 現在形で簡潔にスコープを限定。Conventional 形式推奨（例: `feat: add theme toggle`、`fix: prevent empty paste`、`refactor: simplify hotkey setup`）。
- PR: 目的/背景、UI 変更のスクリーンショットや GIF、確認手順、README 更新（該当時）、関連 Issue を記載。

## セキュリティと設定の注意
- 秘密情報や特権的な呼び出しは含めないでください。本アプリはクリップボードと `Send` を使用します。範囲拡大は要相談。
- ホットキーは破壊的でないものに保ち、変更時はコードコメントや README に反映。
- ファイル移動時はアイコンパス（`prompt-line.ico`）や README の参照を更新してください。

## コミュニケーションとローカライズ
- ユーザー向けのやり取りは原則として日本語で行います（Issues、PR 説明、Discussions など）。要望がある場合のみ英語に切り替えてください。
- ドキュメント同期: `AGENTS.md` を更新した際は、同一 PR 内で `AGENTS_ja.md` にも反映し、セクション構成の整合性を保ってください。
