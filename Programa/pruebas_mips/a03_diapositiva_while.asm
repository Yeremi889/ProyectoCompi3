# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a03_diapositiva_while.3d
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
g_j:                     .word 0        # int j
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"

        .text
        .globl main

# ----------------------------------------------------------
# void main()   procedimiento principal
# marco: 40 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -40               # reservar locales, arreglos y temporales
        # n = 5
        li       $t0, 5
        sw       $t0, -4($fp)
        # k = 0
        li       $t0, 0
        sw       $t0, -8($fp)
main.n1:
        # t1 = j
        lw       $t0, g_j
        sw       $t0, -12($fp)
main.n2:
        # t2 = n
        lw       $t0, -4($fp)
        sw       $t0, -16($fp)
main.n3:
        # t3 = t1 < t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
main.n4:
        # if(t3) goto (6)
        lw       $t0, -20($fp)
        bne      $t0, $zero, main.n6         # saltar si es verdadero
main.n5:
        # goto (14)
        j        main.n14
main.n6:
        # t4 = k
        lw       $t0, -8($fp)
        sw       $t0, -24($fp)
main.n7:
        # t5 = t1 * 2
        lw       $t0, -12($fp)
        li       $t1, 2
        mul      $t2, $t0, $t1
        sw       $t2, -28($fp)
main.n8:
        # t6 = t4 + t5
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        add      $t2, $t0, $t1
        sw       $t2, -32($fp)
main.n9:
        # k = t6
        lw       $t0, -32($fp)
        sw       $t0, -8($fp)
main.n10:
        # m = t5
        lw       $t0, -28($fp)
        sw       $t0, -36($fp)
main.n11:
        # t7 = t1 + 1
        lw       $t0, -12($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -40($fp)
main.n12:
        # j = t7
        lw       $t0, -40($fp)
        sw       $t0, g_j
main.n13:
        # goto (1)
        j        main.n1
main.n14:
        # print j
        lw       $a0, g_j
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # print k
        lw       $a0, -8($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # print m
        lw       $a0, -36($fp)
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

