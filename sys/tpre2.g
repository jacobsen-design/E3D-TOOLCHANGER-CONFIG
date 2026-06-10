; tpre2.g
; called before tool 2 is selected

;Start heating before pickup - reduces wait in tpost
M104 T2 S{tools[2].active[0]}

;Unlock Coupler
M98 P"/macros/Coupler - Unlock"

;Move to location
G1 X214.5 Y200 F50000

;Move in
G1 Y230 F50000

;Collect
G1 Y242.5 F2500

;Close Coupler
M98 P"/macros/Coupler - Lock"

;WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING! WARNING!
;if you are using non-standard length hotends ensure the bed is lowered enough BEFORE undocking the tool!
G91
G1 Z10 F1000
G90

;Move Out
G1 Y150 F4000
