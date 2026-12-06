# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m06_integral.txt
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
                         .align 2
g_tabla:                 .space 40      # int tabla[10]
g_promedioGlobal:        .float 0.0     # float promedioGlobal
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
# marco: 348 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -348              # reservar locales, arreglos y temporales
        # valores iniciales de las variables globales
        # t1 = "\n"
        la       $t0, str_1
        sw       $t0, -4($fp)
        # nl = t1
        lw       $t0, -4($fp)
        sw       $t0, g_nl
        # cuerpo del procedimiento principal
        # local_int r   (en -8($fp))
        # t69 = 1071
        li       $t0, 1071
        sw       $t0, -12($fp)
        # t70 = 462
        li       $t0, 462
        sw       $t0, -16($fp)
        # param t69   (se mete en la pila al hacer el call)
        # param t70   (se mete en la pila al hacer el call)
        # t71 = call mcd, 2
        lw       $t0, -12($fp)
        addi     $sp, $sp, -4                # argumento 1 de mcd
        sw       $t0, 0($sp)
        lw       $t0, -16($fp)
        addi     $sp, $sp, -4                # argumento 2 de mcd
        sw       $t0, 0($sp)
        jal      fn_mcd                      # llamar a mcd
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -20($fp)
        # r = t71
        lw       $t0, -20($fp)
        sw       $t0, -8($fp)
        # t72 = r
        lw       $t0, -8($fp)
        sw       $t0, -24($fp)
        # write t72
        lw       $a0, -24($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t73 = nl
        lw       $t0, g_nl
        sw       $t0, -28($fp)
        # write t73
        lw       $a0, -28($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float p   (en -32($fp))
        # t74 = 1.5
        li.s     $f4, 1.5
        s.s      $f4, -36($fp)
        # t75 = 4
        li       $t0, 4
        sw       $t0, -40($fp)
        # param t74   (se mete en la pila al hacer el call)
        # param t75   (se mete en la pila al hacer el call)
        # t76 = call potenciaF, 2
        l.s      $f4, -36($fp)
        addi     $sp, $sp, -4                # argumento 1 de potenciaF
        s.s      $f4, 0($sp)
        lw       $t0, -40($fp)
        addi     $sp, $sp, -4                # argumento 2 de potenciaF
        sw       $t0, 0($sp)
        jal      fn_potenciaF                # llamar a potenciaF
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        s.s      $f0, -44($fp)
        # p = t76
        l.s      $f4, -44($fp)
        s.s      $f4, -32($fp)
        # t77 = p
        l.s      $f4, -32($fp)
        s.s      $f4, -48($fp)
        # write t77
        l.s      $f12, -48($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t78 = nl
        lw       $t0, g_nl
        sw       $t0, -52($fp)
        # write t78
        lw       $a0, -52($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int i   (en -56($fp))
        # t79 = 0
        li       $t0, 0
        sw       $t0, -60($fp)
        # i = t79
        lw       $t0, -60($fp)
        sw       $t0, -56($fp)
main.L22:
        # t80 = i
        lw       $t0, -56($fp)
        sw       $t0, -64($fp)
        # t81 = 10
        li       $t0, 10
        sw       $t0, -68($fp)
        # t82 = t80 < t81
        lw       $t0, -64($fp)
        lw       $t1, -68($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -72($fp)
        # if t82 goto L23
        lw       $t0, -72($fp)
        bne      $t0, $zero, main.L23        # saltar si es verdadero
        # goto L24
        j        main.L24
main.L23:
        # t83 = i
        lw       $t0, -56($fp)
        sw       $t0, -76($fp)
        # t84 = i
        lw       $t0, -56($fp)
        sw       $t0, -80($fp)
        # t85 = 1
        li       $t0, 1
        sw       $t0, -84($fp)
        # t86 = t84 + t85
        lw       $t0, -80($fp)
        lw       $t1, -84($fp)
        add      $t2, $t0, $t1
        sw       $t2, -88($fp)
        # t87 = 2
        li       $t0, 2
        sw       $t0, -92($fp)
        # t88 = t86 ^ t87
        lw       $t1, -92($fp)
        lw       $t0, -88($fp)
        li       $t2, 1                      # resultado = 1
pot.1:
        blez     $t1, pot.1.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.1
pot.1.fin:
        sw       $t2, -96($fp)
        # tabla[t83] = t88
        lw       $t0, -96($fp)
        la       $t8, g_tabla                # direccion base de tabla
        lw       $t9, -76($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        sw       $t0, 0($t8)                 # guardar el elemento
        # t89 = i
        lw       $t0, -56($fp)
        sw       $t0, -100($fp)
        # t90 = t89 + 1
        lw       $t0, -100($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -104($fp)
        # i = t90
        lw       $t0, -104($fp)
        sw       $t0, -56($fp)
        # goto L22
        j        main.L22
main.L24:
        # t91 = 4
        li       $t0, 4
        sw       $t0, -108($fp)
        # param t91   (se mete en la pila al hacer el call)
        # t92 = call promedio, 1
        lw       $t0, -108($fp)
        addi     $sp, $sp, -4                # argumento 1 de promedio
        sw       $t0, 0($sp)
        jal      fn_promedio                 # llamar a promedio
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        s.s      $f0, -112($fp)
        # promedioGlobal = t92
        l.s      $f4, -112($fp)
        s.s      $f4, g_promedioGlobal
        # t93 = promedioGlobal
        l.s      $f4, g_promedioGlobal
        s.s      $f4, -116($fp)
        # write t93
        l.s      $f12, -116($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t94 = nl
        lw       $t0, g_nl
        sw       $t0, -120($fp)
        # write t94
        lw       $a0, -120($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t95 = 300
        li       $t0, 300
        sw       $t0, -124($fp)
        # param t95   (se mete en la pila al hacer el call)
        # t96 = call profundidad, 1
        lw       $t0, -124($fp)
        addi     $sp, $sp, -4                # argumento 1 de profundidad
        sw       $t0, 0($sp)
        jal      fn_profundidad              # llamar a profundidad
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -128($fp)
        # r = t96
        lw       $t0, -128($fp)
        sw       $t0, -8($fp)
        # t97 = r
        lw       $t0, -8($fp)
        sw       $t0, -132($fp)
        # write t97
        lw       $a0, -132($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t98 = nl
        lw       $t0, g_nl
        sw       $t0, -136($fp)
        # write t98
        lw       $a0, -136($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int n   (en -140($fp))
        # t99 = 0
        li       $t0, 0
        sw       $t0, -144($fp)
        # n = t99
        lw       $t0, -144($fp)
        sw       $t0, -140($fp)
main.L25:
        # t100 = n
        lw       $t0, -140($fp)
        sw       $t0, -148($fp)
        # t101 = 30
        li       $t0, 30
        sw       $t0, -152($fp)
        # t102 = t100 < t101
        lw       $t0, -148($fp)
        lw       $t1, -152($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -156($fp)
        # if t102 goto L26
        lw       $t0, -156($fp)
        bne      $t0, $zero, main.L26        # saltar si es verdadero
        # goto L27
        j        main.L27
main.L26:
        # t103 = n
        lw       $t0, -140($fp)
        sw       $t0, -160($fp)
        # param t103   (se mete en la pila al hacer el call)
        # t104 = call esPrimo, 1
        lw       $t0, -160($fp)
        addi     $sp, $sp, -4                # argumento 1 de esPrimo
        sw       $t0, 0($sp)
        jal      fn_esPrimo                  # llamar a esPrimo
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -164($fp)
        # if t104 goto L28
        lw       $t0, -164($fp)
        bne      $t0, $zero, main.L28        # saltar si es verdadero
        # goto L29
        j        main.L29
main.L28:
        # t105 = n
        lw       $t0, -140($fp)
        sw       $t0, -168($fp)
        # write t105
        lw       $a0, -168($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t106 = " "
        la       $t0, str_2
        sw       $t0, -172($fp)
        # write t106
        lw       $a0, -172($fp)
        li       $v0, 4                      # imprimir string
        syscall
main.L29:
main.L30:
        # t107 = n
        lw       $t0, -140($fp)
        sw       $t0, -176($fp)
        # t108 = t107 + 1
        lw       $t0, -176($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -180($fp)
        # n = t108
        lw       $t0, -180($fp)
        sw       $t0, -140($fp)
        # goto L25
        j        main.L25
main.L27:
        # t109 = nl
        lw       $t0, g_nl
        sw       $t0, -184($fp)
        # write t109
        lw       $a0, -184($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int conteo   (en -188($fp))
        # t110 = 0
        li       $t0, 0
        sw       $t0, -192($fp)
        # conteo = t110
        lw       $t0, -192($fp)
        sw       $t0, -188($fp)
        # local_int i   (en -56($fp))
        # t111 = 1
        li       $t0, 1
        sw       $t0, -196($fp)
        # i = t111
        lw       $t0, -196($fp)
        sw       $t0, -56($fp)
main.L31:
        # t112 = i
        lw       $t0, -56($fp)
        sw       $t0, -200($fp)
        # t113 = 4
        li       $t0, 4
        sw       $t0, -204($fp)
        # t114 = t112 <= t113
        lw       $t0, -200($fp)
        lw       $t1, -204($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -208($fp)
        # if t114 goto L32
        lw       $t0, -208($fp)
        bne      $t0, $zero, main.L32        # saltar si es verdadero
        # goto L33
        j        main.L33
main.L32:
        # local_int j   (en -212($fp))
        # t115 = i
        lw       $t0, -56($fp)
        sw       $t0, -216($fp)
        # j = t115
        lw       $t0, -216($fp)
        sw       $t0, -212($fp)
main.L34:
        # t116 = j
        lw       $t0, -212($fp)
        sw       $t0, -220($fp)
        # t117 = 0
        li       $t0, 0
        sw       $t0, -224($fp)
        # t118 = t116 > t117
        lw       $t0, -220($fp)
        lw       $t1, -224($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -228($fp)
        # if t118 goto L35
        lw       $t0, -228($fp)
        bne      $t0, $zero, main.L35        # saltar si es verdadero
        # goto L36
        j        main.L36
main.L35:
        # t119 = j
        lw       $t0, -212($fp)
        sw       $t0, -232($fp)
        # t120 = 2
        li       $t0, 2
        sw       $t0, -236($fp)
        # t121 = t119 % t120
        lw       $t0, -232($fp)
        lw       $t1, -236($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -240($fp)
        # t122 = 0
        li       $t0, 0
        sw       $t0, -244($fp)
        # t123 = t121 == t122
        lw       $t0, -240($fp)
        lw       $t1, -244($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -248($fp)
        # if t123 goto L37
        lw       $t0, -248($fp)
        bne      $t0, $zero, main.L37        # saltar si es verdadero
        # goto L38
        j        main.L38
main.L37:
        # t124 = conteo
        lw       $t0, -188($fp)
        sw       $t0, -252($fp)
        # t125 = 10
        li       $t0, 10
        sw       $t0, -256($fp)
        # t126 = t124 + t125
        lw       $t0, -252($fp)
        lw       $t1, -256($fp)
        add      $t2, $t0, $t1
        sw       $t2, -260($fp)
        # conteo = t126
        lw       $t0, -260($fp)
        sw       $t0, -188($fp)
        # goto L39
        j        main.L39
main.L38:
        # t127 = j
        lw       $t0, -212($fp)
        sw       $t0, -264($fp)
        # t128 = 3
        li       $t0, 3
        sw       $t0, -268($fp)
        # t129 = t127 == t128
        lw       $t0, -264($fp)
        lw       $t1, -268($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -272($fp)
        # if t129 goto L40
        lw       $t0, -272($fp)
        bne      $t0, $zero, main.L40        # saltar si es verdadero
        # goto L41
        j        main.L41
main.L40:
        # t130 = conteo
        lw       $t0, -188($fp)
        sw       $t0, -276($fp)
        # t131 = 100
        li       $t0, 100
        sw       $t0, -280($fp)
        # t132 = t130 + t131
        lw       $t0, -276($fp)
        lw       $t1, -280($fp)
        add      $t2, $t0, $t1
        sw       $t2, -284($fp)
        # conteo = t132
        lw       $t0, -284($fp)
        sw       $t0, -188($fp)
        # goto L39
        j        main.L39
main.L41:
        # t133 = conteo
        lw       $t0, -188($fp)
        sw       $t0, -288($fp)
        # t134 = t133 + 1
        lw       $t0, -288($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -292($fp)
        # conteo = t134
        lw       $t0, -292($fp)
        sw       $t0, -188($fp)
main.L39:
        # t135 = j
        lw       $t0, -212($fp)
        sw       $t0, -296($fp)
        # t136 = t135 - 1
        lw       $t0, -296($fp)
        li       $t1, 1
        sub      $t2, $t0, $t1
        sw       $t2, -300($fp)
        # j = t136
        lw       $t0, -300($fp)
        sw       $t0, -212($fp)
        # goto L34
        j        main.L34
main.L36:
        # t137 = i
        lw       $t0, -56($fp)
        sw       $t0, -304($fp)
        # t138 = t137 + 1
        lw       $t0, -304($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -308($fp)
        # i = t138
        lw       $t0, -308($fp)
        sw       $t0, -56($fp)
        # goto L31
        j        main.L31
main.L33:
        # t139 = conteo
        lw       $t0, -188($fp)
        sw       $t0, -312($fp)
        # write t139
        lw       $a0, -312($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t140 = nl
        lw       $t0, g_nl
        sw       $t0, -316($fp)
        # write t140
        lw       $a0, -316($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_boolean mayor   (en -320($fp))
        # t141 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -324($fp)
        # t142 = 10
        li       $t0, 10
        sw       $t0, -328($fp)
        # param t141   (se mete en la pila al hacer el call)
        # param t142   (se mete en la pila al hacer el call)
        # t143 = call potenciaF, 2
        l.s      $f4, -324($fp)
        addi     $sp, $sp, -4                # argumento 1 de potenciaF
        s.s      $f4, 0($sp)
        lw       $t0, -328($fp)
        addi     $sp, $sp, -4                # argumento 2 de potenciaF
        sw       $t0, 0($sp)
        jal      fn_potenciaF                # llamar a potenciaF
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        s.s      $f0, -332($fp)
        # t144 = 1000.0
        li.s     $f4, 1000.0
        s.s      $f4, -336($fp)
        # t145 = t143 > t144
        l.s      $f4, -332($fp)
        l.s      $f6, -336($fp)
        c.lt.s   $f6, $f4                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.2                       # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.2:
        sw       $t2, -340($fp)
        # mayor = t145
        lw       $t0, -340($fp)
        sw       $t0, -320($fp)
        # t146 = mayor
        lw       $t0, -320($fp)
        sw       $t0, -344($fp)
        # write t146
        lw       $t0, -344($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.3
        la       $a0, str_true
bool.3:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t147 = nl
        lw       $t0, g_nl
        sw       $t0, -348($fp)
        # write t147
        lw       $a0, -348($fp)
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
# int mcd(a, b)
# marco: 36 bytes de locales y temporales, a en 12($fp), b en 8($fp)
# ----------------------------------------------------------
fn_mcd:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -36               # reservar locales, arreglos y temporales
        # param_int a   (en 12($fp))
        # param_int b   (en 8($fp))
        # t2 = b
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t3 = 0
        li       $t0, 0
        sw       $t0, -8($fp)
        # t4 = t2 == t3
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t4 goto L1
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_mcd.L1       # saltar si es verdadero
        # goto L2
        j        fn_mcd.L2
fn_mcd.L1:
        # t5 = a
        lw       $t0, 12($fp)
        sw       $t0, -16($fp)
        # return t5
        lw       $v0, -16($fp)
        j        fin.fn_mcd                  # salir de mcd
fn_mcd.L2:
fn_mcd.L3:
        # t6 = b
        lw       $t0, 8($fp)
        sw       $t0, -20($fp)
        # t7 = a
        lw       $t0, 12($fp)
        sw       $t0, -24($fp)
        # t8 = b
        lw       $t0, 8($fp)
        sw       $t0, -28($fp)
        # t9 = t7 % t8
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -32($fp)
        # param t6   (se mete en la pila al hacer el call)
        # param t9   (se mete en la pila al hacer el call)
        # t10 = call mcd, 2
        lw       $t0, -20($fp)
        addi     $sp, $sp, -4                # argumento 1 de mcd
        sw       $t0, 0($sp)
        lw       $t0, -32($fp)
        addi     $sp, $sp, -4                # argumento 2 de mcd
        sw       $t0, 0($sp)
        jal      fn_mcd                      # llamar a mcd
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -36($fp)
        # return t10
        lw       $v0, -36($fp)
        j        fin.fn_mcd                  # salir de mcd
fin.fn_mcd:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# float potenciaF(base, exp)
# marco: 44 bytes de locales y temporales, base en 12($fp), exp en 8($fp)
# ----------------------------------------------------------
fn_potenciaF:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -44               # reservar locales, arreglos y temporales
        # param_float base   (en 12($fp))
        # param_int exp   (en 8($fp))
        # local_float r   (en -4($fp))
        # t11 = 1.0
        li.s     $f4, 1.0
        s.s      $f4, -8($fp)
        # r = t11
        l.s      $f4, -8($fp)
        s.s      $f4, -4($fp)
fn_potenciaF.L4:
        # t12 = exp
        lw       $t0, 8($fp)
        sw       $t0, -12($fp)
        # t13 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # t14 = t12 > t13
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # if t14 goto L5
        lw       $t0, -20($fp)
        bne      $t0, $zero, fn_potenciaF.L5 # saltar si es verdadero
        # goto L6
        j        fn_potenciaF.L6
fn_potenciaF.L5:
        # t15 = r
        l.s      $f4, -4($fp)
        s.s      $f4, -24($fp)
        # t16 = base
        l.s      $f4, 12($fp)
        s.s      $f4, -28($fp)
        # t17 = t15 * t16
        l.s      $f4, -24($fp)
        l.s      $f6, -28($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -32($fp)
        # r = t17
        l.s      $f4, -32($fp)
        s.s      $f4, -4($fp)
        # t18 = exp
        lw       $t0, 8($fp)
        sw       $t0, -36($fp)
        # t19 = t18 - 1
        lw       $t0, -36($fp)
        li       $t1, 1
        sub      $t2, $t0, $t1
        sw       $t2, -40($fp)
        # exp = t19
        lw       $t0, -40($fp)
        sw       $t0, 8($fp)
        # goto L4
        j        fn_potenciaF.L4
fn_potenciaF.L6:
        # t20 = r
        l.s      $f4, -4($fp)
        s.s      $f4, -44($fp)
        # return t20
        l.s      $f0, -44($fp)
        j        fin.fn_potenciaF            # salir de potenciaF
fin.fn_potenciaF:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# float promedio(n)
# marco: 72 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_promedio:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -72               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # local_int s   (en -4($fp))
        # t21 = 0
        li       $t0, 0
        sw       $t0, -8($fp)
        # s = t21
        lw       $t0, -8($fp)
        sw       $t0, -4($fp)
        # local_int i   (en -12($fp))
        # t22 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # i = t22
        lw       $t0, -16($fp)
        sw       $t0, -12($fp)
fn_promedio.L7:
        # t23 = i
        lw       $t0, -12($fp)
        sw       $t0, -20($fp)
        # t24 = n
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t25 = t23 < t24
        lw       $t0, -20($fp)
        lw       $t1, -24($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -28($fp)
        # if t25 goto L8
        lw       $t0, -28($fp)
        bne      $t0, $zero, fn_promedio.L8  # saltar si es verdadero
        # goto L9
        j        fn_promedio.L9
fn_promedio.L8:
        # t26 = s
        lw       $t0, -4($fp)
        sw       $t0, -32($fp)
        # t27 = i
        lw       $t0, -12($fp)
        sw       $t0, -36($fp)
        # t28 = tabla[t27]
        la       $t8, g_tabla                # direccion base de tabla
        lw       $t9, -36($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -40($fp)
        # t29 = t26 + t28
        lw       $t0, -32($fp)
        lw       $t1, -40($fp)
        add      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # s = t29
        lw       $t0, -44($fp)
        sw       $t0, -4($fp)
        # t30 = i
        lw       $t0, -12($fp)
        sw       $t0, -48($fp)
        # t31 = t30 + 1
        lw       $t0, -48($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -52($fp)
        # i = t31
        lw       $t0, -52($fp)
        sw       $t0, -12($fp)
        # goto L7
        j        fn_promedio.L7
fn_promedio.L9:
        # t32 = s
        lw       $t0, -4($fp)
        sw       $t0, -56($fp)
        # t33 = (float) t32
        lw       $v1, -56($fp)               # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -60($fp)
        # t34 = n
        lw       $t0, 8($fp)
        sw       $t0, -64($fp)
        # t35 = (float) t34
        lw       $v1, -64($fp)               # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -68($fp)
        # t36 = t33 / t35
        l.s      $f4, -60($fp)
        l.s      $f6, -68($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -72($fp)
        # return t36
        l.s      $f0, -72($fp)
        j        fin.fn_promedio             # salir de promedio
fin.fn_promedio:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int profundidad(n)
# marco: 40 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_profundidad:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -40               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # t37 = n
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t38 = 0
        li       $t0, 0
        sw       $t0, -8($fp)
        # t39 = t37 == t38
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t39 goto L10
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_profundidad.L10 # saltar si es verdadero
        # goto L11
        j        fn_profundidad.L11
fn_profundidad.L10:
        # t40 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # return t40
        lw       $v0, -16($fp)
        j        fin.fn_profundidad          # salir de profundidad
fn_profundidad.L11:
fn_profundidad.L12:
        # t41 = 1
        li       $t0, 1
        sw       $t0, -20($fp)
        # t42 = n
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t43 = 1
        li       $t0, 1
        sw       $t0, -28($fp)
        # t44 = t42 - t43
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -32($fp)
        # param t44   (se mete en la pila al hacer el call)
        # t45 = call profundidad, 1
        lw       $t0, -32($fp)
        addi     $sp, $sp, -4                # argumento 1 de profundidad
        sw       $t0, 0($sp)
        jal      fn_profundidad              # llamar a profundidad
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -36($fp)
        # t46 = t41 + t45
        lw       $t0, -20($fp)
        lw       $t1, -36($fp)
        add      $t2, $t0, $t1
        sw       $t2, -40($fp)
        # return t46
        lw       $v0, -40($fp)
        j        fin.fn_profundidad          # salir de profundidad
fin.fn_profundidad:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# boolean esPrimo(n)
# marco: 96 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_esPrimo:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -96               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # t47 = n
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t48 = 2
        li       $t0, 2
        sw       $t0, -8($fp)
        # t49 = t47 < t48
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t49 goto L13
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_esPrimo.L13  # saltar si es verdadero
        # goto L14
        j        fn_esPrimo.L14
fn_esPrimo.L13:
        # t50 = false
        li       $t0, 0
        sw       $t0, -16($fp)
        # return t50
        lw       $v0, -16($fp)
        j        fin.fn_esPrimo              # salir de esPrimo
fn_esPrimo.L14:
fn_esPrimo.L15:
        # local_int d   (en -20($fp))
        # t51 = 2
        li       $t0, 2
        sw       $t0, -24($fp)
        # d = t51
        lw       $t0, -24($fp)
        sw       $t0, -20($fp)
        # local_boolean primo   (en -28($fp))
        # t52 = true
        li       $t0, 1
        sw       $t0, -32($fp)
        # primo = t52
        lw       $t0, -32($fp)
        sw       $t0, -28($fp)
fn_esPrimo.L16:
        # t53 = d
        lw       $t0, -20($fp)
        sw       $t0, -36($fp)
        # t54 = d
        lw       $t0, -20($fp)
        sw       $t0, -40($fp)
        # t55 = t53 * t54
        lw       $t0, -36($fp)
        lw       $t1, -40($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # t56 = n
        lw       $t0, 8($fp)
        sw       $t0, -48($fp)
        # t57 = t55 <= t56
        lw       $t0, -44($fp)
        lw       $t1, -48($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -52($fp)
        # t58 = primo
        lw       $t0, -28($fp)
        sw       $t0, -56($fp)
        # t59 = t57 && t58
        lw       $t0, -52($fp)
        lw       $t1, -56($fp)
        and      $t2, $t0, $t1               # y logico
        sw       $t2, -60($fp)
        # if t59 goto L17
        lw       $t0, -60($fp)
        bne      $t0, $zero, fn_esPrimo.L17  # saltar si es verdadero
        # goto L18
        j        fn_esPrimo.L18
fn_esPrimo.L17:
        # t60 = n
        lw       $t0, 8($fp)
        sw       $t0, -64($fp)
        # t61 = d
        lw       $t0, -20($fp)
        sw       $t0, -68($fp)
        # t62 = t60 % t61
        lw       $t0, -64($fp)
        lw       $t1, -68($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -72($fp)
        # t63 = 0
        li       $t0, 0
        sw       $t0, -76($fp)
        # t64 = t62 == t63
        lw       $t0, -72($fp)
        lw       $t1, -76($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -80($fp)
        # if t64 goto L19
        lw       $t0, -80($fp)
        bne      $t0, $zero, fn_esPrimo.L19  # saltar si es verdadero
        # goto L20
        j        fn_esPrimo.L20
fn_esPrimo.L19:
        # t65 = false
        li       $t0, 0
        sw       $t0, -84($fp)
        # primo = t65
        lw       $t0, -84($fp)
        sw       $t0, -28($fp)
fn_esPrimo.L20:
fn_esPrimo.L21:
        # t66 = d
        lw       $t0, -20($fp)
        sw       $t0, -88($fp)
        # t67 = t66 + 1
        lw       $t0, -88($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -92($fp)
        # d = t67
        lw       $t0, -92($fp)
        sw       $t0, -20($fp)
        # goto L16
        j        fn_esPrimo.L16
fn_esPrimo.L18:
        # t68 = primo
        lw       $t0, -28($fp)
        sw       $t0, -96($fp)
        # return t68
        lw       $v0, -96($fp)
        j        fin.fn_esPrimo              # salir de esPrimo
fin.fn_esPrimo:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

