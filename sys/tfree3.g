; tfree3.g
; called when tool 3 is freed

;Save Z before any tool change movements
set global.tc_z = move.axes[2].machinePosition
set global.tc_z_set = true

;Drop the bed
G91
G1 Z4 F1000
G90

;mesh levelling off
G29 S2

;Purge nozzle
;M98 Ppurge.g

;Move In
G53 G1 X302.5 Y150 F50000
G53 G1 Y200 F50000
G53 G1 Y226.5 F2000

;Open Coupler
M98 P"/macros/Coupler - Unlock"

;fan off
M106 P8 S0

;Drop to standby temperature while docked
G10 P3 R{tools[3].standby[0]}

;Move Out
G53 G1 Y175 F2000