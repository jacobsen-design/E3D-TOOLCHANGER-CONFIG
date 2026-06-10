; ABS filament config
; Runs when this filament is assigned to a tool in DWC
; Sets default temperatures - slicer will override during prints

G10 P{state.currentTool} S245 R200   ; active 245°C, standby 200°C
