; Minimal filament configuration for generic filament on T0

; Filament diameter (for volumetric calculation if enabled)
M200 D1.75

; Associate with tool 0
M218 T0

; Associate with extruder drive 0 (E0)
M701 D0

; Optional default temperatures
M104 S200    ; default hotend temp (will be overridden if tool preheated)
M140 S60     ; optional bed standby temp
