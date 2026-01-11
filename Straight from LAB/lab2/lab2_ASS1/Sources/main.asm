;*****************************************************************
;* Demonstration Program                                         *
;*                                                               *
;* This program illustrates how to use the assembler.            *
;* It takes a loop and reads the switches SW1 and                *
;* immediately displays their states on the LED1.                *
;* Author: Hachi Ndu                                             *
;*****************************************************************

; export symbols
            XDEF Entry, _Startup      ; export 'Entry' symbol
            ABSENTRY Entry            ; for absolute assembly: mark this as application entry point



; Include derivative-specific definitions 
	        	INCLUDE 'derivative.inc' 
		
		
;********************************************************************
;* Code section                                                     *
;********************************************************************
               ORG $4000

 Entry:
_Startup:
            LDAA #$FF ; ACCA = $FF
            STAA DDRH ; Config. Port H for output
            STAA PERT ; Enab. pull-up res. of Port T
            
Loop:       LDAA PTT ; Read Port T
            STAA PTH ; Display SW1 on LED1 connected to Port H
            BRA Loop ; Loop

;**************************************************************
;*                 Interrupt Vectors                          *
;**************************************************************
            ORG   $FFFE
            DC.W  Entry           ; Reset Vector
