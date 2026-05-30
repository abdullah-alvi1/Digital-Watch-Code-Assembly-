; =========================================================
;      DIGITAL CLOCK WATCH PROJECT (FINAL WORKING)
; =========================================================
; FEATURES:
; ✔ Real-Time Clock
; ✔ Stopwatch
; ✔ Alarm
; ✔ Keyboard Controls
; ✔ Continuous Screen Refresh
;
; CONTROLS:
; S = Start Stopwatch
; T = Stop Stopwatch
; R = Reset Stopwatch
; A = Set Alarm
; Q = Quit
; =========================================================

INCLUDE Irvine32.inc

.data

titleMsg BYTE "===== DIGITAL CLOCK WATCH =====",0
clockMsg BYTE "Current Time: ",0
swMsg BYTE "Stopwatch: ",0
menuMsg BYTE "S=Start  T=Stop  R=Reset  A=Alarm  Q=Quit",0

alarmText1 BYTE "Enter Alarm Hour: ",0
alarmText2 BYTE "Enter Alarm Minute: ",0
alarmRing BYTE "***** ALARM RINGING *****",0

colon BYTE ":",0

; Clock Variables
hour DWORD ?
minute DWORD ?
second DWORD ?

; Stopwatch Variables
swHour DWORD 0
swMinute DWORD 0
swSecond DWORD 0
running BYTE 0

; Alarm Variables
alarmHour DWORD 0
alarmMinute DWORD 0
alarmEnabled BYTE 0

.code

; =========================================================
main PROC

MainLoop:

    call Clrscr

    ; ================= TITLE =================
    mov edx,OFFSET titleMsg
    call WriteString
    call Crlf
    call Crlf

    ; ================= GET TIME =================
    call GetTime

    ; ================= DISPLAY CLOCK =================
    mov edx,OFFSET clockMsg
    call WriteString

    mov eax,hour
    call WriteDec

    mov edx,OFFSET colon
    call WriteString

    mov eax,minute
    call WriteDec

    mov edx,OFFSET colon
    call WriteString

    mov eax,second
    call WriteDec

    call Crlf
    call Crlf

    ; ================= UPDATE STOPWATCH =================
    cmp running,1
    jne SkipSW

    inc swSecond

    cmp swSecond,60
    jl SkipSW

    mov swSecond,0
    inc swMinute

    cmp swMinute,60
    jl SkipSW

    mov swMinute,0
    inc swHour

SkipSW:

    ; ================= DISPLAY STOPWATCH =================
    mov edx,OFFSET swMsg
    call WriteString

    mov eax,swHour
    call WriteDec

    mov edx,OFFSET colon
    call WriteString

    mov eax,swMinute
    call WriteDec

    mov edx,OFFSET colon
    call WriteString

    mov eax,swSecond
    call WriteDec

    call Crlf
    call Crlf

    ; ================= ALARM CHECK =================
    cmp alarmEnabled,1
    jne SkipAlarm

    mov eax,hour
    cmp eax,alarmHour
    jne SkipAlarm

    mov eax,minute
    cmp eax,alarmMinute
    jne SkipAlarm

    mov eax,second
    cmp eax,0
    jne SkipAlarm

    mov edx,OFFSET alarmRing
    call WriteString
    call Crlf

SkipAlarm:

    ; ================= MENU =================
    mov edx,OFFSET menuMsg
    call WriteString

    call Crlf
    call Crlf

    ; ================= KEY INPUT =================
    call ReadKey

    cmp al,'s'
    je StartSW

    cmp al,'S'
    je StartSW

    cmp al,'t'
    je StopSW

    cmp al,'T'
    je StopSW

    cmp al,'r'
    je ResetSW

    cmp al,'R'
    je ResetSW

    cmp al,'a'
    je SetAlarm

    cmp al,'A'
    je SetAlarm

    cmp al,'q'
    je QuitProgram

    cmp al,'Q'
    je QuitProgram

    jmp ContinueLoop

; ================= START STOPWATCH =================
StartSW:
    mov running,1
    jmp ContinueLoop

; ================= STOP STOPWATCH =================
StopSW:
    mov running,0
    jmp ContinueLoop

; ================= RESET STOPWATCH =================
ResetSW:
    mov swHour,0
    mov swMinute,0
    mov swSecond,0
    jmp ContinueLoop

; ================= SET ALARM =================
SetAlarm:

    call Crlf

    mov edx,OFFSET alarmText1
    call WriteString
    call ReadDec
    mov alarmHour,eax

    call Crlf

    mov edx,OFFSET alarmText2
    call WriteString
    call ReadDec
    mov alarmMinute,eax

    mov alarmEnabled,1

    jmp ContinueLoop

; ================= QUIT =================
QuitProgram:
    exit

; ================= LOOP =================
ContinueLoop:

    mov eax,1000
    call Delay

    jmp MainLoop

main ENDP

; =========================================================
; GET SYSTEM TIME
; =========================================================
GetTime PROC

    call GetMseconds

    mov ebx,1000
    xor edx,edx
    div ebx

    mov ebx,60
    xor edx,edx
    div ebx
    mov second,edx

    xor edx,edx
    div ebx
    mov minute,edx

    mov ebx,24
    xor edx,edx
    div ebx
    mov hour,edx

    ret

GetTime ENDP

END main