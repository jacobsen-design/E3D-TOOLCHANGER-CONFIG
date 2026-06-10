; tfree0.g
; called when tool 0 is freed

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
G53 G1 X-10.5 Y150 F50000
G53 G1 Y220 F50000
G53 G1 Y242 F50000

;Open Coupler
M98 P"/macros/Coupler - Unlock"

;fan off
M106 P2 S0

;Drop to standby temperature while docked
G10 P0 R{tools[0].standby[0]}

;Move Out
G53 G1 Y175 F50000
