.MODEL SMALL
.STACK 100H
.DATA  

    MENU DB 0DH,0AH,"--- ASCII FINDER ---",0DH,0AH
         DB "1. Find ASCII",0DH,0AH
         DB "2. Exit",0DH,0AH
         DB "Choice: $"
    MSG1 DB 0DH,0AH,"Enter a character: $"
    MSG2 DB 0DH,0AH,"ASCII value: $"

.CODE

; --------------------------------------------------

PRINT_NUM PROC
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10

PUSH_DIGITS:
    MOV DX, 0
    DIV BX 
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PUSH_DIGITS

POP_DIGITS:
    POP DX
    ADD DL, '0'
    PUSH CX            
    MOV AH, 02H
    INT 21H       
    POP CX            
    LOOP POP_DIGITS

    POP DX
    POP CX
    POP BX
    RET 
    
PRINT_NUM ENDP

; ----------------------     

MAIN PROC  
    
    MOV AX, @DATA
    MOV DS, AX

START:     
    LEA DX, MENU
    MOV AH, 09H
    INT 21H           

    MOV AH, 01H
    INT 21H          

    CMP AL, '1'
    JE FIND_ASCII
    CMP AL, '2'
    JE CALC_EXIT
    JMP START         

; ----------------------  

FIND_ASCII:  
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H         

    MOV AH, 01H
    INT 21H          

    MOV BL, AL      

    LEA DX, MSG2
    MOV AH, 09H
    INT 21H          

    MOV AL, BL       
    MOV AH, 0       
    CALL PRINT_NUM   

    JMP START

; ----------------------  

CALC_EXIT:    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN