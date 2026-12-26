/*
Minecraft Anchor Macro (Java 1.21.11, Windows, AutoHotkey v2)

V = Anchor setzen, laden, zünden
B = Safe Anchor: setzen, laden, Glowstone-Schutzblock, zünden

Installation:
1. AutoHotkey v2 installieren: https://www.autohotkey.com/
2. Hotbar-Slot Anker auf X, Glowstone auf C legen
3. Diese Datei doppelklicken

Einstellen: DELAY höher, wenn Aktionen verschluckt werden.
LOOK_DOWN anpassen, bis der Schutzblock richtig sitzt.

Hinweise: ebener Boden nötig, im Nether explodiert der Anker nicht.
Viele Server verbieten Makros. Nur nutzen, wo es erlaubt ist.
*/

#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Event"
SetKeyDelay 10, 20
SetMouseDelay 10

; ===== Einstellungen =====
ANCHOR_KEY    := "x"   ; Hotbar-Taste Respawn-Anker
GLOWSTONE_KEY := "c"   ; Hotbar-Taste Glowstone
DELAY         := 60    ; ms zwischen Aktionen (1 Tick = 50 ms)
LOOK_DOWN     := 180   ; Mausbewegung für den Schutzblock (an Sensitivität anpassen)

#HotIf WinActive("ahk_exe javaw.exe")

; V = normaler Anchor
v:: {
    PlaceAndCharge()
    Detonate()
    KeyWait "v"
}

; B = Safe Anchor (Glowstone als Schutz davor)
b:: {
    PlaceAndCharge()
    MoveMouse(LOOK_DOWN)    ; auf den Boden vor dem Anker schauen
    Sleep DELAY
    RightClick()            ; Schutzblock setzen (Glowstone noch in der Hand)
    MoveMouse(-LOOK_DOWN)   ; zurück zum Anker
    Sleep DELAY
    Detonate()
    KeyWait "b"
}

#HotIf

PlaceAndCharge() {
    Select(ANCHOR_KEY)
    RightClick()
    Select(GLOWSTONE_KEY)
    RightClick()
}

Detonate() {
    Select(ANCHOR_KEY)
    RightClick()
}

Select(key) {
    SendEvent "{" key "}"
    Sleep DELAY
}

RightClick() {
    Click "Right"
    Sleep DELAY
}

MoveMouse(dy) {
    DllCall("mouse_event", "UInt", 0x0001, "Int", 0, "Int", dy, "UInt", 0, "UPtr", 0)
}
