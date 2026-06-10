; PETG unload sequence
; Call with tool already selected

M104 S230                   ; heat to PETG unload temp
M116 P{state.currentTool}   ; wait for temp

G92 E0
G1 E-40 F120                ; slow retract from hot zone
G1 E-300 F1200              ; fast retract through bowden tube
G92 E0
