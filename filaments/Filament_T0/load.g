; Generic load macro for T0

T0               ; select tool
M104 S200        ; set hotend temp (can change if needed)
M109 S200        ; wait for hotend temp

G91               ; relative mode
G1 E50 F300       ; extrude 50 mm of filament
G90               ; return to absolute mode
