; ASA filament config
; Runs when this filament is assigned to a tool in DWC
; Sets default temperatures - slicer will override during prints

G10 P{state.currentTool} S250 R210   ; active 250°C, standby 210°C
