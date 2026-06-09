; wipe.g
; Parameters
; W = wiper height
; E = purge amount

; Lift slightly before travel (bed Z axis)
G91
G0 Z2
G90

; Move to wipe XY position to before the wiper
G0 X-30.5  Y160 F15000

; Move wiper tower to height
G0 W{param.W} F600
M116
; Purge filament

M83
G91
G1 E{param.E} F200
M400

G90

; Move to wipe XY position to before the wiper
G0 X-30.5 Y140 F15000

G91 ;Relative Coords

; Wipe passes (3x)
G0 Y-20 F3000
G0 Y20

G0 Y-20
G0 Y20

G0 Y-20
G0 Y20

G10

G90 ;Absolute Coords

G0 W0
;G0 X0 Y0

; Retract and move away
G91
G1 E-1 F1800
G0 Z2
G90






