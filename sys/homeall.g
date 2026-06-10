; homeall.g
; Home all axes safely

G90                 ; Ensure absolute mode at start

M98 P"homec.g"      ; Home C (toolhead)
G90                 ; Reset mode in case macro changed it

M98 P"homey.g"      ; Home Y
G90

M98 P"homex.g"      ; Home X
G90

M98 P"homez.g"      ; Home Z
G90

M98 P"homew.g"      ; Home w
G90

G1 C123 F50000
M400

G1 X150 Y-47 F15000 ; Park

; Ensure no tool is selected in firmware state after homing.
; Coupler is already unlocked above, so no tool is physically attached.
; If firmware remembers a previous tool, T-1 runs tfree to sync state.
T-1
set global.tc_z_set = false  ; discard any stale Z save from the previous session
