; tpre0.g
; called before tool 0 is selected

;Start heating before pickup - reduces wait in tpost
M104 T0 S{tools[0].active[0]}

;Unlock Coupler
M98 P"/macros/Coupler - Unlock"

;Move to location
G1 X-10.5 Y200 F50000

;Move in
G1 Y230 F50000

;Collect
G1 Y242.5 F50000

;Close Coupler
M98 P"/macros/Coupler - Lock"

;WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING!
;if you are using non-standard length hotends ensure the bed is lowered enough BEFORE undocking the tool!
G91
G1 Z10 F5000
G90

;Move Out
G1 Y150 F50000

