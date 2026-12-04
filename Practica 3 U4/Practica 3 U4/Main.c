/* Alumna: Sahory Estrada Trejo
   Materia: Lenguajes de Interfaz
   Profesor: José Luis Medina Jiménez
   Horario: 8:00 - 9:00 a.m
   Práctica: 3 U4
   Programa: Programación híbrida C y ensamblador
   Descripción: Este programa solicita dos números al usuario y utiliza
   un procedimiento desarrollado en ensamblador para realizar
   una suma y mostrar el resultado en pantalla

#include <stdio.h>

   /* declara el procedimiento externo con la convención STDCALL */
int __stdcall operaciones(int primero, int segundo);

int main(void)
{
    int primero = 20;
    int segundo = 13;
    int resultado;

    printf("Ingrese el primer numero: ");
    scanf("%d", &primero);

    printf("Ingrese el segundo numero: ");
    scanf("%d", &segundo);

    /* envia los parametros al procedimiento en ensamblador */
    resultado = operaciones(primero, segundo);

    printf("El resultado de la operacion es: %d\n", resultado);

    return 0;
}