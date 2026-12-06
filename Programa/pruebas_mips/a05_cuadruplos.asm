# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a05_cuadruplos.3d
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"

        .text
        .globl main

# ----------------------------------------------------------
# void main()   procedimiento principal
# marco: 32 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -32               # reservar locales, arreglos y temporales
        # b = 2
        li       $t0, 2
        sw       $t0, -4($fp)
        # c = 3
        li       $t0, 3
        sw       $t0, -8($fp)
        # t1 = menos c
        lw       $t0, -8($fp)
        sub      $t2, $zero, $t0             # menos unario
        sw       $t2, -12($fp)
        # t2 = b * t1
        lw       $t0, -4($fp)
        lw       $t1, -12($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -16($fp)
        # t3 = menos c
        lw       $t0, -8($fp)
        sub      $t2, $zero, $t0             # menos unario
        sw       $t2, -20($fp)
        # t4 = b * t3
        lw       $t0, -4($fp)
        lw       $t1, -20($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -24($fp)
        # t5 = t2 + t4
        lw       $t0, -16($fp)
        lw       $t1, -24($fp)
        add      $t2, $t0, $t1
        sw       $t2, -28($fp)
        # a = t5
        lw       $t0, -28($fp)
        sw       $t0, -32($fp)
        # print a
        lw       $a0, -32($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
fin.main:
        move     $sp, $fp                    # liberar el marco
        lw       $fp, 0($sp)
        lw       $ra, 4($sp)
        addi     $sp, $sp, 8
        li       $v0, 10                     # fin del programa (exit)
        syscall

