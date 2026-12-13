#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

#Persistent  ; Prevent the script from exiting automatically.
OnExit("ExitFunc")

ExitFunc(ExitReason, ExitCode) {
    send {alt up}
}

; MACRO ACTIVATION

Suspend, On  ; turn this hotkey off by default
;Pause,On, 1

RAlt up::    ; turn this hotkey off when you lift the activation key
Suspend, On
send {alt up}
;Pause,On, 1
Return

RAlt::       ; turn this hotkey on when you press the activation key
Suspend, Off
;Pause,Off, 1
Return

; BYPASS KEYS
tab::        ; bypass alt + tab
    send {alt down}{tab}
return

; KEY MAP
e::Up
s::Left
d::Down
f::Right

w::Home
r::End

q::PgUp
a::PgDn

t::Backspace
g::Delete

p::
  send ->
return

m::
  send {AppsKey}
return


;for laptops
j::LButton
k::MButton
l::RButton

i::
SendInput {WheelDown 1}
return

o::
SendInput {WheelUp 1}
return
