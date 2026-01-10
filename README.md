# Prompt Line Windows(AutoHotKey version)

Prompt Line（macOS向けアプリ）の最小構成を、Windows向けにAutoHotkey v2.0で再実装したものです。  
ホットキーで入力ウィンドウを呼び出し、ウィンドウ内に書いた内容を直前のアプリに貼り付けることが可能です。日本語入力で不便があるターミナルや、Enterで送信されてしまうアプリで便利です。

![デモ](prompt_line_win_ahk.gif)

## 基プロジェクトとの関係
- 本家: https://github.com/nkmr-jp/prompt-line
- 本プロジェクトは上記「Prompt Line」に着想を得て独自に作成したものであり、本家とは別プロジェクトとなります。
- 実装範囲は最小構成（入力ウィンドウ＋貼り付け）のみで、履歴/検索/高度な連携機能は含みません。

## 必要要件
- Windows 10/11
- AutoHotkey v2.0（v1.1とは互換性がありません、AHKで実行する場合のみ必要）

## 実行方法
### exeで実行する場合（推奨）
1. `prompt-line-ahkver.exe` を実行します。

### AHKスクリプトで実行する場合
1. AutoHotkey v2.0をインストールします。
2. `prompt-line-ahkver.ahk` を実行します。

※自分でさらにカスタマイズしたい場合は後者をご利用ください。

## 使い方
- 入力ウィンドウを開く: `Ctrl+Shift+Space`
- 貼り付け: `Ctrl+Enter`
- 閉じる: `Esc`
- テーマ切替（ライト/ダーク）: `Ctrl+Shift+T`

### テーマ/フォント
- 既定テーマ: ダーク
- フォント/サイズは `prompt-line-ahkver.ahk` 冒頭の設定を変更してください。

## ライセンス
- MIT License
