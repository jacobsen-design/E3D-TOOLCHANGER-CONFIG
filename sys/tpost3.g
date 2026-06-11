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
M106 P8 R2

; Go to wipe tower
M98 P"wipe.g" W10 E20

; Restore Z to pre-tool-change height
if global.tc_z_set
    G53 G1 Z{global.tc_z} F1000
    set global.tc_z_set = false