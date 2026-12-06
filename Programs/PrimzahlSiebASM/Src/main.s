@******************** (C) COPYRIGHT HAW-Hamburg ********************************
@* File Name          : main.s
@* Author             : Silke Behn
@* Version            : V1.0
@* Date               : 01.06.2021
@* Description        : This is a simple main.
@					  :
@					  : Replace this main with yours.
@
@*******************************************************************************

.syntax unified
.data
sieb: .space 1001

.text
.global main
.thumb_func
main:

mov R2,#1;
ldr R3, =sieb;

for1:
     mov R1, #2;
until1:
     cmp R1,#1000;
     bls do1;                       @Für jede Zahl von 2 bis 1000:
     b enddo1;                      @Setze den Wert des Platzes auf 1
do1:
     strb R2, [R3, R1];
step1:
     add R1,#1;
     b until1;
enddo1:



for2:
    mov R6, #0;
    mov R1, #2;
until2:
    cmp R1,#31;
    bls do2;
    b enddo2;                       @für jede Zahl p von 2 bis 31:
do2:
    if1:
        ldrb R4,[R3,R1];
        cmp R4,#1;                  @wenn der Wert des Platzes p 1 ist:
        beq then1;
        bne step2;
    then1:
        for3:
            mul R5,R1,R1;           
        until3:
            cmp R5,#1000;
            bls do3;
            b enddo3;
        do3:
            strb R6,[R3, R5];       @Setze den Wert des Platzes n auf 0
        step3:
            add R5,R1;              @für jede Zahl n von p*p bis 1000, in Schritten von p:
            b until3;       
        enddo3:
    step2:
        add R1,#1
        b until2
enddo2:

end: b end

@Platz = 1
@Für jede Zahl n von 2 bis 1000:
@Wenn Zahl n den Wert 1 hat:
@Schreibe die Zahl n an der Stelle Platz
@Erhöhe Platz um 1, nachdem die Zahl geschrieben wurde