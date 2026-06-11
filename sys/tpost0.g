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
M98 P"wipe.g" W17 E20

; Restore Z to pre-tool-change height
if global.tc_z_set
    G53 G1 Z{global.tc_z} F1000
    set global.tc_z_set = false