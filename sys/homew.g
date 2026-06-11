; homew.g
; called to home the W axis (wiper)

;crashw
G92 W20
M913 W40		; W MOTOR TO 40% CURRENT
G1 W-20 F5000  ; drive the W-axis to the stop
M913 W100			; W MOTOR TO 100% CURRENT
G1 W1 F50000
G92 W0


