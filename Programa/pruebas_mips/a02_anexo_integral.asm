# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a02_anexo_integral.3d
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
g_j:                     .word 0        # int j
g_n:                     .word 0        # int n
g_a:                     .word 0        # int a
g_c:                     .word 0        # int c
g_b:                     .word 0        # int b
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"

        .text
        .globl main

main:
        li       $v0, 10                     # sin procedimiento principal: terminar
        syscall

# ----------------------------------------------------------
# int mifunc(x, y)
# marco: 60 bytes de locales y temporales, x en 12($fp), y en 8($fp)
# ----------------------------------------------------------
fn_mifunc:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -60               # reservar locales, arreglos y temporales
        # param_float x   (en 12($fp))
        # param_char y   (en 8($fp))
        # t1 = 1
        li       $t0, 1
        sw       $t0, -4($fp)
        # t2 = 2
        li       $t0, 2
        sw       $t0, -8($fp)
        # t3 = t1 > t2
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t3 goto if_bloque
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_mifunc.if_bloque # saltar si es verdadero
        # goto if_bloque_end
        j        fn_mifunc.if_bloque_end
fn_mifunc.if_bloque:
fn_mifunc.do:
        # t4 = j
        lw       $t0, g_j
        sw       $t0, -16($fp)
        # t5 = t4 + 1
        lw       $t0, -16($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # j = t5
        lw       $t0, -20($fp)
        sw       $t0, g_j
fn_mifunc.while:
        # t6 = j
        lw       $t0, g_j
        sw       $t0, -24($fp)
        # t7 = n
        lw       $t0, g_n
        sw       $t0, -28($fp)
        # t8 = t6 < t7
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -32($fp)
        # if t8 goto do
        lw       $t0, -32($fp)
        bne      $t0, $zero, fn_mifunc.do    # saltar si es verdadero
fn_mifunc.do_end:
        # t9 = a
        lw       $t0, g_a
        sw       $t0, -36($fp)
        # t10 = c
        lw       $t0, g_c
        sw       $t0, -40($fp)
        # t11 = t9 + t10
        lw       $t0, -36($fp)
        lw       $t1, -40($fp)
        add      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # param t11   (se mete en la pila al hacer el call)
        # t12 = b
        lw       $t0, g_b
        sw       $t0, -48($fp)
        # param t12   (se mete en la pila al hacer el call)
        # t13 = call dot_prod, 2
        lw       $t0, -44($fp)
        addi     $sp, $sp, -4                # argumento 1 de dot_prod
        sw       $t0, 0($sp)
        lw       $t0, -48($fp)
        addi     $sp, $sp, -4                # argumento 2 de dot_prod
        sw       $t0, 0($sp)
        jal      fn_dot_prod                 # llamar a dot_prod
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -52($fp)
        # b = t13
        lw       $t0, -52($fp)
        sw       $t0, g_b
        # t14 = b
        lw       $t0, g_b
        sw       $t0, -56($fp)
        # t15 = t14 * 2
        lw       $t0, -56($fp)
        li       $t1, 2
        mul      $t2, $t0, $t1
        sw       $t2, -60($fp)
        # return t15
        lw       $v0, -60($fp)
        j        fin.fn_mifunc               # salir de mifunc
        # goto if_end
        j        fn_mifunc.if_end
fn_mifunc.if_bloque_end:
fn_mifunc.if_end:
fin.fn_mifunc:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# funcion dot_prod llamada pero no definida en el codigo intermedio
fn_dot_prod:
        li       $v0, 0                      # retorna 0
        mtc1     $zero, $f0
        jr       $ra

