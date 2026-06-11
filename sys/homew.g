; homew.g
; called to home the W axis (wiper)

G92 W20			; assume we start at the far end of travel
M913 W40		; W MOTOR TO 40% CURRENT - reduce force for crash-homing
G1 W0 F600		; drive down to the bottom stop
G1 W1 F600		; back off slightly from the stop
M913 W100		; W MOTOR TO 100% CURRENT - restore full current
G92 W0


