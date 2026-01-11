;*****************************************************************
;* Demonstration Program                                         *
;*                                                               *
;* This program illustrates how to use the assembler.            *
;* It takes two 8 bit numbers and leaves the product             *
;* in the ‘PRODUCT’ location.                                    *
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


              ORG $3000
              
              
FIRSTNUM      FCB 02                         ; First Number
SECNUM        FCB 05                         ; Second Number
PRODUCT       RMB 2                          ; Result of multiplication


;********************************************************************
;* The actual program starts here                                   *
;********************************************************************

            ORG $4000


 Entry:
_Startup:
            LDAA FIRSTNUM; GET THE FIRST NUMBER INTO REGISTER A
            LDAB SECNUM;   GET THE SECOND NUMBER INTO REGISTER B
            MUL;           MULTIPLICATION FUNCTION
            STD PRODUCT ;  and store the product
            SWI ; break to the monitor

;**************************************************************
;*                 Interrupt Vectors                          *
;**************************************************************
            ORG   $FFFE
            DC.W  Entry           ; Reset Vector
