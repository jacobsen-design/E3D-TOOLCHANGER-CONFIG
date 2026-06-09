; homec.g
; called to home the C axis (coupler)

;crashc
G92 W20
M913 W1			; C MOTOR TO 40% CURRENT
G1 W-20 F5000  ; drive the C-axis to the stop
M913 W100			; C MOTOR TO 100% CURRENT
G1 W1 F50000
G92 W0


