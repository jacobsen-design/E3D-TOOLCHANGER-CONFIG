; tpost0.g
; called after tool 0 has been selected

; Heat extruder and wait
M104 S{tools[0].active[0]}   ; set extruder to tool 0 active temp
M116 P0                      ; wait for tool 0 to reach temp

; heatup stabilization
M116 P0 S5

; mesh levelling on
G29 S1 P"heightmap.csv"

; PCF fan on
M106 P2 R2

; Go to wipe tower
G10 P0 S200
M400
M98 P"wipe.g" W17 E10