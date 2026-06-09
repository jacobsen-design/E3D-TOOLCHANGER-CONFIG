; tpost2.g
; called after tool 2 has been selected

; Heat extruder and wait
M104 S{tools[2].active[0]}
M116 P2

; heatup stabilization
M116 P2 S5

; mesh levelling on
G29 S1 P"heightmap.csv"

; PCF fan on
M106 P2 R2

; Go to wipe tower
;G10 P2 S200
;M400
M98 P"wipe.g" W17 E10