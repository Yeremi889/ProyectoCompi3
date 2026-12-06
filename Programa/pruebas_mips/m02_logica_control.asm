# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m02_logica_control.txt
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"
str_2:                   .asciiz "cero"
str_3:                   .asciiz "uno"
str_4:                   .asciiz "otro"
str_5:                   .asciiz " "
str_6:                   .asciiz "nunca"
str_7:                   .asciiz "fin"

        .text
        .globl main

# ----------------------------------------------------------
# void principal()   procedimiento principal
# marco: 704 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -704              # reservar locales, arreglos y temporales
        # local_string nl   (en -4($fp))
        # t1 = "\n"
        la       $t0, str_1
        sw       $t0, -8($fp)
        # nl = t1
        lw       $t0, -8($fp)
        sw       $t0, -4($fp)
        # local_int a   (en -12($fp))
        # t2 = 3
        li       $t0, 3
        sw       $t0, -16($fp)
        # a = t2
        lw       $t0, -16($fp)
        sw       $t0, -12($fp)
        # local_int b   (en -20($fp))
        # t3 = 7
        li       $t0, 7
        sw       $t0, -24($fp)
        # b = t3
        lw       $t0, -24($fp)
        sw       $t0, -20($fp)
        # local_float x   (en -28($fp))
        # t4 = 2.5
        li.s     $f4, 2.5
        s.s      $f4, -32($fp)
        # x = t4
        l.s      $f4, -32($fp)
        s.s      $f4, -28($fp)
        # local_float y   (en -36($fp))
        # t5 = 2.5
        li.s     $f4, 2.5
        s.s      $f4, -40($fp)
        # y = t5
        l.s      $f4, -40($fp)
        s.s      $f4, -36($fp)
        # local_boolean r   (en -44($fp))
        # t6 = a
        lw       $t0, -12($fp)
        sw       $t0, -48($fp)
        # t7 = b
        lw       $t0, -20($fp)
        sw       $t0, -52($fp)
        # t8 = t6 < t7
        lw       $t0, -48($fp)
        lw       $t1, -52($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -56($fp)
        # r = t8
        lw       $t0, -56($fp)
        sw       $t0, -44($fp)
        # t9 = r
        lw       $t0, -44($fp)
        sw       $t0, -60($fp)
        # write t9
        lw       $t0, -60($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.1
        la       $a0, str_true
bool.1:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t10 = nl
        lw       $t0, -4($fp)
        sw       $t0, -64($fp)
        # write t10
        lw       $a0, -64($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t11 = a
        lw       $t0, -12($fp)
        sw       $t0, -68($fp)
        # t12 = b
        lw       $t0, -20($fp)
        sw       $t0, -72($fp)
        # t13 = t11 >= t12
        lw       $t0, -68($fp)
        lw       $t1, -72($fp)
        sge      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -76($fp)
        # r = t13
        lw       $t0, -76($fp)
        sw       $t0, -44($fp)
        # t14 = r
        lw       $t0, -44($fp)
        sw       $t0, -80($fp)
        # write t14
        lw       $t0, -80($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.2
        la       $a0, str_true
bool.2:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t15 = nl
        lw       $t0, -4($fp)
        sw       $t0, -84($fp)
        # write t15
        lw       $a0, -84($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t16 = a
        lw       $t0, -12($fp)
        sw       $t0, -88($fp)
        # t17 = 4
        li       $t0, 4
        sw       $t0, -92($fp)
        # t18 = t16 + t17
        lw       $t0, -88($fp)
        lw       $t1, -92($fp)
        add      $t2, $t0, $t1
        sw       $t2, -96($fp)
        # t19 = b
        lw       $t0, -20($fp)
        sw       $t0, -100($fp)
        # t20 = t18 == t19
        lw       $t0, -96($fp)
        lw       $t1, -100($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -104($fp)
        # r = t20
        lw       $t0, -104($fp)
        sw       $t0, -44($fp)
        # t21 = r
        lw       $t0, -44($fp)
        sw       $t0, -108($fp)
        # write t21
        lw       $t0, -108($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.3
        la       $a0, str_true
bool.3:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t22 = nl
        lw       $t0, -4($fp)
        sw       $t0, -112($fp)
        # write t22
        lw       $a0, -112($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t23 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -116($fp)
        # t24 = y
        l.s      $f4, -36($fp)
        s.s      $f4, -120($fp)
        # t25 = t23 == t24
        l.s      $f4, -116($fp)
        l.s      $f6, -120($fp)
        c.eq.s   $f4, $f6                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.4                       # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.4:
        sw       $t2, -124($fp)
        # r = t25
        lw       $t0, -124($fp)
        sw       $t0, -44($fp)
        # t26 = r
        lw       $t0, -44($fp)
        sw       $t0, -128($fp)
        # write t26
        lw       $t0, -128($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.5
        la       $a0, str_true
bool.5:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t27 = nl
        lw       $t0, -4($fp)
        sw       $t0, -132($fp)
        # write t27
        lw       $a0, -132($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t28 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -136($fp)
        # t29 = y
        l.s      $f4, -36($fp)
        s.s      $f4, -140($fp)
        # t30 = t28 != t29
        l.s      $f4, -136($fp)
        l.s      $f6, -140($fp)
        c.eq.s   $f4, $f6                    # compara y prende la bandera
        li       $t2, 1
        bc1f     cmp.6                       # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.6:
        sw       $t2, -144($fp)
        # r = t30
        lw       $t0, -144($fp)
        sw       $t0, -44($fp)
        # t31 = r
        lw       $t0, -44($fp)
        sw       $t0, -148($fp)
        # write t31
        lw       $t0, -148($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.7
        la       $a0, str_true
bool.7:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t32 = nl
        lw       $t0, -4($fp)
        sw       $t0, -152($fp)
        # write t32
        lw       $a0, -152($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t33 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -156($fp)
        # t34 = 1.0
        li.s     $f4, 1.0
        s.s      $f4, -160($fp)
        # t35 = t33 > t34
        l.s      $f4, -156($fp)
        l.s      $f6, -160($fp)
        c.lt.s   $f6, $f4                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.8                       # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.8:
        sw       $t2, -164($fp)
        # r = t35
        lw       $t0, -164($fp)
        sw       $t0, -44($fp)
        # t36 = r
        lw       $t0, -44($fp)
        sw       $t0, -168($fp)
        # write t36
        lw       $t0, -168($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.9
        la       $a0, str_true
bool.9:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t37 = nl
        lw       $t0, -4($fp)
        sw       $t0, -172($fp)
        # write t37
        lw       $a0, -172($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t38 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -176($fp)
        # t39 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -180($fp)
        # t40 = t38 <= t39
        l.s      $f4, -176($fp)
        l.s      $f6, -180($fp)
        c.le.s   $f4, $f6                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.10                      # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.10:
        sw       $t2, -184($fp)
        # r = t40
        lw       $t0, -184($fp)
        sw       $t0, -44($fp)
        # t41 = r
        lw       $t0, -44($fp)
        sw       $t0, -188($fp)
        # write t41
        lw       $t0, -188($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.11
        la       $a0, str_true
bool.11:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t42 = nl
        lw       $t0, -4($fp)
        sw       $t0, -192($fp)
        # write t42
        lw       $a0, -192($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t43 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -196($fp)
        # t44 = 2.5
        li.s     $f4, 2.5
        s.s      $f4, -200($fp)
        # t45 = t43 >= t44
        l.s      $f4, -196($fp)
        l.s      $f6, -200($fp)
        c.le.s   $f6, $f4                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.12                      # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.12:
        sw       $t2, -204($fp)
        # r = t45
        lw       $t0, -204($fp)
        sw       $t0, -44($fp)
        # t46 = r
        lw       $t0, -44($fp)
        sw       $t0, -208($fp)
        # write t46
        lw       $t0, -208($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.13
        la       $a0, str_true
bool.13:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t47 = nl
        lw       $t0, -4($fp)
        sw       $t0, -212($fp)
        # write t47
        lw       $a0, -212($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t48 = 'a'
        li       $t0, 97
        sw       $t0, -216($fp)
        # t49 = 'b'
        li       $t0, 98
        sw       $t0, -220($fp)
        # t50 = t48 != t49
        lw       $t0, -216($fp)
        lw       $t1, -220($fp)
        sne      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -224($fp)
        # r = t50
        lw       $t0, -224($fp)
        sw       $t0, -44($fp)
        # t51 = r
        lw       $t0, -44($fp)
        sw       $t0, -228($fp)
        # write t51
        lw       $t0, -228($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.14
        la       $a0, str_true
bool.14:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t52 = nl
        lw       $t0, -4($fp)
        sw       $t0, -232($fp)
        # write t52
        lw       $a0, -232($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_boolean t   (en -236($fp))
        # t53 = true
        li       $t0, 1
        sw       $t0, -240($fp)
        # t = t53
        lw       $t0, -240($fp)
        sw       $t0, -236($fp)
        # local_boolean f   (en -244($fp))
        # t54 = false
        li       $t0, 0
        sw       $t0, -248($fp)
        # f = t54
        lw       $t0, -248($fp)
        sw       $t0, -244($fp)
        # t55 = t
        lw       $t0, -236($fp)
        sw       $t0, -252($fp)
        # t56 = f
        lw       $t0, -244($fp)
        sw       $t0, -256($fp)
        # t57 = t55 && t56
        lw       $t0, -252($fp)
        lw       $t1, -256($fp)
        and      $t2, $t0, $t1               # y logico
        sw       $t2, -260($fp)
        # r = t57
        lw       $t0, -260($fp)
        sw       $t0, -44($fp)
        # t58 = r
        lw       $t0, -44($fp)
        sw       $t0, -264($fp)
        # write t58
        lw       $t0, -264($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.15
        la       $a0, str_true
bool.15:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t59 = nl
        lw       $t0, -4($fp)
        sw       $t0, -268($fp)
        # write t59
        lw       $a0, -268($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t60 = t
        lw       $t0, -236($fp)
        sw       $t0, -272($fp)
        # t61 = f
        lw       $t0, -244($fp)
        sw       $t0, -276($fp)
        # t62 = t60 || t61
        lw       $t0, -272($fp)
        lw       $t1, -276($fp)
        or       $t2, $t0, $t1               # o logico
        sw       $t2, -280($fp)
        # r = t62
        lw       $t0, -280($fp)
        sw       $t0, -44($fp)
        # t63 = r
        lw       $t0, -44($fp)
        sw       $t0, -284($fp)
        # write t63
        lw       $t0, -284($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.16
        la       $a0, str_true
bool.16:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t64 = nl
        lw       $t0, -4($fp)
        sw       $t0, -288($fp)
        # write t64
        lw       $a0, -288($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t65 = f
        lw       $t0, -244($fp)
        sw       $t0, -292($fp)
        # t66 = ! t65
        lw       $t0, -292($fp)
        seq      $t2, $t0, $zero             # negacion: 1 si era 0, 0 si era 1
        sw       $t2, -296($fp)
        # r = t66
        lw       $t0, -296($fp)
        sw       $t0, -44($fp)
        # t67 = r
        lw       $t0, -44($fp)
        sw       $t0, -300($fp)
        # write t67
        lw       $t0, -300($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.17
        la       $a0, str_true
bool.17:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t68 = nl
        lw       $t0, -4($fp)
        sw       $t0, -304($fp)
        # write t68
        lw       $a0, -304($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t69 = a
        lw       $t0, -12($fp)
        sw       $t0, -308($fp)
        # t70 = b
        lw       $t0, -20($fp)
        sw       $t0, -312($fp)
        # t71 = t69 < t70
        lw       $t0, -308($fp)
        lw       $t1, -312($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -316($fp)
        # t72 = x
        l.s      $f4, -28($fp)
        s.s      $f4, -320($fp)
        # t73 = y
        l.s      $f4, -36($fp)
        s.s      $f4, -324($fp)
        # t74 = t72 == t73
        l.s      $f4, -320($fp)
        l.s      $f6, -324($fp)
        c.eq.s   $f4, $f6                    # compara y prende la bandera
        li       $t2, 1
        bc1t     cmp.18                      # si se cumple queda 1
        li       $t2, 0                      # si no, 0
cmp.18:
        sw       $t2, -328($fp)
        # t75 = t71 && t74
        lw       $t0, -316($fp)
        lw       $t1, -328($fp)
        and      $t2, $t0, $t1               # y logico
        sw       $t2, -332($fp)
        # r = t75
        lw       $t0, -332($fp)
        sw       $t0, -44($fp)
        # t76 = r
        lw       $t0, -44($fp)
        sw       $t0, -336($fp)
        # write t76
        lw       $t0, -336($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.19
        la       $a0, str_true
bool.19:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t77 = nl
        lw       $t0, -4($fp)
        sw       $t0, -340($fp)
        # write t77
        lw       $a0, -340($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int i   (en -344($fp))
        # t78 = 0
        li       $t0, 0
        sw       $t0, -348($fp)
        # i = t78
        lw       $t0, -348($fp)
        sw       $t0, -344($fp)
main.L1:
        # t79 = i
        lw       $t0, -344($fp)
        sw       $t0, -352($fp)
        # t80 = 3
        li       $t0, 3
        sw       $t0, -356($fp)
        # t81 = t79 < t80
        lw       $t0, -352($fp)
        lw       $t1, -356($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -360($fp)
        # if t81 goto L2
        lw       $t0, -360($fp)
        bne      $t0, $zero, main.L2         # saltar si es verdadero
        # goto L3
        j        main.L3
main.L2:
        # t82 = i
        lw       $t0, -344($fp)
        sw       $t0, -364($fp)
        # t83 = 0
        li       $t0, 0
        sw       $t0, -368($fp)
        # t84 = t82 == t83
        lw       $t0, -364($fp)
        lw       $t1, -368($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -372($fp)
        # if t84 goto L4
        lw       $t0, -372($fp)
        bne      $t0, $zero, main.L4         # saltar si es verdadero
        # goto L5
        j        main.L5
main.L4:
        # t85 = "cero"
        la       $t0, str_2
        sw       $t0, -376($fp)
        # write t85
        lw       $a0, -376($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # goto L6
        j        main.L6
main.L5:
        # t86 = i
        lw       $t0, -344($fp)
        sw       $t0, -380($fp)
        # t87 = 1
        li       $t0, 1
        sw       $t0, -384($fp)
        # t88 = t86 == t87
        lw       $t0, -380($fp)
        lw       $t1, -384($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -388($fp)
        # if t88 goto L7
        lw       $t0, -388($fp)
        bne      $t0, $zero, main.L7         # saltar si es verdadero
        # goto L8
        j        main.L8
main.L7:
        # t89 = "uno"
        la       $t0, str_3
        sw       $t0, -392($fp)
        # write t89
        lw       $a0, -392($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # goto L6
        j        main.L6
main.L8:
        # t90 = "otro"
        la       $t0, str_4
        sw       $t0, -396($fp)
        # write t90
        lw       $a0, -396($fp)
        li       $v0, 4                      # imprimir string
        syscall
main.L6:
        # t91 = nl
        lw       $t0, -4($fp)
        sw       $t0, -400($fp)
        # write t91
        lw       $a0, -400($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t92 = i
        lw       $t0, -344($fp)
        sw       $t0, -404($fp)
        # t93 = t92 + 1
        lw       $t0, -404($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -408($fp)
        # i = t93
        lw       $t0, -408($fp)
        sw       $t0, -344($fp)
        # goto L1
        j        main.L1
main.L3:
        # local_int n   (en -412($fp))
        # t94 = 1
        li       $t0, 1
        sw       $t0, -416($fp)
        # n = t94
        lw       $t0, -416($fp)
        sw       $t0, -412($fp)
main.L9:
        # t95 = true
        li       $t0, 1
        sw       $t0, -420($fp)
        # if t95 goto L10
        lw       $t0, -420($fp)
        bne      $t0, $zero, main.L10        # saltar si es verdadero
        # goto L11
        j        main.L11
main.L10:
        # t96 = n
        lw       $t0, -412($fp)
        sw       $t0, -424($fp)
        # t97 = 2
        li       $t0, 2
        sw       $t0, -428($fp)
        # t98 = t96 * t97
        lw       $t0, -424($fp)
        lw       $t1, -428($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -432($fp)
        # n = t98
        lw       $t0, -432($fp)
        sw       $t0, -412($fp)
        # t99 = n
        lw       $t0, -412($fp)
        sw       $t0, -436($fp)
        # t100 = 50
        li       $t0, 50
        sw       $t0, -440($fp)
        # t101 = t99 > t100
        lw       $t0, -436($fp)
        lw       $t1, -440($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -444($fp)
        # if t101 goto L12
        lw       $t0, -444($fp)
        bne      $t0, $zero, main.L12        # saltar si es verdadero
        # goto L13
        j        main.L13
main.L12:
        # goto L11
        j        main.L11
main.L13:
main.L14:
        # goto L9
        j        main.L9
main.L11:
        # t102 = n
        lw       $t0, -412($fp)
        sw       $t0, -448($fp)
        # write t102
        lw       $a0, -448($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t103 = nl
        lw       $t0, -4($fp)
        sw       $t0, -452($fp)
        # write t103
        lw       $a0, -452($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int suma   (en -456($fp))
        # t104 = 0
        li       $t0, 0
        sw       $t0, -460($fp)
        # suma = t104
        lw       $t0, -460($fp)
        sw       $t0, -456($fp)
        # local_int k   (en -464($fp))
        # t105 = 1
        li       $t0, 1
        sw       $t0, -468($fp)
        # k = t105
        lw       $t0, -468($fp)
        sw       $t0, -464($fp)
main.L15:
        # t106 = k
        lw       $t0, -464($fp)
        sw       $t0, -472($fp)
        # t107 = 10
        li       $t0, 10
        sw       $t0, -476($fp)
        # t108 = t106 <= t107
        lw       $t0, -472($fp)
        lw       $t1, -476($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -480($fp)
        # if t108 goto L16
        lw       $t0, -480($fp)
        bne      $t0, $zero, main.L16        # saltar si es verdadero
        # goto L17
        j        main.L17
main.L16:
        # t109 = suma
        lw       $t0, -456($fp)
        sw       $t0, -484($fp)
        # t110 = k
        lw       $t0, -464($fp)
        sw       $t0, -488($fp)
        # t111 = t109 + t110
        lw       $t0, -484($fp)
        lw       $t1, -488($fp)
        add      $t2, $t0, $t1
        sw       $t2, -492($fp)
        # suma = t111
        lw       $t0, -492($fp)
        sw       $t0, -456($fp)
        # t112 = k
        lw       $t0, -464($fp)
        sw       $t0, -496($fp)
        # t113 = t112 + 1
        lw       $t0, -496($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -500($fp)
        # k = t113
        lw       $t0, -500($fp)
        sw       $t0, -464($fp)
        # goto L15
        j        main.L15
main.L17:
        # t114 = suma
        lw       $t0, -456($fp)
        sw       $t0, -504($fp)
        # write t114
        lw       $a0, -504($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t115 = nl
        lw       $t0, -4($fp)
        sw       $t0, -508($fp)
        # write t115
        lw       $a0, -508($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int j   (en -512($fp))
        # t116 = 10
        li       $t0, 10
        sw       $t0, -516($fp)
        # j = t116
        lw       $t0, -516($fp)
        sw       $t0, -512($fp)
main.L18:
        # t117 = j
        lw       $t0, -512($fp)
        sw       $t0, -520($fp)
        # t118 = 0
        li       $t0, 0
        sw       $t0, -524($fp)
        # t119 = t117 > t118
        lw       $t0, -520($fp)
        lw       $t1, -524($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -528($fp)
        # if t119 goto L19
        lw       $t0, -528($fp)
        bne      $t0, $zero, main.L19        # saltar si es verdadero
        # goto L20
        j        main.L20
main.L19:
        # t120 = j
        lw       $t0, -512($fp)
        sw       $t0, -532($fp)
        # write t120
        lw       $a0, -532($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t121 = " "
        la       $t0, str_5
        sw       $t0, -536($fp)
        # write t121
        lw       $a0, -536($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t122 = j
        lw       $t0, -512($fp)
        sw       $t0, -540($fp)
        # t123 = 3
        li       $t0, 3
        sw       $t0, -544($fp)
        # t124 = t122 - t123
        lw       $t0, -540($fp)
        lw       $t1, -544($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -548($fp)
        # j = t124
        lw       $t0, -548($fp)
        sw       $t0, -512($fp)
        # goto L18
        j        main.L18
main.L20:
        # t125 = nl
        lw       $t0, -4($fp)
        sw       $t0, -552($fp)
        # write t125
        lw       $a0, -552($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int m   (en -556($fp))
        # t126 = 0
        li       $t0, 0
        sw       $t0, -560($fp)
        # m = t126
        lw       $t0, -560($fp)
        sw       $t0, -556($fp)
main.L21:
main.L22:
        # t127 = m
        lw       $t0, -556($fp)
        sw       $t0, -564($fp)
        # t128 = t127 + 1
        lw       $t0, -564($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -568($fp)
        # m = t128
        lw       $t0, -568($fp)
        sw       $t0, -556($fp)
        # t129 = m
        lw       $t0, -556($fp)
        sw       $t0, -572($fp)
        # t130 = 4
        li       $t0, 4
        sw       $t0, -576($fp)
        # t131 = t129 == t130
        lw       $t0, -572($fp)
        lw       $t1, -576($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -580($fp)
        # if t131 goto L23
        lw       $t0, -580($fp)
        bne      $t0, $zero, main.L23        # saltar si es verdadero
        # goto L24
        j        main.L24
main.L23:
        # goto L25
        j        main.L25
main.L24:
main.L26:
        # goto L21
        j        main.L21
main.L25:
        # t132 = m
        lw       $t0, -556($fp)
        sw       $t0, -584($fp)
        # write t132
        lw       $a0, -584($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t133 = nl
        lw       $t0, -4($fp)
        sw       $t0, -588($fp)
        # write t133
        lw       $a0, -588($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int p   (en -592($fp))
        # t134 = 1
        li       $t0, 1
        sw       $t0, -596($fp)
        # p = t134
        lw       $t0, -596($fp)
        sw       $t0, -592($fp)
main.L27:
        # t135 = p
        lw       $t0, -592($fp)
        sw       $t0, -600($fp)
        # t136 = 3
        li       $t0, 3
        sw       $t0, -604($fp)
        # t137 = t135 <= t136
        lw       $t0, -600($fp)
        lw       $t1, -604($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -608($fp)
        # if t137 goto L28
        lw       $t0, -608($fp)
        bne      $t0, $zero, main.L28        # saltar si es verdadero
        # goto L29
        j        main.L29
main.L28:
        # local_int q   (en -612($fp))
        # t138 = 1
        li       $t0, 1
        sw       $t0, -616($fp)
        # q = t138
        lw       $t0, -616($fp)
        sw       $t0, -612($fp)
main.L30:
        # t139 = q
        lw       $t0, -612($fp)
        sw       $t0, -620($fp)
        # t140 = 3
        li       $t0, 3
        sw       $t0, -624($fp)
        # t141 = t139 <= t140
        lw       $t0, -620($fp)
        lw       $t1, -624($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -628($fp)
        # if t141 goto L31
        lw       $t0, -628($fp)
        bne      $t0, $zero, main.L31        # saltar si es verdadero
        # goto L32
        j        main.L32
main.L31:
        # t142 = q
        lw       $t0, -612($fp)
        sw       $t0, -632($fp)
        # t143 = p
        lw       $t0, -592($fp)
        sw       $t0, -636($fp)
        # t144 = t142 > t143
        lw       $t0, -632($fp)
        lw       $t1, -636($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -640($fp)
        # if t144 goto L33
        lw       $t0, -640($fp)
        bne      $t0, $zero, main.L33        # saltar si es verdadero
        # goto L34
        j        main.L34
main.L33:
        # goto L32
        j        main.L32
main.L34:
main.L35:
        # t145 = q
        lw       $t0, -612($fp)
        sw       $t0, -644($fp)
        # write t145
        lw       $a0, -644($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t146 = q
        lw       $t0, -612($fp)
        sw       $t0, -648($fp)
        # t147 = t146 + 1
        lw       $t0, -648($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -652($fp)
        # q = t147
        lw       $t0, -652($fp)
        sw       $t0, -612($fp)
        # goto L30
        j        main.L30
main.L32:
        # t148 = nl
        lw       $t0, -4($fp)
        sw       $t0, -656($fp)
        # write t148
        lw       $a0, -656($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t149 = p
        lw       $t0, -592($fp)
        sw       $t0, -660($fp)
        # t150 = t149 + 1
        lw       $t0, -660($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -664($fp)
        # p = t150
        lw       $t0, -664($fp)
        sw       $t0, -592($fp)
        # goto L27
        j        main.L27
main.L29:
        # local_int z   (en -668($fp))
        # t151 = 5
        li       $t0, 5
        sw       $t0, -672($fp)
        # z = t151
        lw       $t0, -672($fp)
        sw       $t0, -668($fp)
main.L36:
        # t152 = z
        lw       $t0, -668($fp)
        sw       $t0, -676($fp)
        # t153 = 0
        li       $t0, 0
        sw       $t0, -680($fp)
        # t154 = t152 < t153
        lw       $t0, -676($fp)
        lw       $t1, -680($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -684($fp)
        # if t154 goto L37
        lw       $t0, -684($fp)
        bne      $t0, $zero, main.L37        # saltar si es verdadero
        # goto L38
        j        main.L38
main.L37:
        # t155 = "nunca"
        la       $t0, str_6
        sw       $t0, -688($fp)
        # write t155
        lw       $a0, -688($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t156 = z
        lw       $t0, -668($fp)
        sw       $t0, -692($fp)
        # t157 = t156 + 1
        lw       $t0, -692($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -696($fp)
        # z = t157
        lw       $t0, -696($fp)
        sw       $t0, -668($fp)
        # goto L36
        j        main.L36
main.L38:
        # t158 = "fin"
        la       $t0, str_7
        sw       $t0, -700($fp)
        # write t158
        lw       $a0, -700($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t159 = nl
        lw       $t0, -4($fp)
        sw       $t0, -704($fp)
        # write t159
        lw       $a0, -704($fp)
        li       $v0, 4                      # imprimir string
        syscall
fin.main:
        move     $sp, $fp                    # liberar el marco
        lw       $fp, 0($sp)
        lw       $ra, 4($sp)
        addi     $sp, $sp, 8
        li       $v0, 10                     # fin del programa (exit)
        syscall

