# Repository Guidelines

## Project Structure & Module Organization
- Source: `prompt-line-ahkver.ahk` (root). AHK v2 GUI, hotkeys, and paste logic live here.
- Binary: `prompt-line-ahkver.exe` (prebuilt for convenience; rebuild when script changes).
- Assets: `prompt-line.ico` (tray/window icon, loaded from script directory).
- Docs: `README.md`, `LICENSE`. No dedicated `tests/` folder at this time.

## Build, Test, and Development Commands
- Run locally (AHK v2): `AutoHotkey64.exe .\prompt-line-ahkver.ahk`
- Build EXE (Ahk2Exe): `Ahk2Exe.exe /in .\prompt-line-ahkver.ahk /out .\prompt-line-ahkver.exe /icon .\prompt-line.ico`
- Manual smoke test: launch, press `Ctrl+Shift+Space`, enter text, `Ctrl+Enter` to paste, `Esc` to cancel, `Ctrl+Shift+T` to toggle theme.

## Coding Style & Naming Conventions
- Language: AutoHotkey v2 only (`#Requires AutoHotkey v2.0`).
- Indentation: 2 spaces; avoid tabs. Use CRLF line endings on Windows.
- Encoding: UTF-8. Keep UI text simple; prefer English for comments.
- Naming: globals use `g` + CamelCase (e.g., `gGui`, `gEdit`); functions use PascalCase (e.g., `ShowPrompt`, `ApplyTheme`).
- Structure: keep GUI creation at top, then hotkeys, then handlers/utilities. Group related events together.

## Testing Guidelines
- No automated framework yet; rely on manual verification across Windows 10/11.
- Validate: window shows centered; focus enters edit box; paste sends to previously active window; theme toggles; icon appears when available; clipboard is restored after use if modified.
- Report environment: Windows version and AutoHotkey v2 version.

## Commit & Pull Request Guidelines
- Commits: present tense, concise, scoped. Conventional style encouraged: `feat: add theme toggle`, `fix: prevent empty paste`, `refactor: simplify hotkey setup`.
- PRs: include description, rationale, screenshots/GIFs of UI changes, test steps, and any README updates (e.g., hotkeys or usage notes). Link issues when applicable.

## Security & Configuration Tips
- Do not embed secrets or privileged calls. The app uses clipboard and `Send`; avoid expanding scope without discussion.
- Keep hotkeys non-destructive and configurable in code comments if changed.
- If moving files, update icon path (`prompt-line.ico`) and any references in the script and README.

## Communication & Localization
- User-facing language: communicate with users in Japanese by default (issues, PR descriptions, discussions). Switch to English only on request.
- Document sync: whenever updating `AGENTS.md`, mirror the changes in `AGENTS_ja.md` within the same PR and keep section structure aligned.
