; tpre3.g
; called before tool 3 is selected

;Start heating before pickup - reduces wait in tpost
M104 T3 S{tools[3].active[0]}

;Unlock Coupler
M98 P"/macros/Coupler - Unlock"

;Move to location
G1 X302.5 Y190 F50000

;Move in
G1 Y200 F2000

;Collect
G1 Y226.5 F2000

;Close Coupler
M98 P"/macros/Coupler - Lock"

;WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING!
;if you are using non-standard length hotends ensure the bed is lowered enough BEFORE undocking the tool!
G91
G1 Z10 F1000
G90

;Move Out
G1 Y150 F25000

