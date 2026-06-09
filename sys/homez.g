; homez.g
; called to home the Z axis

G91                 ; Relative mode
G1 H2 Z5 F5000      ; Lower the bed
G90                 ; back to absolute positioning

G1 X130 Y170 F15000 ; Position the endstop above the bed centre

G30