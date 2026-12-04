; ============================================================
; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Práctica: 3 U4
; Programa: Programación híbrida C y ensamblador
; Descripción: Este modulo recibe dos parametros desde un programa en C, realiza una suma en lenguaje ensamblador y devuelve el resultado mediante el registro EAX

INCLUDE Irvine32.inc
option casemap:none

.data

.code

;PUBLIC permite utilizar el procedimiento desde otro modulo
operaciones PROC PUBLIC primero:SDWORD, segundo:SDWORD

    mov EAX, primero
    add EAX, segundo

    ;devuelve el resultado al programa en C mediante EAX
    ret

operaciones ENDP

END