; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Práctica: 2 U4
; Programa: Movimiento del cursor y cambio de color
; Descripcion: este programa permite modificar los colores de la consola y controlar la posicion del cursor para escribir y reemplazar caracteres en coordenadas especificas


INCLUDE Irvine32.inc

.data

    aviso BYTE "Presione una tecla para continuar.", 0
    mensajeInicio BYTE "ABCD", 0
    reemplazo BYTE "XY", 0

.code
main PROC

    ;establece el color del texto y del fondo
    mov eax, green + (yellow*16)
    call SetTextColor
    call Clrscr

    mov edx, OFFSET aviso
    call WriteString
    call ReadChar

    ;DL indica la columna y DH indica la fila
    mov dl, 60
    mov dh, 20
    call Gotoxy

    mov edx, OFFSET mensajeInicio
    call WriteString
    call ReadChar

    ;reposiciona el cursor sobre el texto anterior
    mov dl, 61
    mov dh, 20
    call Gotoxy
    call ReadChar

    mov eax, 5 + (white*16)
    call SetTextColor

    ;sobrescribe los caracteres B y C con X y Y.
    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    exit

main ENDP
END main