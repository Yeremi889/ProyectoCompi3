# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m01_aritmetica.txt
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
# void principal()   procedimiento principal
# marco: 744 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -744              # reservar locales, arreglos y temporales
        # local_int a   (en -4($fp))
        # t1 = 17
        li       $t0, 17
        sw       $t0, -8($fp)
        # a = t1
        lw       $t0, -8($fp)
        sw       $t0, -4($fp)
        # local_int b   (en -12($fp))
        # t2 = 5
        li       $t0, 5
        sw       $t0, -16($fp)
        # b = t2
        lw       $t0, -16($fp)
        sw       $t0, -12($fp)
        # local_int r   (en -20($fp))
        # local_float x   (en -24($fp))
        # local_string nl   (en -28($fp))
        # t3 = "\n"
        la       $t0, str_1
        sw       $t0, -32($fp)
        # nl = t3
        lw       $t0, -32($fp)
        sw       $t0, -28($fp)
        # t4 = a
        lw       $t0, -4($fp)
        sw       $t0, -36($fp)
        # t5 = b
        lw       $t0, -12($fp)
        sw       $t0, -40($fp)
        # t6 = t4 + t5
        lw       $t0, -36($fp)
        lw       $t1, -40($fp)
        add      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # r = t6
        lw       $t0, -44($fp)
        sw       $t0, -20($fp)
        # t7 = r
        lw       $t0, -20($fp)
        sw       $t0, -48($fp)
        # write t7
        lw       $a0, -48($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t8 = nl
        lw       $t0, -28($fp)
        sw       $t0, -52($fp)
        # write t8
        lw       $a0, -52($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t9 = a
        lw       $t0, -4($fp)
        sw       $t0, -56($fp)
        # t10 = b
        lw       $t0, -12($fp)
        sw       $t0, -60($fp)
        # t11 = t9 - t10
        lw       $t0, -56($fp)
        lw       $t1, -60($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -64($fp)
        # r = t11
        lw       $t0, -64($fp)
        sw       $t0, -20($fp)
        # t12 = r
        lw       $t0, -20($fp)
        sw       $t0, -68($fp)
        # write t12
        lw       $a0, -68($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t13 = nl
        lw       $t0, -28($fp)
        sw       $t0, -72($fp)
        # write t13
        lw       $a0, -72($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t14 = a
        lw       $t0, -4($fp)
        sw       $t0, -76($fp)
        # t15 = b
        lw       $t0, -12($fp)
        sw       $t0, -80($fp)
        # t16 = t14 * t15
        lw       $t0, -76($fp)
        lw       $t1, -80($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -84($fp)
        # r = t16
        lw       $t0, -84($fp)
        sw       $t0, -20($fp)
        # t17 = r
        lw       $t0, -20($fp)
        sw       $t0, -88($fp)
        # write t17
        lw       $a0, -88($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t18 = nl
        lw       $t0, -28($fp)
        sw       $t0, -92($fp)
        # write t18
        lw       $a0, -92($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t19 = a
        lw       $t0, -4($fp)
        sw       $t0, -96($fp)
        # t20 = b
        lw       $t0, -12($fp)
        sw       $t0, -100($fp)
        # t21 = t19 // t20
        lw       $t0, -96($fp)
        lw       $t1, -100($fp)
        div      $t0, $t1                    # division entera
        mflo     $t2                         # cociente (lo)
        sw       $t2, -104($fp)
        # r = t21
        lw       $t0, -104($fp)
        sw       $t0, -20($fp)
        # t22 = r
        lw       $t0, -20($fp)
        sw       $t0, -108($fp)
        # write t22
        lw       $a0, -108($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t23 = nl
        lw       $t0, -28($fp)
        sw       $t0, -112($fp)
        # write t23
        lw       $a0, -112($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t24 = a
        lw       $t0, -4($fp)
        sw       $t0, -116($fp)
        # t25 = b
        lw       $t0, -12($fp)
        sw       $t0, -120($fp)
        # t26 = t24 % t25
        lw       $t0, -116($fp)
        lw       $t1, -120($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -124($fp)
        # r = t26
        lw       $t0, -124($fp)
        sw       $t0, -20($fp)
        # t27 = r
        lw       $t0, -20($fp)
        sw       $t0, -128($fp)
        # write t27
        lw       $a0, -128($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t28 = nl
        lw       $t0, -28($fp)
        sw       $t0, -132($fp)
        # write t28
        lw       $a0, -132($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t29 = b
        lw       $t0, -12($fp)
        sw       $t0, -136($fp)
        # t30 = 3
        li       $t0, 3
        sw       $t0, -140($fp)
        # t31 = t29 ^ t30
        lw       $t1, -140($fp)
        lw       $t0, -136($fp)
        li       $t2, 1                      # resultado = 1
pot.1:
        blez     $t1, pot.1.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.1
pot.1.fin:
        sw       $t2, -144($fp)
        # r = t31
        lw       $t0, -144($fp)
        sw       $t0, -20($fp)
        # t32 = r
        lw       $t0, -20($fp)
        sw       $t0, -148($fp)
        # write t32
        lw       $a0, -148($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t33 = nl
        lw       $t0, -28($fp)
        sw       $t0, -152($fp)
        # write t33
        lw       $a0, -152($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t34 = a
        lw       $t0, -4($fp)
        sw       $t0, -156($fp)
        # t35 = (float) t34
        lw       $v1, -156($fp)              # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -160($fp)
        # t36 = b
        lw       $t0, -12($fp)
        sw       $t0, -164($fp)
        # t37 = (float) t36
        lw       $v1, -164($fp)              # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -168($fp)
        # t38 = t35 / t37
        l.s      $f4, -160($fp)
        l.s      $f6, -168($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -172($fp)
        # x = t38
        l.s      $f4, -172($fp)
        s.s      $f4, -24($fp)
        # t39 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -176($fp)
        # write t39
        l.s      $f12, -176($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t40 = nl
        lw       $t0, -28($fp)
        sw       $t0, -180($fp)
        # write t40
        lw       $a0, -180($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t41 = 7
        li       $t0, 7
        sw       $t0, -184($fp)
        # t42 = (float) t41
        lw       $v1, -184($fp)              # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -188($fp)
        # t43 = 2
        li       $t0, 2
        sw       $t0, -192($fp)
        # t44 = (float) t43
        lw       $v1, -192($fp)              # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -196($fp)
        # t45 = t42 / t44
        l.s      $f4, -188($fp)
        l.s      $f6, -196($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -200($fp)
        # x = t45
        l.s      $f4, -200($fp)
        s.s      $f4, -24($fp)
        # t46 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -204($fp)
        # write t46
        l.s      $f12, -204($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t47 = nl
        lw       $t0, -28($fp)
        sw       $t0, -208($fp)
        # write t47
        lw       $a0, -208($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t48 = 2
        li       $t0, 2
        sw       $t0, -212($fp)
        # t49 = 3
        li       $t0, 3
        sw       $t0, -216($fp)
        # t50 = t48 + t49
        lw       $t0, -212($fp)
        lw       $t1, -216($fp)
        add      $t2, $t0, $t1
        sw       $t2, -220($fp)
        # t51 = 4
        li       $t0, 4
        sw       $t0, -224($fp)
        # t52 = t50 * t51
        lw       $t0, -220($fp)
        lw       $t1, -224($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -228($fp)
        # r = t52
        lw       $t0, -228($fp)
        sw       $t0, -20($fp)
        # t53 = r
        lw       $t0, -20($fp)
        sw       $t0, -232($fp)
        # write t53
        lw       $a0, -232($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t54 = nl
        lw       $t0, -28($fp)
        sw       $t0, -236($fp)
        # write t54
        lw       $a0, -236($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t55 = 10
        li       $t0, 10
        sw       $t0, -240($fp)
        # t56 = 4
        li       $t0, 4
        sw       $t0, -244($fp)
        # t57 = t55 - t56
        lw       $t0, -240($fp)
        lw       $t1, -244($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -248($fp)
        # t58 = 2
        li       $t0, 2
        sw       $t0, -252($fp)
        # t59 = t57 // t58
        lw       $t0, -248($fp)
        lw       $t1, -252($fp)
        div      $t0, $t1                    # division entera
        mflo     $t2                         # cociente (lo)
        sw       $t2, -256($fp)
        # r = t59
        lw       $t0, -256($fp)
        sw       $t0, -20($fp)
        # t60 = r
        lw       $t0, -20($fp)
        sw       $t0, -260($fp)
        # write t60
        lw       $a0, -260($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t61 = nl
        lw       $t0, -28($fp)
        sw       $t0, -264($fp)
        # write t61
        lw       $a0, -264($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t62 = 2
        li       $t0, 2
        sw       $t0, -268($fp)
        # t63 = 3
        li       $t0, 3
        sw       $t0, -272($fp)
        # t64 = t62 * t63
        lw       $t0, -268($fp)
        lw       $t1, -272($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -276($fp)
        # t65 = 4
        li       $t0, 4
        sw       $t0, -280($fp)
        # t66 = t64 % t65
        lw       $t0, -276($fp)
        lw       $t1, -280($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -284($fp)
        # r = t66
        lw       $t0, -284($fp)
        sw       $t0, -20($fp)
        # t67 = r
        lw       $t0, -20($fp)
        sw       $t0, -288($fp)
        # write t67
        lw       $a0, -288($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t68 = nl
        lw       $t0, -28($fp)
        sw       $t0, -292($fp)
        # write t68
        lw       $a0, -292($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t69 = 20
        li       $t0, 20
        sw       $t0, -296($fp)
        # t70 = 7
        li       $t0, 7
        sw       $t0, -300($fp)
        # t71 = 1
        li       $t0, 1
        sw       $t0, -304($fp)
        # t72 = t70 + t71
        lw       $t0, -300($fp)
        lw       $t1, -304($fp)
        add      $t2, $t0, $t1
        sw       $t2, -308($fp)
        # t73 = t69 % t72
        lw       $t0, -296($fp)
        lw       $t1, -308($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -312($fp)
        # r = t73
        lw       $t0, -312($fp)
        sw       $t0, -20($fp)
        # t74 = r
        lw       $t0, -20($fp)
        sw       $t0, -316($fp)
        # write t74
        lw       $a0, -316($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t75 = nl
        lw       $t0, -28($fp)
        sw       $t0, -320($fp)
        # write t75
        lw       $a0, -320($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t76 = 2
        li       $t0, 2
        sw       $t0, -324($fp)
        # t77 = 3
        li       $t0, 3
        sw       $t0, -328($fp)
        # t78 = 2
        li       $t0, 2
        sw       $t0, -332($fp)
        # t79 = t77 ^ t78
        lw       $t1, -332($fp)
        lw       $t0, -328($fp)
        li       $t2, 1                      # resultado = 1
pot.2:
        blez     $t1, pot.2.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.2
pot.2.fin:
        sw       $t2, -336($fp)
        # t80 = t76 ^ t79
        lw       $t1, -336($fp)
        lw       $t0, -324($fp)
        li       $t2, 1                      # resultado = 1
pot.3:
        blez     $t1, pot.3.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.3
pot.3.fin:
        sw       $t2, -340($fp)
        # r = t80
        lw       $t0, -340($fp)
        sw       $t0, -20($fp)
        # t81 = r
        lw       $t0, -20($fp)
        sw       $t0, -344($fp)
        # write t81
        lw       $a0, -344($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t82 = nl
        lw       $t0, -28($fp)
        sw       $t0, -348($fp)
        # write t82
        lw       $a0, -348($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t83 = 2
        li       $t0, 2
        sw       $t0, -352($fp)
        # t84 = 3
        li       $t0, 3
        sw       $t0, -356($fp)
        # t85 = 2
        li       $t0, 2
        sw       $t0, -360($fp)
        # t86 = t84 ^ t85
        lw       $t1, -360($fp)
        lw       $t0, -356($fp)
        li       $t2, 1                      # resultado = 1
pot.4:
        blez     $t1, pot.4.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.4
pot.4.fin:
        sw       $t2, -364($fp)
        # t87 = t83 + t86
        lw       $t0, -352($fp)
        lw       $t1, -364($fp)
        add      $t2, $t0, $t1
        sw       $t2, -368($fp)
        # r = t87
        lw       $t0, -368($fp)
        sw       $t0, -20($fp)
        # t88 = r
        lw       $t0, -20($fp)
        sw       $t0, -372($fp)
        # write t88
        lw       $a0, -372($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t89 = nl
        lw       $t0, -28($fp)
        sw       $t0, -376($fp)
        # write t89
        lw       $a0, -376($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t90 = 100
        li       $t0, 100
        sw       $t0, -380($fp)
        # t91 = 3
        li       $t0, 3
        sw       $t0, -384($fp)
        # t92 = 2
        li       $t0, 2
        sw       $t0, -388($fp)
        # t93 = t91 + t92
        lw       $t0, -384($fp)
        lw       $t1, -388($fp)
        add      $t2, $t0, $t1
        sw       $t2, -392($fp)
        # t94 = t90 // t93
        lw       $t0, -380($fp)
        lw       $t1, -392($fp)
        div      $t0, $t1                    # division entera
        mflo     $t2                         # cociente (lo)
        sw       $t2, -396($fp)
        # r = t94
        lw       $t0, -396($fp)
        sw       $t0, -20($fp)
        # t95 = r
        lw       $t0, -20($fp)
        sw       $t0, -400($fp)
        # write t95
        lw       $a0, -400($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t96 = nl
        lw       $t0, -28($fp)
        sw       $t0, -404($fp)
        # write t96
        lw       $a0, -404($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t97 = -3
        li       $t0, -3
        sw       $t0, -408($fp)
        # t98 = 5
        li       $t0, 5
        sw       $t0, -412($fp)
        # t99 = t97 + t98
        lw       $t0, -408($fp)
        lw       $t1, -412($fp)
        add      $t2, $t0, $t1
        sw       $t2, -416($fp)
        # r = t99
        lw       $t0, -416($fp)
        sw       $t0, -20($fp)
        # t100 = r
        lw       $t0, -20($fp)
        sw       $t0, -420($fp)
        # write t100
        lw       $a0, -420($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t101 = nl
        lw       $t0, -28($fp)
        sw       $t0, -424($fp)
        # write t101
        lw       $a0, -424($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t102 = a
        lw       $t0, -4($fp)
        sw       $t0, -428($fp)
        # t103 = -5
        li       $t0, -5
        sw       $t0, -432($fp)
        # t104 = t102 - t103
        lw       $t0, -428($fp)
        lw       $t1, -432($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -436($fp)
        # r = t104
        lw       $t0, -436($fp)
        sw       $t0, -20($fp)
        # t105 = r
        lw       $t0, -20($fp)
        sw       $t0, -440($fp)
        # write t105
        lw       $a0, -440($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t106 = nl
        lw       $t0, -28($fp)
        sw       $t0, -444($fp)
        # write t106
        lw       $a0, -444($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t107 = 2
        li       $t0, 2
        sw       $t0, -448($fp)
        # t108 = 0
        li       $t0, 0
        sw       $t0, -452($fp)
        # t109 = t107 ^ t108
        lw       $t1, -452($fp)
        lw       $t0, -448($fp)
        li       $t2, 1                      # resultado = 1
pot.5:
        blez     $t1, pot.5.fin              # termina cuando el exponente llega a 0
        mul      $t2, $t2, $t0               # resultado = resultado * base
        addi     $t1, $t1, -1                # exponente - 1
        j        pot.5
pot.5.fin:
        sw       $t2, -456($fp)
        # r = t109
        lw       $t0, -456($fp)
        sw       $t0, -20($fp)
        # t110 = r
        lw       $t0, -20($fp)
        sw       $t0, -460($fp)
        # write t110
        lw       $a0, -460($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t111 = nl
        lw       $t0, -28($fp)
        sw       $t0, -464($fp)
        # write t111
        lw       $a0, -464($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int n   (en -468($fp))
        # t112 = -7
        li       $t0, -7
        sw       $t0, -472($fp)
        # n = t112
        lw       $t0, -472($fp)
        sw       $t0, -468($fp)
        # t113 = n
        lw       $t0, -468($fp)
        sw       $t0, -476($fp)
        # t114 = 2
        li       $t0, 2
        sw       $t0, -480($fp)
        # t115 = t113 // t114
        lw       $t0, -476($fp)
        lw       $t1, -480($fp)
        div      $t0, $t1                    # division entera
        mflo     $t2                         # cociente (lo)
        sw       $t2, -484($fp)
        # r = t115
        lw       $t0, -484($fp)
        sw       $t0, -20($fp)
        # t116 = r
        lw       $t0, -20($fp)
        sw       $t0, -488($fp)
        # write t116
        lw       $a0, -488($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t117 = nl
        lw       $t0, -28($fp)
        sw       $t0, -492($fp)
        # write t117
        lw       $a0, -492($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t118 = n
        lw       $t0, -468($fp)
        sw       $t0, -496($fp)
        # t119 = 2
        li       $t0, 2
        sw       $t0, -500($fp)
        # t120 = t118 % t119
        lw       $t0, -496($fp)
        lw       $t1, -500($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -504($fp)
        # r = t120
        lw       $t0, -504($fp)
        sw       $t0, -20($fp)
        # t121 = r
        lw       $t0, -20($fp)
        sw       $t0, -508($fp)
        # write t121
        lw       $a0, -508($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t122 = nl
        lw       $t0, -28($fp)
        sw       $t0, -512($fp)
        # write t122
        lw       $a0, -512($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float f   (en -516($fp))
        # t123 = 2.5
        li.s     $f4, 2.5
        s.s      $f4, -520($fp)
        # f = t123
        l.s      $f4, -520($fp)
        s.s      $f4, -516($fp)
        # local_float g   (en -524($fp))
        # t124 = 4.0
        li.s     $f4, 4.0
        s.s      $f4, -528($fp)
        # g = t124
        l.s      $f4, -528($fp)
        s.s      $f4, -524($fp)
        # t125 = f
        l.s      $f4, -516($fp)
        s.s      $f4, -532($fp)
        # t126 = g
        l.s      $f4, -524($fp)
        s.s      $f4, -536($fp)
        # t127 = t125 + t126
        l.s      $f4, -532($fp)
        l.s      $f6, -536($fp)
        add.s    $f8, $f4, $f6
        s.s      $f8, -540($fp)
        # x = t127
        l.s      $f4, -540($fp)
        s.s      $f4, -24($fp)
        # t128 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -544($fp)
        # write t128
        l.s      $f12, -544($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t129 = nl
        lw       $t0, -28($fp)
        sw       $t0, -548($fp)
        # write t129
        lw       $a0, -548($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t130 = f
        l.s      $f4, -516($fp)
        s.s      $f4, -552($fp)
        # t131 = g
        l.s      $f4, -524($fp)
        s.s      $f4, -556($fp)
        # t132 = t130 - t131
        l.s      $f4, -552($fp)
        l.s      $f6, -556($fp)
        sub.s    $f8, $f4, $f6
        s.s      $f8, -560($fp)
        # x = t132
        l.s      $f4, -560($fp)
        s.s      $f4, -24($fp)
        # t133 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -564($fp)
        # write t133
        l.s      $f12, -564($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t134 = nl
        lw       $t0, -28($fp)
        sw       $t0, -568($fp)
        # write t134
        lw       $a0, -568($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t135 = f
        l.s      $f4, -516($fp)
        s.s      $f4, -572($fp)
        # t136 = g
        l.s      $f4, -524($fp)
        s.s      $f4, -576($fp)
        # t137 = t135 * t136
        l.s      $f4, -572($fp)
        l.s      $f6, -576($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -580($fp)
        # x = t137
        l.s      $f4, -580($fp)
        s.s      $f4, -24($fp)
        # t138 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -584($fp)
        # write t138
        l.s      $f12, -584($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t139 = nl
        lw       $t0, -28($fp)
        sw       $t0, -588($fp)
        # write t139
        lw       $a0, -588($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t140 = g
        l.s      $f4, -524($fp)
        s.s      $f4, -592($fp)
        # t141 = f
        l.s      $f4, -516($fp)
        s.s      $f4, -596($fp)
        # t142 = t140 / t141
        l.s      $f4, -592($fp)
        l.s      $f6, -596($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -600($fp)
        # x = t142
        l.s      $f4, -600($fp)
        s.s      $f4, -24($fp)
        # t143 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -604($fp)
        # write t143
        l.s      $f12, -604($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t144 = nl
        lw       $t0, -28($fp)
        sw       $t0, -608($fp)
        # write t144
        lw       $a0, -608($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t145 = -0.5
        li.s     $f4, -0.5
        s.s      $f4, -612($fp)
        # x = t145
        l.s      $f4, -612($fp)
        s.s      $f4, -24($fp)
        # t146 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -616($fp)
        # write t146
        l.s      $f12, -616($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t147 = nl
        lw       $t0, -28($fp)
        sw       $t0, -620($fp)
        # write t147
        lw       $a0, -620($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t148 = f
        l.s      $f4, -516($fp)
        s.s      $f4, -624($fp)
        # t149 = g
        l.s      $f4, -524($fp)
        s.s      $f4, -628($fp)
        # t150 = t148 + t149
        l.s      $f4, -624($fp)
        l.s      $f6, -628($fp)
        add.s    $f8, $f4, $f6
        s.s      $f8, -632($fp)
        # t151 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -636($fp)
        # t152 = t150 * t151
        l.s      $f4, -632($fp)
        l.s      $f6, -636($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -640($fp)
        # x = t152
        l.s      $f4, -640($fp)
        s.s      $f4, -24($fp)
        # t153 = x
        l.s      $f4, -24($fp)
        s.s      $f4, -644($fp)
        # write t153
        l.s      $f12, -644($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t154 = nl
        lw       $t0, -28($fp)
        sw       $t0, -648($fp)
        # write t154
        lw       $a0, -648($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int c   (en -652($fp))
        # t155 = 5
        li       $t0, 5
        sw       $t0, -656($fp)
        # c = t155
        lw       $t0, -656($fp)
        sw       $t0, -652($fp)
        # t156 = c
        lw       $t0, -652($fp)
        sw       $t0, -660($fp)
        # t157 = t156 + 1
        lw       $t0, -660($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -664($fp)
        # c = t157
        lw       $t0, -664($fp)
        sw       $t0, -652($fp)
        # t158 = c
        lw       $t0, -652($fp)
        sw       $t0, -668($fp)
        # write t158
        lw       $a0, -668($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t159 = nl
        lw       $t0, -28($fp)
        sw       $t0, -672($fp)
        # write t159
        lw       $a0, -672($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t160 = c
        lw       $t0, -652($fp)
        sw       $t0, -676($fp)
        # t161 = t160 + 1
        lw       $t0, -676($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -680($fp)
        # c = t161
        lw       $t0, -680($fp)
        sw       $t0, -652($fp)
        # t162 = 1
        li       $t0, 1
        sw       $t0, -684($fp)
        # t163 = t160 + t162
        lw       $t0, -676($fp)
        lw       $t1, -684($fp)
        add      $t2, $t0, $t1
        sw       $t2, -688($fp)
        # r = t163
        lw       $t0, -688($fp)
        sw       $t0, -20($fp)
        # t164 = r
        lw       $t0, -20($fp)
        sw       $t0, -692($fp)
        # write t164
        lw       $a0, -692($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t165 = nl
        lw       $t0, -28($fp)
        sw       $t0, -696($fp)
        # write t165
        lw       $a0, -696($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t166 = c
        lw       $t0, -652($fp)
        sw       $t0, -700($fp)
        # write t166
        lw       $a0, -700($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t167 = nl
        lw       $t0, -28($fp)
        sw       $t0, -704($fp)
        # write t167
        lw       $a0, -704($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t168 = c
        lw       $t0, -652($fp)
        sw       $t0, -708($fp)
        # t169 = t168 - 1
        lw       $t0, -708($fp)
        li       $t1, 1
        sub      $t2, $t0, $t1
        sw       $t2, -712($fp)
        # c = t169
        lw       $t0, -712($fp)
        sw       $t0, -652($fp)
        # t170 = c
        lw       $t0, -652($fp)
        sw       $t0, -716($fp)
        # write t170
        lw       $a0, -716($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t171 = nl
        lw       $t0, -28($fp)
        sw       $t0, -720($fp)
        # write t171
        lw       $a0, -720($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float h   (en -724($fp))
        # t172 = 1.5
        li.s     $f4, 1.5
        s.s      $f4, -728($fp)
        # h = t172
        l.s      $f4, -728($fp)
        s.s      $f4, -724($fp)
        # t173 = h
        l.s      $f4, -724($fp)
        s.s      $f4, -732($fp)
        # t174 = t173 + 1.0
        l.s      $f4, -732($fp)
        li.s     $f6, 1.0
        add.s    $f8, $f4, $f6
        s.s      $f8, -736($fp)
        # h = t174
        l.s      $f4, -736($fp)
        s.s      $f4, -724($fp)
        # t175 = h
        l.s      $f4, -724($fp)
        s.s      $f4, -740($fp)
        # write t175
        l.s      $f12, -740($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t176 = nl
        lw       $t0, -28($fp)
        sw       $t0, -744($fp)
        # write t176
        lw       $a0, -744($fp)
        li       $v0, 4                      # imprimir string
        syscall
fin.main:
        move     $sp, $fp                    # liberar el marco
        lw       $fp, 0($sp)
        lw       $ra, 4($sp)
        addi     $sp, $sp, 8
        li       $v0, 10                     # fin del programa (exit)
        syscall

