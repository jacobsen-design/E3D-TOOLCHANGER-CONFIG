; PLA filament config
; Runs when this filament is assigned to a tool in DWC
; Sets default temperatures - slicer will override during prints

G10 P{state.currentTool} S200 R170   ; active 200°C, standby 170°C
