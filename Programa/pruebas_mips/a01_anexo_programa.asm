# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: a01_anexo_programa.3d
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
                         .align 2
g_arr:                   .space 400      # int arr[100]
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"

        .text
        .globl main

# ----------------------------------------------------------
# void main()   procedimiento principal
# marco: 76 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -76               # reservar locales, arreglos y temporales
        # p = 3
        li       $t0, 3
        sw       $t0, -4($fp)
        # q = 4
        li       $t0, 4
        sw       $t0, -8($fp)
        # t1 = p
        lw       $t0, -4($fp)
        sw       $t0, -12($fp)
        # param t1   (se mete en la pila al hacer el call)
        # t2 = q
        lw       $t0, -8($fp)
        sw       $t0, -16($fp)
        # param t2   (se mete en la pila al hacer el call)
        # t3 = call suma, 2
        lw       $t0, -12($fp)
        addi     $sp, $sp, -4                # argumento 1 de suma
        sw       $t0, 0($sp)
        lw       $t0, -16($fp)
        addi     $sp, $sp, -4                # argumento 2 de suma
        sw       $t0, 0($sp)
        jal      fn_suma                     # llamar a suma
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -20($fp)
        # x = t3
        lw       $t0, -20($fp)
        sw       $t0, -24($fp)
        # print x
        lw       $a0, -24($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t1 = x
        lw       $t0, -24($fp)
        sw       $t0, -12($fp)
        # t2 = 1
        li       $t0, 1
        sw       $t0, -16($fp)
        # t3 = t1 + t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # param t3   (se mete en la pila al hacer el call)
        # t4 = q
        lw       $t0, -8($fp)
        sw       $t0, -28($fp)
        # t5 = 2
        li       $t0, 2
        sw       $t0, -32($fp)
        # t6 = t4 * t5
        lw       $t0, -28($fp)
        lw       $t1, -32($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -36($fp)
        # param t6   (se mete en la pila al hacer el call)
        # t7 = call suma, 2
        lw       $t0, -20($fp)
        addi     $sp, $sp, -4                # argumento 1 de suma
        sw       $t0, 0($sp)
        lw       $t0, -36($fp)
        addi     $sp, $sp, -4                # argumento 2 de suma
        sw       $t0, 0($sp)
        jal      fn_suma                     # llamar a suma
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -40($fp)
        # x = t7
        lw       $t0, -40($fp)
        sw       $t0, -24($fp)
        # print x
        lw       $a0, -24($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t8 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -44($fp)
        # param t8   (se mete en la pila al hacer el call)
        # t9 = 3.0
        li.s     $f4, 3.0
        s.s      $f4, -48($fp)
        # param t9   (se mete en la pila al hacer el call)
        # t10 = call calcular, 2
        l.s      $f4, -44($fp)
        addi     $sp, $sp, -4                # argumento 1 de calcular
        s.s      $f4, 0($sp)
        l.s      $f4, -48($fp)
        addi     $sp, $sp, -4                # argumento 2 de calcular
        s.s      $f4, 0($sp)
        jal      fn_calcular                 # llamar a calcular
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        s.s      $f0, -52($fp)
        # print t10
        l.s      $f12, -52($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t1 = x
        lw       $t0, -24($fp)
        sw       $t0, -12($fp)
        # t2 = p
        lw       $t0, -4($fp)
        sw       $t0, -16($fp)
        # t3 = t1 > t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # if t3 goto if_true
        lw       $t0, -20($fp)
        bne      $t0, $zero, main.if_true    # saltar si es verdadero
        # goto if_false
        j        main.if_false
main.if_true:
        # t4 = 1
        li       $t0, 1
        sw       $t0, -28($fp)
        # a = t4
        lw       $t0, -28($fp)
        sw       $t0, -56($fp)
        # goto if_end
        j        main.if_end
main.if_false:
        # t5 = 2
        li       $t0, 2
        sw       $t0, -32($fp)
        # a = t5
        lw       $t0, -32($fp)
        sw       $t0, -56($fp)
main.if_end:
        # print a
        lw       $a0, -56($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # i = 0
        li       $t0, 0
        sw       $t0, -60($fp)
        # n = 5
        li       $t0, 5
        sw       $t0, -64($fp)
main.while:
        # t1 = i
        lw       $t0, -60($fp)
        sw       $t0, -12($fp)
        # t2 = n
        lw       $t0, -64($fp)
        sw       $t0, -16($fp)
        # t3 = t1 < t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # if t3 goto while_body
        lw       $t0, -20($fp)
        bne      $t0, $zero, main.while_body # saltar si es verdadero
        # goto while_end
        j        main.while_end
main.while_body:
        # t4 = i
        lw       $t0, -60($fp)
        sw       $t0, -28($fp)
        # t5 = 1
        li       $t0, 1
        sw       $t0, -32($fp)
        # t6 = t4 + t5
        lw       $t0, -28($fp)
        lw       $t1, -32($fp)
        add      $t2, $t0, $t1
        sw       $t2, -36($fp)
        # i = t6
        lw       $t0, -36($fp)
        sw       $t0, -60($fp)
        # goto while
        j        main.while
main.while_end:
        # print i
        lw       $a0, -60($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # j = 0
        li       $t0, 0
        sw       $t0, -68($fp)
main.do:
        # t1 = j
        lw       $t0, -68($fp)
        sw       $t0, -12($fp)
        # t2 = 1
        li       $t0, 1
        sw       $t0, -16($fp)
        # t3 = t1 + t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # j = t3
        lw       $t0, -20($fp)
        sw       $t0, -68($fp)
main.while_do:
        # t4 = j
        lw       $t0, -68($fp)
        sw       $t0, -28($fp)
        # t5 = n
        lw       $t0, -64($fp)
        sw       $t0, -32($fp)
        # t6 = t4 < t5
        lw       $t0, -28($fp)
        lw       $t1, -32($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -36($fp)
        # if t6 goto do
        lw       $t0, -36($fp)
        bne      $t0, $zero, main.do         # saltar si es verdadero
main.do_end:
        # print j
        lw       $a0, -68($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t1 = j
        lw       $t0, -68($fp)
        sw       $t0, -12($fp)
        # t2 = -t1
        lw       $t0, -12($fp)
        sub      $t2, $zero, $t0             # menos unario
        sw       $t2, -16($fp)
        # y = t2
        lw       $t0, -16($fp)
        sw       $t0, -72($fp)
        # print y
        lw       $a0, -72($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t1 = x
        lw       $t0, -24($fp)
        sw       $t0, -12($fp)
        # t2 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # t3 = t1 > t2
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # t4 = y
        lw       $t0, -72($fp)
        sw       $t0, -28($fp)
        # t5 = 0
        li       $t0, 0
        sw       $t0, -32($fp)
        # t6 = t4 != t5
        lw       $t0, -28($fp)
        lw       $t1, -32($fp)
        sne      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -36($fp)
        # t7 = t3 && t6
        lw       $t0, -20($fp)
        lw       $t1, -36($fp)
        and      $t2, $t0, $t1               # y logico
        sw       $t2, -40($fp)
        # print t7
        lw       $t0, -40($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.1
        la       $a0, str_true
bool.1:
        li       $v0, 4                      # imprimir true o false
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t8 = ! t7
        lw       $t0, -40($fp)
        seq      $t2, $t0, $zero             # negacion: 1 si era 0, 0 si era 1
        sw       $t2, -44($fp)
        # print t8
        lw       $t0, -44($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.2
        la       $a0, str_true
bool.2:
        li       $v0, 4                      # imprimir true o false
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # r = x ^ 2
        li       $t1, 2
        lw       $t0, -24($fp)
        li       $t2, 1                      # resultado = 1
pot.3:
        blez     $t1, pot.3.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.3
pot.3.fin:
        sw       $t2, -76($fp)
        # print r
        lw       $a0, -76($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # print "\n"
        la       $a0, str_1
        li       $v0, 4                      # imprimir string
        syscall
        # t1 = i
        lw       $t0, -60($fp)
        sw       $t0, -12($fp)
        # t2 = arr[t1]
        la       $t8, g_arr                  # direccion base de arr
        lw       $t9, -12($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -16($fp)
        # t3 = 7
        li       $t0, 7
        sw       $t0, -20($fp)
        # t4 = i
        lw       $t0, -60($fp)
        sw       $t0, -28($fp)
        # arr[t4] = t3
        lw       $t0, -20($fp)
        la       $t8, g_arr                  # direccion base de arr
        lw       $t9, -28($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t5 = arr[t4]
        la       $t8, g_arr                  # direccion base de arr
        lw       $t9, -28($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -32($fp)
        # print t5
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

# ----------------------------------------------------------
# int suma(a, b)
# marco: 12 bytes de locales y temporales, a en 12($fp), b en 8($fp)
# ----------------------------------------------------------
fn_suma:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -12               # reservar locales, arreglos y temporales
        # param_int a   (en 12($fp))
        # param_int b   (en 8($fp))
        # t1 = a
        lw       $t0, 12($fp)
        sw       $t0, -4($fp)
        # t2 = b
        lw       $t0, 8($fp)
        sw       $t0, -8($fp)
        # t3 = t1 + t2
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        add      $t2, $t0, $t1
        sw       $t2, -12($fp)
        # return t3
        lw       $v0, -12($fp)
        j        fin.fn_suma                 # salir de suma
fin.fn_suma:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# float calcular(x, y)
# marco: 20 bytes de locales y temporales, x en 12($fp), y en 8($fp)
# ----------------------------------------------------------
fn_calcular:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -20               # reservar locales, arreglos y temporales
        # param_float x   (en 12($fp))
        # param_float y   (en 8($fp))
        # t1 = x
        l.s      $f4, 12($fp)
        s.s      $f4, -4($fp)
        # t2 = y
        l.s      $f4, 8($fp)
        s.s      $f4, -8($fp)
        # t3 = t1 * t2
        l.s      $f4, -4($fp)
        l.s      $f6, -8($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -12($fp)
        # t4 = 2.5
        li.s     $f4, 2.5
        s.s      $f4, -16($fp)
        # t5 = t3 + t4
        l.s      $f4, -12($fp)
        l.s      $f6, -16($fp)
        add.s    $f8, $f4, $f6
        s.s      $f8, -20($fp)
        # return t5
        l.s      $f0, -20($fp)
        j        fin.fn_calcular             # salir de calcular
fin.fn_calcular:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

