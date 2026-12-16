#Requires AutoHotkey v2.0 64-bit
#SingleInstance Force
#NoTrayIcon

; ============================================================
;  Star Rail: hold a keyboard key = hold LT on a virtual Xbox pad
;  Needs: ViGEmBus driver installed + ViGEmClient.dll (x64)
;         in the same folder as this script.
; ============================================================

; --- Settings ---
HoldKey := "SC029"          ; key to hold (pick one Star Rail doesn't use)
GameExe := "StarRail.exe"

; --- Run elevated so hotkeys work while the (elevated) game is focused ---
if !A_IsAdmin {
    try Run('*RunAs "' A_AhkPath '" /restart "' A_ScriptFullPath '"')
    ExitApp
}

; --- Connect to ViGEmBus and plug in a virtual Xbox 360 controller ---
VIGEM_OK := 0x20000000

if !DllCall("LoadLibrary", "Str", A_ScriptDir "\ViGEmClient.dll", "Ptr")
    throw Error("Couldn't load ViGEmClient.dll - is it next to this script, and the x64 version?")

client := DllCall("ViGEmClient\vigem_alloc", "Ptr")
if DllCall("ViGEmClient\vigem_connect", "Ptr", client, "UInt") != VIGEM_OK
    throw Error("Couldn't connect to ViGEmBus - is the driver installed?")

pad := DllCall("ViGEmClient\vigem_target_x360_alloc", "Ptr")
if DllCall("ViGEmClient\vigem_target_add", "Ptr", client, "Ptr", pad, "UInt") != VIGEM_OK
    throw Error("Couldn't plug in the virtual controller")

; XUSB_REPORT (12 bytes): buttons(2) LT(1) RT(1) LX(2) LY(2) RX(2) RY(2)
report := Buffer(12, 0)

SetLT(value) {
    NumPut("UChar", value, report, 2)
    ; On x64, a 12-byte struct passed "by value" is actually passed as a pointer
    DllCall("ViGEmClient\vigem_target_x360_update", "Ptr", client, "Ptr", pad, "Ptr", report, "UInt")
}

; --- Unplug the virtual controller cleanly when the script exits ---
OnExit(Cleanup)
Cleanup(*) {
    DllCall("ViGEmClient\vigem_target_remove", "Ptr", client, "Ptr", pad)
    DllCall("ViGEmClient\vigem_target_free", "Ptr", pad)
    DllCall("ViGEmClient\vigem_disconnect", "Ptr", client)
    DllCall("ViGEmClient\vigem_free", "Ptr", client)
}

; --- Hotkey: only while Star Rail is the active window ---
HotIfWinActive("ahk_exe " GameExe)
Hotkey("*" HoldKey, HoldLT)
HotIfWinActive()

HoldLT(*) {
    SetLT(255)            ; trigger fully pressed
    KeyWait(HoldKey)      ; keep holding while the key is down
    SetLT(0)              ; release
}