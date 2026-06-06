;=================================================
; Name: Isaiah Alcayde
; Email: ialca006@ucr.edu
; 
; Lab: lab 2. ex 1
; Lab section: 021
; TA: Javad
; 
;=================================================

.ORIG x3000

LD R3, DEC_65
LD R4, HEX_41

HALT

DEC_65 .FILL #65
HEX_41 .FILL x41

.END

; load the #65 and x41 into two memory locations tha tuses .FILL pseudo ops. 
; then use the LD instruction to load these two values into R3 and R4

