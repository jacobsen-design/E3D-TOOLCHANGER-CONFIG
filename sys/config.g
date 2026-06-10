; Configuration file for Duet WiFi / Ethernet
; executed by the firmware on start-up

; General preferences
M111 S0                                                   ; Debugging off
G21                                                       ; Work in millimetres
G90                                                       ; Send absolute coordinates...
M83                                                       ; ...but relative extruder moves
M555 P2                                                   ; Set firmware compatibility to look like Marlin

; Network
; Read https://duet3d.dozuki.com/Wiki/Gcode#Section_M587_Add_WiFi_host_network_to_remembered_list_or_list_remembered_networks
M550 P"ToolChanger"                                       ; Set machine name
M552 S1                                                   ; Enable Networking
M586 P0 S1                                                ; Enable HTTP
M586 P1 S0                                                ; Disable FTP
M586 P2 S0                                                ; Disable Telnet

M669 K1                                                   ; Select CoreXY mode
M915 X Y R0 F0


M564 H0
M558 P5 C"z_stop" X0 Y0 Z2 H3 F360 I0 T20000              ; Set Z probe type to switch, axes, dive height + speeds
G31 P200 X0 Y0 Z0.25                                      ; Set Z probe trigger value, offset and trigger height

M557 X25:250 Y75:200 S25                                  ; Define mesh grid


; Drive direction
M569 P0 S0                                                ; Drive 0 X
M569 P1 S0                                                ; Drive 1 Y
M569 P2 S1                                                ; Drive 2 Z
M569 P3 S0                                                ; Drive 3 W
M569 P4 S0                                                ; Drive 4 E1
M569 P5 S1                                                ; Drive 5 E2
M569 P6 S1                                                ; Drive 6 E3
M569 P7 S0                                                ; Drive 7 COUPLER
M569 P8 S0                                                ; Drive 8
M569 P9 S0                                                ; Drive 9 UNUSED

M584 X0 Y1 Z2 W3 C7 E9:8:6:5                              ; Apply custom drive mapping


; Endstops
M574 X1 Y1 S3                                             ; Set X / Y endstop stall detection
M574 Z1 S2                                                ; Set Z endstop to probe
M574 W2 S3

M208 X-35:328.5 Y-49:243 Z0:300 W0:20 C0:260 S0           ; Set axis maxima & minima

; Microstepping
M350 C8 I0                                                ; Configure C microstepping without interpolation
M350 X16 Y16 Z16 W16 E16:16:16:16 I1                      ; Configure microstepping with interpolation

;Set axis steps per unit
M92  X100 Y100 Z1600 W800 C100 E415:415:415:415

; Speed limits
M566 X400 Y400 Z8 W8 C2 E2:2:2:2                        ; Set maximum instantaneous speed changes (mm/min)
M203 X35000 Y35000 Z1200 W300 C5000 E5000:5000:5000:5000 ; Set maximum speeds (mm/min)
M201 X6000 Y6000 Z400 W100 C400 E2500:2500:2500:2500      ; Set accelerations (mm/s^2)

; Motor currents
M906 X1800 Y1800 Z1330 W100 C400 I30                      ; Motion motors, idle to 30%
M906 E1000:1000:1000:1000 I10                             ; Extruder motors, idle to 10%

; Stall Detection
M915 X Y S5 F0 H400                                       ; X / Y axes
M915 W S1 F0 H200                                         ; Wiper
M915 C S5 F0 H200                                         ; Coupler

; Heaters
M308 S0 P"bed_temp" Y"thermistor" A"Bed" T100000 B4725 C7.06e-8
M950 H0 C"bedheat" T0
M143 H0 S225                                              ; Set temperature limit for heater 0 to 225C
M140 H0

M308 S1 P"e0temp" Y"thermistor" T100000 B4725 C7.06e-8
M950 H1 C"e0heat" T1                                      ; Create heater 1 from temperature sensor 1
M143 H1 S300                                              ; Set temperature limit for heater 1 to 300C

M308 S2 P"e1temp" Y"thermistor" T100000 B4725 C7.06e-8
M950 H2 C"e1heat" T2
M143 H2 S300                                              ; Set temperature limit for heater 2 to 300C

M308 S3 P"duex.e2temp" Y"thermistor" T100000 B4725 C7.06e-8
M950 H3 C"duex.e2heat" T3
M143 H3 S300                                              ; Set temperature limit for heater 3 to 300C

M308 S4 P"duex.e3temp" Y"thermistor" T100000 B4725 C7.06e-8
M950 H4 C"duex.e3heat" T4
M143 H4 S300                                              ; Set temperature limit for heater 4 to 300C


; Tools
M563 P0 S"T0" D0 H1 F2                                    ; Define tool 0
G10 P0 X0 Y0 Z0                                           ; Reset tool 0 axis offsets
G10 P0 R0 S0                                              ; Reset initial tool 0 active and standby temperatures to 0C

M563 P1 S"T1" D1 H2 F4                                    ; Define tool 1
G10 P1 X0 Y0 Z0                                           ; Reset tool 1 axis offsets
G10 P1 R0 S0                                              ; Reset initial tool 1 active and standby temperatures to 0C

M563 P2 S"T2" D2 H3 F6                                    ; Define tool 2
G10 P2 X0 Y0 Z0                                           ; Reset tool 2 axis offsets
G10 P2 R0 S0                                              ; Reset initial tool 2 active and standby temperatures to 0C

M563 P3 S"T3" D3 H4 F8                                    ; Define tool 3
G10 P3 X0 Y0 Z0                                           ; Reset tool 3 axis offsets
G10 P3 R0 S0                                              ; Reset initial tool 3 active and standby temperatures to 0C


; Fans
;Head 1
M950 F1 C"fan1"                                           ; Hot end fan
M106 P1 S1 H1 T70                                         ; Hot end fan config (turn on above 70C)
M950 F2 C"fan2"                                           ; Part cooling fan

;Head 2
M950 F3 C"fan0"                                           ; Hot end fan
M106 P3 S1 H2 T70                                         ; Hot end fan config (turn on above 70C)
M950 F4 C"duex.fan8"                                      ; Part cooling fan

;Head 3
M950 F6 C"duex.fan5"                                      ; Part cooling fan

;Head 4
M950 F8 C"duex.fan3"                                      ; Part cooling fan


; Input shaping
M593 F50                                                  ; Cancel ringing at 50Hz

; Tool offsets
G10 P0 X-9 Y39 Z-5.25                                      ; T0
G10 P1 X-9 Y39 Z-5.25                                        ; T1
G10 P2 X-9 Y39 Z-5                                        ; T2
G10 P3 X20 Y43.5 Z-15.6                                   ; T3

; Deselect tools
T-1

; Pressure Advance
M572 D0 S0.1                                              ; T0 V6
M572 D1 S0.1                                              ; T1 V6
M572 D2 S0.1                                              ; T2 V6
M572 D3 S0.12                                             ; T3 Hemera

; Globals for Z position save/restore across tool changes
global tc_z = 0.0
global tc_z_set = false

M501                                                      ; Load config-override.g