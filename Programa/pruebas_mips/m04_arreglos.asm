# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m04_arreglos.txt
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
                         .align 2
g_datos:                 .space 24      # int datos[6]
                         .align 2
g_pesos:                 .space 12      # float pesos[3]
                         .align 2
g_vacio:                 .space 16      # int vacio[4]
g_nl:                    .word 0        # string nl
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"
str_2:                   .asciiz " "

        .text
        .globl main

# ----------------------------------------------------------
# void principal()   procedimiento principal
# marco: 340 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -340              # reservar locales, arreglos y temporales
        # valores iniciales de las variables globales
        # t1 = 9
        li       $t0, 9
        sw       $t0, -4($fp)
        # datos[0] = t1
        lw       $t0, -4($fp)
        la       $t8, g_datos                # direccion base de datos
        sw       $t0, 0($t8)                 # guardar el elemento
        # t2 = 4
        li       $t0, 4
        sw       $t0, -8($fp)
        # datos[1] = t2
        lw       $t0, -8($fp)
        la       $t8, g_datos                # direccion base de datos
        addi     $t8, $t8, 4                 # elemento 1
        sw       $t0, 0($t8)                 # guardar el elemento
        # t3 = 7
        li       $t0, 7
        sw       $t0, -12($fp)
        # datos[2] = t3
        lw       $t0, -12($fp)
        la       $t8, g_datos                # direccion base de datos
        addi     $t8, $t8, 8                 # elemento 2
        sw       $t0, 0($t8)                 # guardar el elemento
        # t4 = 1
        li       $t0, 1
        sw       $t0, -16($fp)
        # datos[3] = t4
        lw       $t0, -16($fp)
        la       $t8, g_datos                # direccion base de datos
        addi     $t8, $t8, 12                # elemento 3
        sw       $t0, 0($t8)                 # guardar el elemento
        # t5 = 8
        li       $t0, 8
        sw       $t0, -20($fp)
        # datos[4] = t5
        lw       $t0, -20($fp)
        la       $t8, g_datos                # direccion base de datos
        addi     $t8, $t8, 16                # elemento 4
        sw       $t0, 0($t8)                 # guardar el elemento
        # t6 = 2
        li       $t0, 2
        sw       $t0, -24($fp)
        # datos[5] = t6
        lw       $t0, -24($fp)
        la       $t8, g_datos                # direccion base de datos
        addi     $t8, $t8, 20                # elemento 5
        sw       $t0, 0($t8)                 # guardar el elemento
        # t7 = 0.5
        li.s     $f4, 0.5
        s.s      $f4, -28($fp)
        # pesos[0] = t7
        l.s      $f4, -28($fp)
        la       $t8, g_pesos                # direccion base de pesos
        s.s      $f4, 0($t8)                 # guardar el elemento
        # t8 = 1.5
        li.s     $f4, 1.5
        s.s      $f4, -32($fp)
        # pesos[1] = t8
        l.s      $f4, -32($fp)
        la       $t8, g_pesos                # direccion base de pesos
        addi     $t8, $t8, 4                 # elemento 1
        s.s      $f4, 0($t8)                 # guardar el elemento
        # t9 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -36($fp)
        # pesos[2] = t9
        l.s      $f4, -36($fp)
        la       $t8, g_pesos                # direccion base de pesos
        addi     $t8, $t8, 8                 # elemento 2
        s.s      $f4, 0($t8)                 # guardar el elemento
        # t10 = "\n"
        la       $t0, str_1
        sw       $t0, -40($fp)
        # nl = t10
        lw       $t0, -40($fp)
        sw       $t0, g_nl
        # cuerpo del procedimiento principal
        # local_int r   (en -44($fp))
        # t79 = 6
        li       $t0, 6
        sw       $t0, -48($fp)
        # param t79   (se mete en la pila al hacer el call)
        # t80 = call sumaDatos, 1
        lw       $t0, -48($fp)
        addi     $sp, $sp, -4                # argumento 1 de sumaDatos
        sw       $t0, 0($sp)
        jal      fn_sumaDatos                # llamar a sumaDatos
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -52($fp)
        # r = t80
        lw       $t0, -52($fp)
        sw       $t0, -44($fp)
        # t81 = r
        lw       $t0, -44($fp)
        sw       $t0, -56($fp)
        # write t81
        lw       $a0, -56($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t82 = nl
        lw       $t0, g_nl
        sw       $t0, -60($fp)
        # write t82
        lw       $a0, -60($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t83 = 6
        li       $t0, 6
        sw       $t0, -64($fp)
        # param t83   (se mete en la pila al hacer el call)
        # t84 = call ordenar, 1
        lw       $t0, -64($fp)
        addi     $sp, $sp, -4                # argumento 1 de ordenar
        sw       $t0, 0($sp)
        jal      fn_ordenar                  # llamar a ordenar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -68($fp)
        # local_int i   (en -72($fp))
        # t85 = 0
        li       $t0, 0
        sw       $t0, -76($fp)
        # i = t85
        lw       $t0, -76($fp)
        sw       $t0, -72($fp)
main.L16:
        # t86 = i
        lw       $t0, -72($fp)
        sw       $t0, -80($fp)
        # t87 = 6
        li       $t0, 6
        sw       $t0, -84($fp)
        # t88 = t86 < t87
        lw       $t0, -80($fp)
        lw       $t1, -84($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -88($fp)
        # if t88 goto L17
        lw       $t0, -88($fp)
        bne      $t0, $zero, main.L17        # saltar si es verdadero
        # goto L18
        j        main.L18
main.L17:
        # t89 = i
        lw       $t0, -72($fp)
        sw       $t0, -92($fp)
        # t90 = datos[t89]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -92($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -96($fp)
        # write t90
        lw       $a0, -96($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t91 = " "
        la       $t0, str_2
        sw       $t0, -100($fp)
        # write t91
        lw       $a0, -100($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t92 = i
        lw       $t0, -72($fp)
        sw       $t0, -104($fp)
        # t93 = t92 + 1
        lw       $t0, -104($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -108($fp)
        # i = t93
        lw       $t0, -108($fp)
        sw       $t0, -72($fp)
        # goto L16
        j        main.L16
main.L18:
        # t94 = nl
        lw       $t0, g_nl
        sw       $t0, -112($fp)
        # write t94
        lw       $a0, -112($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float acumulado   (en -116($fp))
        # t95 = 0.0
        li.s     $f4, 0.0
        s.s      $f4, -120($fp)
        # acumulado = t95
        l.s      $f4, -120($fp)
        s.s      $f4, -116($fp)
        # local_int i   (en -72($fp))
        # t96 = 0
        li       $t0, 0
        sw       $t0, -124($fp)
        # i = t96
        lw       $t0, -124($fp)
        sw       $t0, -72($fp)
main.L19:
        # t97 = i
        lw       $t0, -72($fp)
        sw       $t0, -128($fp)
        # t98 = 3
        li       $t0, 3
        sw       $t0, -132($fp)
        # t99 = t97 < t98
        lw       $t0, -128($fp)
        lw       $t1, -132($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -136($fp)
        # if t99 goto L20
        lw       $t0, -136($fp)
        bne      $t0, $zero, main.L20        # saltar si es verdadero
        # goto L21
        j        main.L21
main.L20:
        # t100 = acumulado
        l.s      $f4, -116($fp)
        s.s      $f4, -140($fp)
        # t101 = i
        lw       $t0, -72($fp)
        sw       $t0, -144($fp)
        # t102 = pesos[t101]
        la       $t8, g_pesos                # direccion base de pesos
        lw       $t9, -144($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        l.s      $f8, 0($t8)                 # leer el elemento
        s.s      $f8, -148($fp)
        # t103 = t100 + t102
        l.s      $f4, -140($fp)
        l.s      $f6, -148($fp)
        add.s    $f8, $f4, $f6
        s.s      $f8, -152($fp)
        # t104 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -156($fp)
        # t105 = t103 * t104
        l.s      $f4, -152($fp)
        l.s      $f6, -156($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -160($fp)
        # acumulado = t105
        l.s      $f4, -160($fp)
        s.s      $f4, -116($fp)
        # t106 = i
        lw       $t0, -72($fp)
        sw       $t0, -164($fp)
        # t107 = t106 + 1
        lw       $t0, -164($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -168($fp)
        # i = t107
        lw       $t0, -168($fp)
        sw       $t0, -72($fp)
        # goto L19
        j        main.L19
main.L21:
        # t108 = acumulado
        l.s      $f4, -116($fp)
        s.s      $f4, -172($fp)
        # write t108
        l.s      $f12, -172($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t109 = nl
        lw       $t0, g_nl
        sw       $t0, -176($fp)
        # write t109
        lw       $a0, -176($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int cuadrados[5]   (en -196($fp))
        # local_int i   (en -72($fp))
        # t110 = 0
        li       $t0, 0
        sw       $t0, -200($fp)
        # i = t110
        lw       $t0, -200($fp)
        sw       $t0, -72($fp)
main.L22:
        # t111 = i
        lw       $t0, -72($fp)
        sw       $t0, -204($fp)
        # t112 = 5
        li       $t0, 5
        sw       $t0, -208($fp)
        # t113 = t111 < t112
        lw       $t0, -204($fp)
        lw       $t1, -208($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -212($fp)
        # if t113 goto L23
        lw       $t0, -212($fp)
        bne      $t0, $zero, main.L23        # saltar si es verdadero
        # goto L24
        j        main.L24
main.L23:
        # t114 = i
        lw       $t0, -72($fp)
        sw       $t0, -216($fp)
        # t115 = i
        lw       $t0, -72($fp)
        sw       $t0, -220($fp)
        # t116 = i
        lw       $t0, -72($fp)
        sw       $t0, -224($fp)
        # t117 = t115 * t116
        lw       $t0, -220($fp)
        lw       $t1, -224($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -228($fp)
        # cuadrados[t114] = t117
        lw       $t0, -228($fp)
        addi     $t8, $fp, -196              # direccion base de cuadrados
        lw       $t9, -216($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t118 = i
        lw       $t0, -72($fp)
        sw       $t0, -232($fp)
        # t119 = t118 + 1
        lw       $t0, -232($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -236($fp)
        # i = t119
        lw       $t0, -236($fp)
        sw       $t0, -72($fp)
        # goto L22
        j        main.L22
main.L24:
        # t120 = 2
        li       $t0, 2
        sw       $t0, -240($fp)
        # t121 = 2
        li       $t0, 2
        sw       $t0, -244($fp)
        # t122 = t120 + t121
        lw       $t0, -240($fp)
        lw       $t1, -244($fp)
        add      $t2, $t0, $t1
        sw       $t2, -248($fp)
        # t123 = cuadrados[t122]
        addi     $t8, $fp, -196              # direccion base de cuadrados
        lw       $t9, -248($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -252($fp)
        # r = t123
        lw       $t0, -252($fp)
        sw       $t0, -44($fp)
        # t124 = r
        lw       $t0, -44($fp)
        sw       $t0, -256($fp)
        # write t124
        lw       $a0, -256($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t125 = nl
        lw       $t0, g_nl
        sw       $t0, -260($fp)
        # write t125
        lw       $a0, -260($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t126 = 0
        li       $t0, 0
        sw       $t0, -264($fp)
        # t127 = datos[t126]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -264($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -268($fp)
        # t128 = 1
        li       $t0, 1
        sw       $t0, -272($fp)
        # t129 = t127 + t128
        lw       $t0, -268($fp)
        lw       $t1, -272($fp)
        add      $t2, $t0, $t1
        sw       $t2, -276($fp)
        # t130 = cuadrados[t129]
        addi     $t8, $fp, -196              # direccion base de cuadrados
        lw       $t9, -276($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -280($fp)
        # r = t130
        lw       $t0, -280($fp)
        sw       $t0, -44($fp)
        # t131 = r
        lw       $t0, -44($fp)
        sw       $t0, -284($fp)
        # write t131
        lw       $a0, -284($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t132 = nl
        lw       $t0, g_nl
        sw       $t0, -288($fp)
        # write t132
        lw       $a0, -288($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t133 = 3
        li       $t0, 3
        sw       $t0, -292($fp)
        # t134 = 42
        li       $t0, 42
        sw       $t0, -296($fp)
        # vacio[t133] = t134
        lw       $t0, -296($fp)
        la       $t8, g_vacio                # direccion base de vacio
        lw       $t9, -292($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t135 = 0
        li       $t0, 0
        sw       $t0, -300($fp)
        # t136 = vacio[t135]
        la       $t8, g_vacio                # direccion base de vacio
        lw       $t9, -300($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -304($fp)
        # t137 = 3
        li       $t0, 3
        sw       $t0, -308($fp)
        # t138 = vacio[t137]
        la       $t8, g_vacio                # direccion base de vacio
        lw       $t9, -308($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -312($fp)
        # t139 = t136 + t138
        lw       $t0, -304($fp)
        lw       $t1, -312($fp)
        add      $t2, $t0, $t1
        sw       $t2, -316($fp)
        # r = t139
        lw       $t0, -316($fp)
        sw       $t0, -44($fp)
        # t140 = r
        lw       $t0, -44($fp)
        sw       $t0, -320($fp)
        # write t140
        lw       $a0, -320($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t141 = nl
        lw       $t0, g_nl
        sw       $t0, -324($fp)
        # write t141
        lw       $a0, -324($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t142 = 3
        li       $t0, 3
        sw       $t0, -328($fp)
        # param t142   (se mete en la pila al hacer el call)
        # t143 = call local, 1
        lw       $t0, -328($fp)
        addi     $sp, $sp, -4                # argumento 1 de local
        sw       $t0, 0($sp)
        jal      fn_local                    # llamar a local
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -332($fp)
        # r = t143
        lw       $t0, -332($fp)
        sw       $t0, -44($fp)
        # t144 = r
        lw       $t0, -44($fp)
        sw       $t0, -336($fp)
        # write t144
        lw       $a0, -336($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t145 = nl
        lw       $t0, g_nl
        sw       $t0, -340($fp)
        # write t145
        lw       $a0, -340($fp)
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
# int sumaDatos(n)
# marco: 56 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_sumaDatos:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -56               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # local_int total   (en -4($fp))
        # t11 = 0
        li       $t0, 0
        sw       $t0, -8($fp)
        # total = t11
        lw       $t0, -8($fp)
        sw       $t0, -4($fp)
        # local_int i   (en -12($fp))
        # t12 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # i = t12
        lw       $t0, -16($fp)
        sw       $t0, -12($fp)
fn_sumaDatos.L1:
        # t13 = i
        lw       $t0, -12($fp)
        sw       $t0, -20($fp)
        # t14 = n
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t15 = t13 < t14
        lw       $t0, -20($fp)
        lw       $t1, -24($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -28($fp)
        # if t15 goto L2
        lw       $t0, -28($fp)
        bne      $t0, $zero, fn_sumaDatos.L2 # saltar si es verdadero
        # goto L3
        j        fn_sumaDatos.L3
fn_sumaDatos.L2:
        # t16 = total
        lw       $t0, -4($fp)
        sw       $t0, -32($fp)
        # t17 = i
        lw       $t0, -12($fp)
        sw       $t0, -36($fp)
        # t18 = datos[t17]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -36($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -40($fp)
        # t19 = t16 + t18
        lw       $t0, -32($fp)
        lw       $t1, -40($fp)
        add      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # total = t19
        lw       $t0, -44($fp)
        sw       $t0, -4($fp)
        # t20 = i
        lw       $t0, -12($fp)
        sw       $t0, -48($fp)
        # t21 = t20 + 1
        lw       $t0, -48($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -52($fp)
        # i = t21
        lw       $t0, -52($fp)
        sw       $t0, -12($fp)
        # goto L1
        j        fn_sumaDatos.L1
fn_sumaDatos.L3:
        # t22 = total
        lw       $t0, -4($fp)
        sw       $t0, -56($fp)
        # return t22
        lw       $v0, -56($fp)
        j        fin.fn_sumaDatos            # salir de sumaDatos
fin.fn_sumaDatos:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int ordenar(n)
# marco: 160 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_ordenar:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -160              # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # local_int tmp   (en -4($fp))
        # local_int i   (en -8($fp))
        # t23 = 0
        li       $t0, 0
        sw       $t0, -12($fp)
        # i = t23
        lw       $t0, -12($fp)
        sw       $t0, -8($fp)
fn_ordenar.L4:
        # t24 = i
        lw       $t0, -8($fp)
        sw       $t0, -16($fp)
        # t25 = n
        lw       $t0, 8($fp)
        sw       $t0, -20($fp)
        # t26 = 1
        li       $t0, 1
        sw       $t0, -24($fp)
        # t27 = t25 - t26
        lw       $t0, -20($fp)
        lw       $t1, -24($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -28($fp)
        # t28 = t24 < t27
        lw       $t0, -16($fp)
        lw       $t1, -28($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -32($fp)
        # if t28 goto L5
        lw       $t0, -32($fp)
        bne      $t0, $zero, fn_ordenar.L5   # saltar si es verdadero
        # goto L6
        j        fn_ordenar.L6
fn_ordenar.L5:
        # local_int j   (en -36($fp))
        # t29 = 0
        li       $t0, 0
        sw       $t0, -40($fp)
        # j = t29
        lw       $t0, -40($fp)
        sw       $t0, -36($fp)
fn_ordenar.L7:
        # t30 = j
        lw       $t0, -36($fp)
        sw       $t0, -44($fp)
        # t31 = n
        lw       $t0, 8($fp)
        sw       $t0, -48($fp)
        # t32 = 1
        li       $t0, 1
        sw       $t0, -52($fp)
        # t33 = t31 - t32
        lw       $t0, -48($fp)
        lw       $t1, -52($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -56($fp)
        # t34 = i
        lw       $t0, -8($fp)
        sw       $t0, -60($fp)
        # t35 = t33 - t34
        lw       $t0, -56($fp)
        lw       $t1, -60($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -64($fp)
        # t36 = t30 < t35
        lw       $t0, -44($fp)
        lw       $t1, -64($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -68($fp)
        # if t36 goto L8
        lw       $t0, -68($fp)
        bne      $t0, $zero, fn_ordenar.L8   # saltar si es verdadero
        # goto L9
        j        fn_ordenar.L9
fn_ordenar.L8:
        # t37 = j
        lw       $t0, -36($fp)
        sw       $t0, -72($fp)
        # t38 = datos[t37]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -72($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -76($fp)
        # t39 = j
        lw       $t0, -36($fp)
        sw       $t0, -80($fp)
        # t40 = 1
        li       $t0, 1
        sw       $t0, -84($fp)
        # t41 = t39 + t40
        lw       $t0, -80($fp)
        lw       $t1, -84($fp)
        add      $t2, $t0, $t1
        sw       $t2, -88($fp)
        # t42 = datos[t41]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -88($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -92($fp)
        # t43 = t38 > t42
        lw       $t0, -76($fp)
        lw       $t1, -92($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -96($fp)
        # if t43 goto L10
        lw       $t0, -96($fp)
        bne      $t0, $zero, fn_ordenar.L10  # saltar si es verdadero
        # goto L11
        j        fn_ordenar.L11
fn_ordenar.L10:
        # t44 = j
        lw       $t0, -36($fp)
        sw       $t0, -100($fp)
        # t45 = datos[t44]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -100($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -104($fp)
        # tmp = t45
        lw       $t0, -104($fp)
        sw       $t0, -4($fp)
        # t46 = j
        lw       $t0, -36($fp)
        sw       $t0, -108($fp)
        # t47 = j
        lw       $t0, -36($fp)
        sw       $t0, -112($fp)
        # t48 = 1
        li       $t0, 1
        sw       $t0, -116($fp)
        # t49 = t47 + t48
        lw       $t0, -112($fp)
        lw       $t1, -116($fp)
        add      $t2, $t0, $t1
        sw       $t2, -120($fp)
        # t50 = datos[t49]
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -120($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -124($fp)
        # datos[t46] = t50
        lw       $t0, -124($fp)
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -108($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t51 = j
        lw       $t0, -36($fp)
        sw       $t0, -128($fp)
        # t52 = 1
        li       $t0, 1
        sw       $t0, -132($fp)
        # t53 = t51 + t52
        lw       $t0, -128($fp)
        lw       $t1, -132($fp)
        add      $t2, $t0, $t1
        sw       $t2, -136($fp)
        # t54 = tmp
        lw       $t0, -4($fp)
        sw       $t0, -140($fp)
        # datos[t53] = t54
        lw       $t0, -140($fp)
        la       $t8, g_datos                # direccion base de datos
        lw       $t9, -136($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
fn_ordenar.L11:
fn_ordenar.L12:
        # t55 = j
        lw       $t0, -36($fp)
        sw       $t0, -144($fp)
        # t56 = t55 + 1
        lw       $t0, -144($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -148($fp)
        # j = t56
        lw       $t0, -148($fp)
        sw       $t0, -36($fp)
        # goto L7
        j        fn_ordenar.L7
fn_ordenar.L9:
        # t57 = i
        lw       $t0, -8($fp)
        sw       $t0, -152($fp)
        # t58 = t57 + 1
        lw       $t0, -152($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -156($fp)
        # i = t58
        lw       $t0, -156($fp)
        sw       $t0, -8($fp)
        # goto L4
        j        fn_ordenar.L4
fn_ordenar.L6:
        # t59 = 0
        li       $t0, 0
        sw       $t0, -160($fp)
        # return t59
        lw       $v0, -160($fp)
        j        fin.fn_ordenar              # salir de ordenar
fin.fn_ordenar:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int local(nivel)
# marco: 84 bytes de locales y temporales, nivel en 8($fp)
# ----------------------------------------------------------
fn_local:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -84               # reservar locales, arreglos y temporales
        # param_int nivel   (en 8($fp))
        # local_int propio[2]   (en -8($fp))
        # t60 = 10
        li       $t0, 10
        sw       $t0, -12($fp)
        # propio[0] = t60
        lw       $t0, -12($fp)
        addi     $t8, $fp, -8                # direccion base de propio
        sw       $t0, 0($t8)                 # guardar el elemento
        # t61 = 20
        li       $t0, 20
        sw       $t0, -16($fp)
        # propio[1] = t61
        lw       $t0, -16($fp)
        addi     $t8, $fp, -8                # direccion base de propio
        addi     $t8, $t8, 4                 # elemento 1
        sw       $t0, 0($t8)                 # guardar el elemento
        # t62 = 0
        li       $t0, 0
        sw       $t0, -20($fp)
        # t63 = 0
        li       $t0, 0
        sw       $t0, -24($fp)
        # t64 = propio[t63]
        addi     $t8, $fp, -8                # direccion base de propio
        lw       $t9, -24($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -28($fp)
        # t65 = nivel
        lw       $t0, 8($fp)
        sw       $t0, -32($fp)
        # t66 = t64 + t65
        lw       $t0, -28($fp)
        lw       $t1, -32($fp)
        add      $t2, $t0, $t1
        sw       $t2, -36($fp)
        # propio[t62] = t66
        lw       $t0, -36($fp)
        addi     $t8, $fp, -8                # direccion base de propio
        lw       $t9, -20($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t67 = nivel
        lw       $t0, 8($fp)
        sw       $t0, -40($fp)
        # t68 = 0
        li       $t0, 0
        sw       $t0, -44($fp)
        # t69 = t67 > t68
        lw       $t0, -40($fp)
        lw       $t1, -44($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -48($fp)
        # if t69 goto L13
        lw       $t0, -48($fp)
        bne      $t0, $zero, fn_local.L13    # saltar si es verdadero
        # goto L14
        j        fn_local.L14
fn_local.L13:
        # t70 = nivel
        lw       $t0, 8($fp)
        sw       $t0, -52($fp)
        # t71 = 1
        li       $t0, 1
        sw       $t0, -56($fp)
        # t72 = t70 - t71
        lw       $t0, -52($fp)
        lw       $t1, -56($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -60($fp)
        # param t72   (se mete en la pila al hacer el call)
        # t73 = call local, 1
        lw       $t0, -60($fp)
        addi     $sp, $sp, -4                # argumento 1 de local
        sw       $t0, 0($sp)
        jal      fn_local                    # llamar a local
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -64($fp)
fn_local.L14:
fn_local.L15:
        # t74 = 0
        li       $t0, 0
        sw       $t0, -68($fp)
        # t75 = propio[t74]
        addi     $t8, $fp, -8                # direccion base de propio
        lw       $t9, -68($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -72($fp)
        # t76 = 1
        li       $t0, 1
        sw       $t0, -76($fp)
        # t77 = propio[t76]
        addi     $t8, $fp, -8                # direccion base de propio
        lw       $t9, -76($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -80($fp)
        # t78 = t75 + t77
        lw       $t0, -72($fp)
        lw       $t1, -80($fp)
        add      $t2, $t0, $t1
        sw       $t2, -84($fp)
        # return t78
        lw       $v0, -84($fp)
        j        fin.fn_local                # salir de local
fin.fn_local:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

