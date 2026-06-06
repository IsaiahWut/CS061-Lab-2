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

LDI R3, DEC_65_PTR
LDI R4, HEX_41_PTR

ADD R3, R3, #1      ;R3 <- R3 + 1
ADD R4, R4, #1      ;R4 <- R4 + 1
    
STI R3, DEC_65_PTR
STI R4, HEX_41_PTR


;; Put local data at end
HALT

DEC_65_PTR .FILL x4000
HEX_41_PTR .FILL x4001

.END

;;Remote data
.orig x4000 

NEW_DEC_65 .FILL #65
NEW_HEX_41 .FILL x41

.END

; load the #65 and x41 into two memory locations tha tuses .FILL pseudo ops. 
; then use the LD instruction to load these two values into R3 and R4

