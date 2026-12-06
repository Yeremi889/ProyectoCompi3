# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a06_func_begin.3d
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
# marco: 24 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -24               # reservar locales, arreglos y temporales
        # p = 0
        li       $t0, 0
        sw       $t0, -4($fp)
        # a = 6
        li       $t0, 6
        sw       $t0, -8($fp)
        # b = 7
        li       $t0, 7
        sw       $t0, -12($fp)
        # t1 = a
        lw       $t0, -8($fp)
        sw       $t0, -16($fp)
        # t2 = b
        lw       $t0, -12($fp)
        sw       $t0, -20($fp)
        # param t1   (se mete en la pila al hacer el call)
        # param t2   (se mete en la pila al hacer el call)
        # t3 = call dot_prod, 2
        lw       $t0, -16($fp)
        addi     $sp, $sp, -4                # argumento 1 de dot_prod
        sw       $t0, 0($sp)
        lw       $t0, -20($fp)
        addi     $sp, $sp, -4                # argumento 2 de dot_prod
        sw       $t0, 0($sp)
        jal      fn_dot_prod                 # llamar a dot_prod
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -24($fp)
        # p = t3
        lw       $t0, -24($fp)
        sw       $t0, -4($fp)
        # print p
        lw       $a0, -4($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # jump back
        j        fin.main                    # salir de main
fin.main:
        move     $sp, $fp                    # liberar el marco
        lw       $fp, 0($sp)
        lw       $ra, 4($sp)
        addi     $sp, $sp, 8
        li       $v0, 10                     # fin del programa (exit)
        syscall

# ----------------------------------------------------------
# int dot_prod(u, v)
# marco: 20 bytes de locales y temporales, u en 12($fp), v en 8($fp)
# ----------------------------------------------------------
fn_dot_prod:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -20               # reservar locales, arreglos y temporales
        # param_int u   (en 12($fp))
        # param_int v   (en 8($fp))
        # t1 = u
        lw       $t0, 12($fp)
        sw       $t0, -4($fp)
        # t2 = v
        lw       $t0, 8($fp)
        sw       $t0, -8($fp)
        # t3 = t1 * t2
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -12($fp)
        # t4 = 10
        li       $t0, 10
        sw       $t0, -16($fp)
        # t5 = t3 + t4
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # return t5
        lw       $v0, -20($fp)
        j        fin.fn_dot_prod             # salir de dot_prod
fin.fn_dot_prod:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

