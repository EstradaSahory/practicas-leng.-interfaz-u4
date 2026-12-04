; Alumna: Sahory Estrada Trejo
; Materia: Lenguajes de Interfaz
; Profesor: José Luis Medina Jiménez
; Horario: 8:00 - 9:00 a.m
; Práctica: 1 U4
; Programa: Deteccion de unidades de almacenamiento
; Descripcion: este programa utiliza la API de Windows para detectar las unidades de almacenamiento disponibles permite actualizar la informacion al conectar o retirar una USB mediante operaciones de bits y la lectura del teclado


INCLUDE Irvine32.inc

;declara una funcion de la API de Windows
GetLogicalDrives PROTO STDCALL

.data
    titulo   BYTE "UNIDADES DISPONIBLES", 0
    aviso    BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
    salida   BYTE "PRESIONE ESC PARA TERMINAR", 0
    errMsg   BYTE "ERROR AL LEER LAS UNIDADES DISPONIBLES", 0
    unidad   BYTE "A:\", 0
    mascara  DWORD ?

.code
main PROC

Actualizar:
    call Clrscr
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    ;obtiene una mascara de bits de las unidades disponibles
    INVOKE GetLogicalDrives
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov unidad, 'A'

Revisar:
    ;comprueba si el bit correspondiente a la unidad esta activo
    test mascara, 1
    jz Siguiente

    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    ;desplaza los bits y avanza a la siguiente letra
    shr mascara, 1
    inc unidad

    cmp unidad, 'Z'
    jbe Revisar

Esperar:
    call Crlf
    mov edx, OFFSET aviso
    call WriteString
    call Crlf
    mov edx, OFFSET salida
    call WriteString
    call Crlf

    ;lee una tecla y verifica si corresponde a ESC
    call ReadChar
    cmp al, 27
    je Salir

    jmp Actualizar

ErrorLectura:
    mov edx, OFFSET errMsg
    call WriteString
    call Crlf

Salir:
    exit

main ENDP
END main