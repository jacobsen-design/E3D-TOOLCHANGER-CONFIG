; PLA load sequence
; Call with tool already selected (T0, T1, or T2 for bowden; T3 for direct drive)

M104 S200                   ; heat to PLA load temp
M116 P{state.currentTool}   ; wait for temp

G92 E0
G1 E300 F600                ; push through bowden tube (300mm at 10mm/s)
G1 E40 F120                 ; slow push through hot zone
G92 E0
