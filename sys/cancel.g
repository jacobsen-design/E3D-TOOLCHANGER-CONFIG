; Disable Mesh Compensation.
G29 S2

; purge tool
;M98 Ppurge.g

; park tool
T-1

; Heaters off
;M0

; Turn off all extruders
G10 P0 R0 S0
G10 P1 R0 S0
G10 P2 R0 S0
G10 P3 R0 S0
