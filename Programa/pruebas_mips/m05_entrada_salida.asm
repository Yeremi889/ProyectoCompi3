# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m05_entrada_salida.txt
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
g_base:                  .word 0        # int base
g_factor:                .float 0.0     # float factor
g_bandera:               .word 0        # boolean bandera
                         .align 2
g_lista:                 .space 12      # int lista[3]
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "Variables globales:\n"
str_2:                   .asciiz "\n"
str_3:                   .asciiz "Indique un numero: "
str_4:                   .asciiz "El doble es "
str_5:                   .asciiz "Indique un flotante: "
str_6:                   .asciiz "Indique tres numeros: "
str_7:                   .asciiz "Indique una letra: "
str_8:                   .byte 65, 100, 105, 195, 179, 115, 44, 32, 99, 111, 109, 112, 97, 195, 177, 101, 114, 111, 10, 0
str_9:                   .asciiz "a\tb\n"
str_10:                  .byte 116, 101, 120, 116, 111, 32, 99, 111, 110, 32, 124, 32, 121, 32, 194, 161, 32, 121, 32, 194, 187, 32, 97, 100, 101, 110, 116, 114, 111, 0

        .text
        .globl main

# ----------------------------------------------------------
# void principal()   procedimiento principal
# marco: 300 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -300              # reservar locales, arreglos y temporales
        # valores iniciales de las variables globales
        # t1 = 2
        li       $t0, 2
        sw       $t0, -4($fp)
        # t2 = 3
        li       $t0, 3
        sw       $t0, -8($fp)
        # t3 = t1 + t2
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        add      $t2, $t0, $t1
        sw       $t2, -12($fp)
        # t4 = 4
        li       $t0, 4
        sw       $t0, -16($fp)
        # t5 = t3 * t4
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # base = t5
        lw       $t0, -20($fp)
        sw       $t0, g_base
        # t6 = 10
        li       $t0, 10
        sw       $t0, -24($fp)
        # t7 = (float) t6
        lw       $v1, -24($fp)               # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -28($fp)
        # t8 = 4
        li       $t0, 4
        sw       $t0, -32($fp)
        # t9 = (float) t8
        lw       $v1, -32($fp)               # int -> float
        mtc1     $v1, $f8
        cvt.s.w  $f8, $f8
        s.s      $f8, -36($fp)
        # t10 = t7 / t9
        l.s      $f4, -28($fp)
        l.s      $f6, -36($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -40($fp)
        # factor = t10
        l.s      $f4, -40($fp)
        s.s      $f4, g_factor
        # t11 = base
        lw       $t0, g_base
        sw       $t0, -44($fp)
        # t12 = 10
        li       $t0, 10
        sw       $t0, -48($fp)
        # t13 = t11 > t12
        lw       $t0, -44($fp)
        lw       $t1, -48($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -52($fp)
        # bandera = t13
        lw       $t0, -52($fp)
        sw       $t0, g_bandera
        # cuerpo del procedimiento principal
        # t14 = "Variables globales:\n"
        la       $t0, str_1
        sw       $t0, -56($fp)
        # write t14
        lw       $a0, -56($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t15 = base
        lw       $t0, g_base
        sw       $t0, -60($fp)
        # write t15
        lw       $a0, -60($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t16 = "\n"
        la       $t0, str_2
        sw       $t0, -64($fp)
        # write t16
        lw       $a0, -64($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t17 = factor
        l.s      $f4, g_factor
        s.s      $f4, -68($fp)
        # write t17
        l.s      $f12, -68($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t18 = "\n"
        la       $t0, str_2
        sw       $t0, -72($fp)
        # write t18
        lw       $a0, -72($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t19 = bandera
        lw       $t0, g_bandera
        sw       $t0, -76($fp)
        # write t19
        lw       $t0, -76($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.1
        la       $a0, str_true
bool.1:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t20 = "\n"
        la       $t0, str_2
        sw       $t0, -80($fp)
        # write t20
        lw       $a0, -80($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t21 = "Indique un numero: "
        la       $t0, str_3
        sw       $t0, -84($fp)
        # write t21
        lw       $a0, -84($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int n   (en -88($fp))
        # read n
        li       $v0, 5                      # leer int
        syscall
        sw       $v0, -88($fp)
        # t22 = "El doble es "
        la       $t0, str_4
        sw       $t0, -92($fp)
        # write t22
        lw       $a0, -92($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t23 = n
        lw       $t0, -88($fp)
        sw       $t0, -96($fp)
        # t24 = 2
        li       $t0, 2
        sw       $t0, -100($fp)
        # t25 = t23 * t24
        lw       $t0, -96($fp)
        lw       $t1, -100($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -104($fp)
        # n = t25
        lw       $t0, -104($fp)
        sw       $t0, -88($fp)
        # t26 = n
        lw       $t0, -88($fp)
        sw       $t0, -108($fp)
        # write t26
        lw       $a0, -108($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t27 = "\n"
        la       $t0, str_2
        sw       $t0, -112($fp)
        # write t27
        lw       $a0, -112($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t28 = "Indique un flotante: "
        la       $t0, str_5
        sw       $t0, -116($fp)
        # write t28
        lw       $a0, -116($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float f   (en -120($fp))
        # read f
        li       $v0, 6                      # leer float
        syscall
        s.s      $f0, -120($fp)
        # t29 = f
        l.s      $f4, -120($fp)
        s.s      $f4, -124($fp)
        # t30 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -128($fp)
        # t31 = t29 / t30
        l.s      $f4, -124($fp)
        l.s      $f6, -128($fp)
        div.s    $f8, $f4, $f6               # division decimal
        s.s      $f8, -132($fp)
        # f = t31
        l.s      $f4, -132($fp)
        s.s      $f4, -120($fp)
        # t32 = f
        l.s      $f4, -120($fp)
        s.s      $f4, -136($fp)
        # write t32
        l.s      $f12, -136($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t33 = "\n"
        la       $t0, str_2
        sw       $t0, -140($fp)
        # write t33
        lw       $a0, -140($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t34 = "Indique tres numeros: "
        la       $t0, str_6
        sw       $t0, -144($fp)
        # write t34
        lw       $a0, -144($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int i   (en -148($fp))
        # t35 = 0
        li       $t0, 0
        sw       $t0, -152($fp)
        # i = t35
        lw       $t0, -152($fp)
        sw       $t0, -148($fp)
main.L1:
        # t36 = i
        lw       $t0, -148($fp)
        sw       $t0, -156($fp)
        # t37 = 3
        li       $t0, 3
        sw       $t0, -160($fp)
        # t38 = t36 < t37
        lw       $t0, -156($fp)
        lw       $t1, -160($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -164($fp)
        # if t38 goto L2
        lw       $t0, -164($fp)
        bne      $t0, $zero, main.L2         # saltar si es verdadero
        # goto L3
        j        main.L3
main.L2:
        # t39 = i
        lw       $t0, -148($fp)
        sw       $t0, -168($fp)
        # read lista[t39]
        la       $t8, g_lista                # direccion base de lista
        lw       $t9, -168($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        li       $v0, 5                      # leer int
        syscall
        sw       $v0, 0($t8)
        # t40 = i
        lw       $t0, -148($fp)
        sw       $t0, -172($fp)
        # t41 = t40 + 1
        lw       $t0, -172($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -176($fp)
        # i = t41
        lw       $t0, -176($fp)
        sw       $t0, -148($fp)
        # goto L1
        j        main.L1
main.L3:
        # local_int total   (en -180($fp))
        # t42 = 0
        li       $t0, 0
        sw       $t0, -184($fp)
        # t43 = lista[t42]
        la       $t8, g_lista                # direccion base de lista
        lw       $t9, -184($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -188($fp)
        # t44 = 1
        li       $t0, 1
        sw       $t0, -192($fp)
        # t45 = lista[t44]
        la       $t8, g_lista                # direccion base de lista
        lw       $t9, -192($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -196($fp)
        # t46 = t43 + t45
        lw       $t0, -188($fp)
        lw       $t1, -196($fp)
        add      $t2, $t0, $t1
        sw       $t2, -200($fp)
        # t47 = 2
        li       $t0, 2
        sw       $t0, -204($fp)
        # t48 = lista[t47]
        la       $t8, g_lista                # direccion base de lista
        lw       $t9, -204($fp)
        sll      $t9, $t9, 2                 # indice * 4
        add      $t8, $t8, $t9
        lw       $t2, 0($t8)                 # leer el elemento
        sw       $t2, -208($fp)
        # t49 = t46 + t48
        lw       $t0, -200($fp)
        lw       $t1, -208($fp)
        add      $t2, $t0, $t1
        sw       $t2, -212($fp)
        # total = t49
        lw       $t0, -212($fp)
        sw       $t0, -180($fp)
        # t50 = total
        lw       $t0, -180($fp)
        sw       $t0, -216($fp)
        # write t50
        lw       $a0, -216($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t51 = "\n"
        la       $t0, str_2
        sw       $t0, -220($fp)
        # write t51
        lw       $a0, -220($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t52 = "Indique una letra: "
        la       $t0, str_7
        sw       $t0, -224($fp)
        # write t52
        lw       $a0, -224($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_char letra   (en -228($fp))
        # read letra
        li       $v0, 12                     # leer char
        syscall
        sw       $v0, -228($fp)
        # local_boolean esS   (en -232($fp))
        # t53 = letra
        lw       $t0, -228($fp)
        sw       $t0, -236($fp)
        # t54 = 's'
        li       $t0, 115
        sw       $t0, -240($fp)
        # t55 = t53 == t54
        lw       $t0, -236($fp)
        lw       $t1, -240($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -244($fp)
        # esS = t55
        lw       $t0, -244($fp)
        sw       $t0, -232($fp)
        # t56 = esS
        lw       $t0, -232($fp)
        sw       $t0, -248($fp)
        # write t56
        lw       $t0, -248($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.2
        la       $a0, str_true
bool.2:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t57 = "\n"
        la       $t0, str_2
        sw       $t0, -252($fp)
        # write t57
        lw       $a0, -252($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t58 = "Adios, companero\n"
        la       $t0, str_8
        sw       $t0, -256($fp)
        # write t58
        lw       $a0, -256($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t59 = "a\tb\n"
        la       $t0, str_9
        sw       $t0, -260($fp)
        # write t59
        lw       $a0, -260($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_string s   (en -264($fp))
        # t60 = "texto con | y ? y ? adentro"
        la       $t0, str_10
        sw       $t0, -268($fp)
        # s = t60
        lw       $t0, -268($fp)
        sw       $t0, -264($fp)
        # t61 = s
        lw       $t0, -264($fp)
        sw       $t0, -272($fp)
        # write t61
        lw       $a0, -272($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t62 = "\n"
        la       $t0, str_2
        sw       $t0, -276($fp)
        # write t62
        lw       $a0, -276($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t63 = -5
        li       $t0, -5
        sw       $t0, -280($fp)
        # write t63
        lw       $a0, -280($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t64 = "\n"
        la       $t0, str_2
        sw       $t0, -284($fp)
        # write t64
        lw       $a0, -284($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t65 = -2.25
        li.s     $f4, -2.25
        s.s      $f4, -288($fp)
        # write t65
        l.s      $f12, -288($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t66 = "\n"
        la       $t0, str_2
        sw       $t0, -292($fp)
        # write t66
        lw       $a0, -292($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t67 = true
        li       $t0, 1
        sw       $t0, -296($fp)
        # write t67
        lw       $t0, -296($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.3
        la       $a0, str_true
bool.3:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t68 = "\n"
        la       $t0, str_2
        sw       $t0, -300($fp)
        # write t68
        lw       $a0, -300($fp)
        li       $v0, 4                      # imprimir string
        syscall
fin.main:
        move     $sp, $fp                    # liberar el marco
        lw       $fp, 0($sp)
        lw       $ra, 4($sp)
        addi     $sp, $sp, 8
        li       $v0, 10                     # fin del programa (exit)
        syscall

