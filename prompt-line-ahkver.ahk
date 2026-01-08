#Requires AutoHotkey v2.0
#SingleInstance Force

; Minimal Prompt Line for Windows (AHK v2)
; Hotkey: Ctrl+Shift+Space
; Behavior: capture text -> focus previous app -> paste via Ctrl+V

global gPrevWin := 0
global gTheme := 'dark'
global gTextFont := '游ゴシック'
global gTextSize := 13
global gGui := Gui('+AlwaysOnTop -MinimizeBox -Caption +Border', 'Prompt Line (AHK ver.)')
global gWidth := 520
global gHeight := 248
global gHeaderHeight := 32
global gIconPath := A_ScriptDir '\\prompt-line.ico'

if (FileExist(gIconPath)) {
  TraySetIcon(gIconPath)
}

gGui.MarginX := 16
gGui.MarginY := 16

gHeaderBg := gGui.Add('Text', 'x0 y0 w' gWidth ' h' gHeaderHeight ' +0x200')
gHeaderBg.OnEvent('Click', StartDrag)
gHeaderIcon := gGui.Add('Picture', 'x12 y8 w16 h16', gIconPath)
gTitle := gGui.Add('Text', 'x34 y7 w300 h18', 'Prompt Line (AHK ver.)')
gTitle.OnEvent('Click', StartDrag)
gEdit := gGui.Add('Edit', 'x16 y48 w488 h140 WantTab')

gPasteBtn := gGui.Add('Text', 'x16 y204 w170 h28 Center +0x200 +Border', 'Paste (Ctrl+Enter)')
gPasteBtn.OnEvent('Click', PasteAndClose)
gCancelBtn := gGui.Add('Text', 'x+10 w120 h28 Center +0x200 +Border', 'Cancel (Esc)')
gCancelBtn.OnEvent('Click', CancelClose)

gGui.OnEvent('Close', CancelClose)
gGui.OnEvent('Escape', CancelClose)

Hotkey '^+Space', ShowPrompt
HotIf IsPromptGuiActive
Hotkey '^Enter', PasteAndClose
Hotkey '^+t', ToggleTheme
HotIf

ApplyTheme(gTheme)

IsPromptGuiActive(*) {
  global gGui
  return WinActive('ahk_id ' gGui.Hwnd)
}

ShowPrompt(*) {
  global gPrevWin, gGui, gEdit
  gPrevWin := WinExist('A')
  gEdit.Value := ''
  gGui.Show('w' gWidth ' h' gHeight ' Center')
  gEdit.Focus()
}

PasteAndClose(*) {
  global gPrevWin, gGui, gEdit
  text := gEdit.Value
  if (text = '') {
    gGui.Hide()
    return
  }

  A_Clipboard := text
  ClipWait 0.5

  gGui.Hide()
  if (gPrevWin) {
    WinActivate 'ahk_id ' gPrevWin
  }

  Sleep 80
  Send '^v'
}

CancelClose(*) {
  global gGui
  gGui.Hide()
}

StartDrag(*) {
  global gGui
  DllCall('ReleaseCapture')
  PostMessage 0xA1, 2,,, 'ahk_id ' gGui.Hwnd
}

ToggleTheme(*) {
  global gTheme
  gTheme := (gTheme = 'light') ? 'dark' : 'light'
  ApplyTheme(gTheme)
}

ApplyTheme(theme) {
  global gGui, gEdit, gHeaderBg, gTitle, gPasteBtn, gCancelBtn
  if (theme = 'dark') {
    gGui.BackColor := '1E1E1E'
    gGui.SetFont('s11 cFFFFFF', 'Segoe UI')
    gEdit.SetFont('s' gTextSize ' cFFFFFF', gTextFont)
    gEdit.Opt('Background2A2A2A cFFFFFF')
    gHeaderBg.Opt('Background1E1E1E')
    gTitle.SetFont('s10 cFFFFFF', 'Segoe UI')
    gPasteBtn.Opt('Background2E7D32 cFFFFFF')
    gCancelBtn.Opt('Background3A3A3A cFFFFFF')
  } else {
    gGui.BackColor := 'FFFFFF'
    gGui.SetFont('s11 c111111', 'Segoe UI')
    gEdit.SetFont('s' gTextSize ' c111111', gTextFont)
    gEdit.Opt('BackgroundFFFFFF c111111')
    gHeaderBg.Opt('BackgroundFFFFFF')
    gTitle.SetFont('s10 c111111', 'Segoe UI')
    gPasteBtn.Opt('BackgroundE8F5E9 c1B5E20')
    gCancelBtn.Opt('BackgroundE0E0E0 c111111')
  }
}
