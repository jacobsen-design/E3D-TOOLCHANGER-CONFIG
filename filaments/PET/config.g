; PETG filament config
; Runs when this filament is assigned to a tool in DWC
; Sets default temperatures - slicer will override during prints

G10 P{state.currentTool} S230 R190   ; active 230°C, standby 190°C
