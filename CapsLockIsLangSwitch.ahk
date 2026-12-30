#Requires AutoHotkey v2.0
#SingleInstance Force

SetCapsLockState "AlwaysOff"

indicator := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x20")
indicator.BackColor := "202020"
indicator.SetFont("s10 Bold cWhite", "Segoe UI")
indicator.MarginX := 8
indicator.MarginY := 4
label := indicator.AddText("w30 Center", "")
WinSetTransparent(190, indicator)

CapsLock:: {
    PostMessage(0x0050, 2, 0, , "A")
    SetTimer(ShowLanguage, -100)
}

ShowLanguage() {
    hwnd := WinExist("A")
    thread := DllCall("GetWindowThreadProcessId", "Ptr", hwnd, "Ptr", 0)
    lang := DllCall("GetKeyboardLayout", "UInt", thread, "Ptr") & 0xFFFF

    code := Buffer(16)
    DllCall("GetLocaleInfoW", "UInt", lang, "UInt", 0x59, "Ptr", code, "Int", 8)
    label.Text := StrUpper(StrGet(code, "UTF-16"))

    MonitorGetWorkArea(MonitorGetPrimary(), &left, &top, &right, &bottom)

    indicator.Show("Hide AutoSize")
    WinGetPos(, , &w, &h, indicator)

    x := right - w
    y := bottom - h

    indicator.Show("NoActivate x" x " y" y)
    SetTimer(HideLanguage, -800)
}

HideLanguage() {
    indicator.Hide()
}
