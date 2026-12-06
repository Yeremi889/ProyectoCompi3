# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a04_corto_circuito.3d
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
# marco: 44 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -44               # reservar locales, arreglos y temporales
        # y = 7
        li       $t0, 7
        sw       $t0, -4($fp)
        # x = 50
        li       $t0, 50
        sw       $t0, -8($fp)
        # if x < 100 goto L2
        lw       $t0, -8($fp)
        li       $t1, 100
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if x < 100 goto L2
        lw       $t0, -12($fp)
        bne      $t0, $zero, main.L2         # saltar si es verdadero
        # ifFalse x > 200 goto L1
        lw       $t0, -8($fp)
        li       $t1, 200
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -16($fp)
        # ifFalse x > 200 goto L1
        lw       $t0, -16($fp)
        beq      $t0, $zero, main.L1         # saltar si es falso
        # ifFalse x != y goto L1
        lw       $t0, -8($fp)
        lw       $t1, -4($fp)
        sne      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # ifFalse x != y goto L1
        lw       $t0, -20($fp)
        beq      $t0, $zero, main.L1         # saltar si es falso
main.L2:
        # x = 0
        li       $t0, 0
        sw       $t0, -8($fp)
main.L1:
        # print x
        lw       $a0, -8($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # x = 150
        li       $t0, 150
        sw       $t0, -8($fp)
        # if x < 100 goto L4
        lw       $t0, -8($fp)
        li       $t1, 100
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -24($fp)
        # if x < 100 goto L4
        lw       $t0, -24($fp)
        bne      $t0, $zero, main.L4         # saltar si es verdadero
        # ifFalse x > 200 goto L3
        lw       $t0, -8($fp)
        li       $t1, 200
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -28($fp)
        # ifFalse x > 200 goto L3
        lw       $t0, -28($fp)
        beq      $t0, $zero, main.L3         # saltar si es falso
        # ifFalse x != y goto L3
        lw       $t0, -8($fp)
        lw       $t1, -4($fp)
        sne      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -32($fp)
        # ifFalse x != y goto L3
        lw       $t0, -32($fp)
        beq      $t0, $zero, main.L3         # saltar si es falso
main.L4:
        # x = 0
        li       $t0, 0
        sw       $t0, -8($fp)
main.L3:
        # print x
        lw       $a0, -8($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # x = 250
        li       $t0, 250
        sw       $t0, -8($fp)
        # if x < 100 goto L6
        lw       $t0, -8($fp)
        li       $t1, 100
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -36($fp)
        # if x < 100 goto L6
        lw       $t0, -36($fp)
        bne      $t0, $zero, main.L6         # saltar si es verdadero
        # ifFalse x > 200 goto L5
        lw       $t0, -8($fp)
        li       $t1, 200
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -40($fp)
        # ifFalse x > 200 goto L5
        lw       $t0, -40($fp)
        beq      $t0, $zero, main.L5         # saltar si es falso
        # ifFalse x != y goto L5
        lw       $t0, -8($fp)
        lw       $t1, -4($fp)
        sne      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -44($fp)
        # ifFalse x != y goto L5
        lw       $t0, -44($fp)
        beq      $t0, $zero, main.L5         # saltar si es falso
main.L6:
        # x = 0
        li       $t0, 0
        sw       $t0, -8($fp)
main.L5:
        # print x
        lw       $a0, -8($fp)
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

