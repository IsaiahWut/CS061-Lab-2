;=================================================
; Name: Isaiah Alcayde
; Email:  ialca006@ucr.edu
; 
; Lab: lab 2, ex 2
; Lab section: 21
; TA: Javad
; 
;=================================================

.ORIG x3000

LDI R3, DEC_65_PTR ;; LDI used for pointers because we are accessing data that is outside of the current range
LDI R4, HEX_41_PTR  ; we are bringing the data into range

LD R5, DEC_65_PTR ;; if we used normal LD for the pointer, we would have an out of bounds error.
LD R6, HEX_41_PTR ; we can now load the data into the registers themselves now that they are within range

LDR R3, R5, #0 ;: LDR allows us to load a register with data from another register
LDR R4, R6, #0

ADD R3, R3, #1
ADD R4, R4, #1

STR R3, R0, #0
STR R4, R1, #0

;; local data
HALT

DEC_65_PTR .FILL x4000
HEX_41_PTR .FILL x4001

.END

;;Remote data
.orig x4000 

NEW_DEC_65 .FILL #65
NEW_HEX_41 .FILL x41

.END
