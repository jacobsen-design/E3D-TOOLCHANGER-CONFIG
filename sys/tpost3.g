; tpost3.g
; called after tool 3 has been selected

; Heat extruder and wait
M104 S{tools[3].active[0]}
M116 P3

; heatup stabilization
M116 P3 S5

; mesh levelling on
G29 S1 P"heightmap.csv"

; PCF fan on
M106 P2 R2

; Go to wipe tower
;G10 P3 S200
;M400
;M98 P"wipe.g" W10 E10