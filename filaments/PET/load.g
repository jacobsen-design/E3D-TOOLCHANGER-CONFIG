; PETG load sequence
; Call with tool already selected

M104 S230                   ; heat to PETG load temp
M116 P{state.currentTool}   ; wait for temp

G92 E0
G1 E300 F600                ; push through bowden tube
G1 E40 F120                 ; slow push through hot zone
G92 E0
