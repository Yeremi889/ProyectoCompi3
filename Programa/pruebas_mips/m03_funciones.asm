# ==========================================================
# Codigo MIPS generado por el compilador (Proyecto 3)
# Fuente: m03_funciones.txt
# Se ejecuta en QtSpim: el programa empieza en main.
# ==========================================================

        .data
# ---- variables globales ----
g_contador:              .word 0        # int contador
g_escala:                .float 0.0     # float escala
g_nl:                    .word 0        # string nl
# ---- cadenas ----
str_true:                .asciiz "true"
str_false:               .asciiz "false"
str_1:                   .asciiz "\n"
str_2:                   .asciiz "Gerny"
str_3:                   .asciiz "fin"
str_4:                   .asciiz "Hola "

        .text
        .globl main

# ----------------------------------------------------------
# void principal()   procedimiento principal
# marco: 360 bytes de locales y temporales
# ----------------------------------------------------------
main:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -360              # reservar locales, arreglos y temporales
        # valores iniciales de las variables globales
        # t1 = 0
        li       $t0, 0
        sw       $t0, -4($fp)
        # contador = t1
        lw       $t0, -4($fp)
        sw       $t0, g_contador
        # t2 = 1.5
        li.s     $f4, 1.5
        s.s      $f4, -8($fp)
        # escala = t2
        l.s      $f4, -8($fp)
        s.s      $f4, g_escala
        # t3 = "\n"
        la       $t0, str_1
        sw       $t0, -12($fp)
        # nl = t3
        lw       $t0, -12($fp)
        sw       $t0, g_nl
        # cuerpo del procedimiento principal
        # local_int r   (en -16($fp))
        # t97 = 3
        li       $t0, 3
        sw       $t0, -20($fp)
        # t98 = 4
        li       $t0, 4
        sw       $t0, -24($fp)
        # param t97   (se mete en la pila al hacer el call)
        # param t98   (se mete en la pila al hacer el call)
        # t99 = call suma, 2
        lw       $t0, -20($fp)
        addi     $sp, $sp, -4                # argumento 1 de suma
        sw       $t0, 0($sp)
        lw       $t0, -24($fp)
        addi     $sp, $sp, -4                # argumento 2 de suma
        sw       $t0, 0($sp)
        jal      fn_suma                     # llamar a suma
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -28($fp)
        # r = t99
        lw       $t0, -28($fp)
        sw       $t0, -16($fp)
        # t100 = r
        lw       $t0, -16($fp)
        sw       $t0, -32($fp)
        # write t100
        lw       $a0, -32($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t101 = nl
        lw       $t0, g_nl
        sw       $t0, -36($fp)
        # write t101
        lw       $a0, -36($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t102 = 6
        li       $t0, 6
        sw       $t0, -40($fp)
        # param t102   (se mete en la pila al hacer el call)
        # t103 = call factorial, 1
        lw       $t0, -40($fp)
        addi     $sp, $sp, -4                # argumento 1 de factorial
        sw       $t0, 0($sp)
        jal      fn_factorial                # llamar a factorial
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -44($fp)
        # r = t103
        lw       $t0, -44($fp)
        sw       $t0, -16($fp)
        # t104 = r
        lw       $t0, -16($fp)
        sw       $t0, -48($fp)
        # write t104
        lw       $a0, -48($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t105 = nl
        lw       $t0, g_nl
        sw       $t0, -52($fp)
        # write t105
        lw       $a0, -52($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t106 = 15
        li       $t0, 15
        sw       $t0, -56($fp)
        # param t106   (se mete en la pila al hacer el call)
        # t107 = call fibonacci, 1
        lw       $t0, -56($fp)
        addi     $sp, $sp, -4                # argumento 1 de fibonacci
        sw       $t0, 0($sp)
        jal      fn_fibonacci                # llamar a fibonacci
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -60($fp)
        # r = t107
        lw       $t0, -60($fp)
        sw       $t0, -16($fp)
        # t108 = r
        lw       $t0, -16($fp)
        sw       $t0, -64($fp)
        # write t108
        lw       $a0, -64($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t109 = nl
        lw       $t0, g_nl
        sw       $t0, -68($fp)
        # write t109
        lw       $a0, -68($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t110 = 1
        li       $t0, 1
        sw       $t0, -72($fp)
        # t111 = 2
        li       $t0, 2
        sw       $t0, -76($fp)
        # t112 = 3
        li       $t0, 3
        sw       $t0, -80($fp)
        # t113 = 4
        li       $t0, 4
        sw       $t0, -84($fp)
        # t114 = 5
        li       $t0, 5
        sw       $t0, -88($fp)
        # t115 = 6
        li       $t0, 6
        sw       $t0, -92($fp)
        # param t110   (se mete en la pila al hacer el call)
        # param t111   (se mete en la pila al hacer el call)
        # param t112   (se mete en la pila al hacer el call)
        # param t113   (se mete en la pila al hacer el call)
        # param t114   (se mete en la pila al hacer el call)
        # param t115   (se mete en la pila al hacer el call)
        # t116 = call ponderado, 6
        lw       $t0, -72($fp)
        addi     $sp, $sp, -4                # argumento 1 de ponderado
        sw       $t0, 0($sp)
        lw       $t0, -76($fp)
        addi     $sp, $sp, -4                # argumento 2 de ponderado
        sw       $t0, 0($sp)
        lw       $t0, -80($fp)
        addi     $sp, $sp, -4                # argumento 3 de ponderado
        sw       $t0, 0($sp)
        lw       $t0, -84($fp)
        addi     $sp, $sp, -4                # argumento 4 de ponderado
        sw       $t0, 0($sp)
        lw       $t0, -88($fp)
        addi     $sp, $sp, -4                # argumento 5 de ponderado
        sw       $t0, 0($sp)
        lw       $t0, -92($fp)
        addi     $sp, $sp, -4                # argumento 6 de ponderado
        sw       $t0, 0($sp)
        jal      fn_ponderado                # llamar a ponderado
        addi     $sp, $sp, 24                # sacar los argumentos de la pila
        sw       $v0, -96($fp)
        # r = t116
        lw       $t0, -96($fp)
        sw       $t0, -16($fp)
        # t117 = r
        lw       $t0, -16($fp)
        sw       $t0, -100($fp)
        # write t117
        lw       $a0, -100($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t118 = nl
        lw       $t0, g_nl
        sw       $t0, -104($fp)
        # write t118
        lw       $a0, -104($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t119 = 1
        li       $t0, 1
        sw       $t0, -108($fp)
        # t120 = 2
        li       $t0, 2
        sw       $t0, -112($fp)
        # param t119   (se mete en la pila al hacer el call)
        # param t120   (se mete en la pila al hacer el call)
        # t121 = call suma, 2
        lw       $t0, -108($fp)
        addi     $sp, $sp, -4                # argumento 1 de suma
        sw       $t0, 0($sp)
        lw       $t0, -112($fp)
        addi     $sp, $sp, -4                # argumento 2 de suma
        sw       $t0, 0($sp)
        jal      fn_suma                     # llamar a suma
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -116($fp)
        # t122 = 4
        li       $t0, 4
        sw       $t0, -120($fp)
        # param t122   (se mete en la pila al hacer el call)
        # t123 = call factorial, 1
        lw       $t0, -120($fp)
        addi     $sp, $sp, -4                # argumento 1 de factorial
        sw       $t0, 0($sp)
        jal      fn_factorial                # llamar a factorial
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -124($fp)
        # param t121   (se mete en la pila al hacer el call)
        # param t123   (se mete en la pila al hacer el call)
        # t124 = call suma, 2
        lw       $t0, -116($fp)
        addi     $sp, $sp, -4                # argumento 1 de suma
        sw       $t0, 0($sp)
        lw       $t0, -124($fp)
        addi     $sp, $sp, -4                # argumento 2 de suma
        sw       $t0, 0($sp)
        jal      fn_suma                     # llamar a suma
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -128($fp)
        # r = t124
        lw       $t0, -128($fp)
        sw       $t0, -16($fp)
        # t125 = r
        lw       $t0, -16($fp)
        sw       $t0, -132($fp)
        # write t125
        lw       $a0, -132($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t126 = nl
        lw       $t0, g_nl
        sw       $t0, -136($fp)
        # write t126
        lw       $a0, -136($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_float v   (en -140($fp))
        # t127 = 2.0
        li.s     $f4, 2.0
        s.s      $f4, -144($fp)
        # t128 = 3
        li       $t0, 3
        sw       $t0, -148($fp)
        # param t127   (se mete en la pila al hacer el call)
        # param t128   (se mete en la pila al hacer el call)
        # t129 = call escalar, 2
        l.s      $f4, -144($fp)
        addi     $sp, $sp, -4                # argumento 1 de escalar
        s.s      $f4, 0($sp)
        lw       $t0, -148($fp)
        addi     $sp, $sp, -4                # argumento 2 de escalar
        sw       $t0, 0($sp)
        jal      fn_escalar                  # llamar a escalar
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        s.s      $f0, -152($fp)
        # v = t129
        l.s      $f4, -152($fp)
        s.s      $f4, -140($fp)
        # t130 = v
        l.s      $f4, -140($fp)
        s.s      $f4, -156($fp)
        # write t130
        l.s      $f12, -156($fp)
        li       $v0, 2                      # imprimir float
        syscall
        # t131 = nl
        lw       $t0, g_nl
        sw       $t0, -160($fp)
        # write t131
        lw       $a0, -160($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_boolean par   (en -164($fp))
        # t132 = 10
        li       $t0, 10
        sw       $t0, -168($fp)
        # param t132   (se mete en la pila al hacer el call)
        # t133 = call esPar, 1
        lw       $t0, -168($fp)
        addi     $sp, $sp, -4                # argumento 1 de esPar
        sw       $t0, 0($sp)
        jal      fn_esPar                    # llamar a esPar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -172($fp)
        # par = t133
        lw       $t0, -172($fp)
        sw       $t0, -164($fp)
        # t134 = par
        lw       $t0, -164($fp)
        sw       $t0, -176($fp)
        # write t134
        lw       $t0, -176($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.1
        la       $a0, str_true
bool.1:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t135 = nl
        lw       $t0, g_nl
        sw       $t0, -180($fp)
        # write t135
        lw       $a0, -180($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t136 = 7
        li       $t0, 7
        sw       $t0, -184($fp)
        # param t136   (se mete en la pila al hacer el call)
        # t137 = call esPar, 1
        lw       $t0, -184($fp)
        addi     $sp, $sp, -4                # argumento 1 de esPar
        sw       $t0, 0($sp)
        jal      fn_esPar                    # llamar a esPar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -188($fp)
        # par = t137
        lw       $t0, -188($fp)
        sw       $t0, -164($fp)
        # t138 = par
        lw       $t0, -164($fp)
        sw       $t0, -192($fp)
        # write t138
        lw       $t0, -192($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.2
        la       $a0, str_true
bool.2:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t139 = nl
        lw       $t0, g_nl
        sw       $t0, -196($fp)
        # write t139
        lw       $a0, -196($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_char c   (en -200($fp))
        # t140 = 'a'
        li       $t0, 97
        sw       $t0, -204($fp)
        # param t140   (se mete en la pila al hacer el call)
        # t141 = call siguiente, 1
        lw       $t0, -204($fp)
        addi     $sp, $sp, -4                # argumento 1 de siguiente
        sw       $t0, 0($sp)
        jal      fn_siguiente                # llamar a siguiente
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -208($fp)
        # c = t141
        lw       $t0, -208($fp)
        sw       $t0, -200($fp)
        # t142 = c
        lw       $t0, -200($fp)
        sw       $t0, -212($fp)
        # t143 = 'b'
        li       $t0, 98
        sw       $t0, -216($fp)
        # t144 = t142 == t143
        lw       $t0, -212($fp)
        lw       $t1, -216($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -220($fp)
        # par = t144
        lw       $t0, -220($fp)
        sw       $t0, -164($fp)
        # t145 = par
        lw       $t0, -164($fp)
        sw       $t0, -224($fp)
        # write t145
        lw       $t0, -224($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.3
        la       $a0, str_true
bool.3:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t146 = nl
        lw       $t0, g_nl
        sw       $t0, -228($fp)
        # write t146
        lw       $a0, -228($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t147 = 'q'
        li       $t0, 113
        sw       $t0, -232($fp)
        # param t147   (se mete en la pila al hacer el call)
        # t148 = call siguiente, 1
        lw       $t0, -232($fp)
        addi     $sp, $sp, -4                # argumento 1 de siguiente
        sw       $t0, 0($sp)
        jal      fn_siguiente                # llamar a siguiente
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -236($fp)
        # c = t148
        lw       $t0, -236($fp)
        sw       $t0, -200($fp)
        # t149 = c
        lw       $t0, -200($fp)
        sw       $t0, -240($fp)
        # t150 = 'z'
        li       $t0, 122
        sw       $t0, -244($fp)
        # t151 = t149 == t150
        lw       $t0, -240($fp)
        lw       $t1, -244($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -248($fp)
        # par = t151
        lw       $t0, -248($fp)
        sw       $t0, -164($fp)
        # t152 = par
        lw       $t0, -164($fp)
        sw       $t0, -252($fp)
        # write t152
        lw       $t0, -252($fp)
        la       $a0, str_false
        beq      $t0, $zero, bool.4
        la       $a0, str_true
bool.4:
        li       $v0, 4                      # imprimir true o false
        syscall
        # t153 = nl
        lw       $t0, g_nl
        sw       $t0, -256($fp)
        # write t153
        lw       $a0, -256($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # local_int veces   (en -260($fp))
        # t154 = 5
        li       $t0, 5
        sw       $t0, -264($fp)
        # veces = t154
        lw       $t0, -264($fp)
        sw       $t0, -260($fp)
        # t155 = veces
        lw       $t0, -260($fp)
        sw       $t0, -268($fp)
        # param t155   (se mete en la pila al hacer el call)
        # t156 = call contar, 1
        lw       $t0, -268($fp)
        addi     $sp, $sp, -4                # argumento 1 de contar
        sw       $t0, 0($sp)
        jal      fn_contar                   # llamar a contar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -272($fp)
        # t157 = 2
        li       $t0, 2
        sw       $t0, -276($fp)
        # param t157   (se mete en la pila al hacer el call)
        # t158 = call contar, 1
        lw       $t0, -276($fp)
        addi     $sp, $sp, -4                # argumento 1 de contar
        sw       $t0, 0($sp)
        jal      fn_contar                   # llamar a contar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -280($fp)
        # r = t158
        lw       $t0, -280($fp)
        sw       $t0, -16($fp)
        # t159 = r
        lw       $t0, -16($fp)
        sw       $t0, -284($fp)
        # write t159
        lw       $a0, -284($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t160 = nl
        lw       $t0, g_nl
        sw       $t0, -288($fp)
        # write t160
        lw       $a0, -288($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t161 = veces
        lw       $t0, -260($fp)
        sw       $t0, -292($fp)
        # write t161
        lw       $a0, -292($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t162 = nl
        lw       $t0, g_nl
        sw       $t0, -296($fp)
        # write t162
        lw       $a0, -296($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t163 = "Gerny"
        la       $t0, str_2
        sw       $t0, -300($fp)
        # param t163   (se mete en la pila al hacer el call)
        # t164 = call saludar, 1
        lw       $t0, -300($fp)
        addi     $sp, $sp, -4                # argumento 1 de saludar
        sw       $t0, 0($sp)
        jal      fn_saludar                  # llamar a saludar
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -304($fp)
        # t165 = 7
        li       $t0, 7
        sw       $t0, -308($fp)
        # t166 = 30
        li       $t0, 30
        sw       $t0, -312($fp)
        # param t165   (se mete en la pila al hacer el call)
        # param t166   (se mete en la pila al hacer el call)
        # t167 = call buscarMultiplo, 2
        lw       $t0, -308($fp)
        addi     $sp, $sp, -4                # argumento 1 de buscarMultiplo
        sw       $t0, 0($sp)
        lw       $t0, -312($fp)
        addi     $sp, $sp, -4                # argumento 2 de buscarMultiplo
        sw       $t0, 0($sp)
        jal      fn_buscarMultiplo           # llamar a buscarMultiplo
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -316($fp)
        # r = t167
        lw       $t0, -316($fp)
        sw       $t0, -16($fp)
        # t168 = r
        lw       $t0, -16($fp)
        sw       $t0, -320($fp)
        # write t168
        lw       $a0, -320($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t169 = nl
        lw       $t0, g_nl
        sw       $t0, -324($fp)
        # write t169
        lw       $a0, -324($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t170 = 40
        li       $t0, 40
        sw       $t0, -328($fp)
        # t171 = 30
        li       $t0, 30
        sw       $t0, -332($fp)
        # param t170   (se mete en la pila al hacer el call)
        # param t171   (se mete en la pila al hacer el call)
        # t172 = call buscarMultiplo, 2
        lw       $t0, -328($fp)
        addi     $sp, $sp, -4                # argumento 1 de buscarMultiplo
        sw       $t0, 0($sp)
        lw       $t0, -332($fp)
        addi     $sp, $sp, -4                # argumento 2 de buscarMultiplo
        sw       $t0, 0($sp)
        jal      fn_buscarMultiplo           # llamar a buscarMultiplo
        addi     $sp, $sp, 8                 # sacar los argumentos de la pila
        sw       $v0, -336($fp)
        # r = t172
        lw       $t0, -336($fp)
        sw       $t0, -16($fp)
        # t173 = r
        lw       $t0, -16($fp)
        sw       $t0, -340($fp)
        # write t173
        lw       $a0, -340($fp)
        li       $v0, 1                      # imprimir int
        syscall
        # t174 = nl
        lw       $t0, g_nl
        sw       $t0, -344($fp)
        # write t174
        lw       $a0, -344($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t175 = 3
        li       $t0, 3
        sw       $t0, -348($fp)
        # param t175   (se mete en la pila al hacer el call)
        # t176 = call factorial, 1
        lw       $t0, -348($fp)
        addi     $sp, $sp, -4                # argumento 1 de factorial
        sw       $t0, 0($sp)
        jal      fn_factorial                # llamar a factorial
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -352($fp)
        # t177 = "fin"
        la       $t0, str_3
        sw       $t0, -356($fp)
        # write t177
        lw       $a0, -356($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t178 = nl
        lw       $t0, g_nl
        sw       $t0, -360($fp)
        # write t178
        lw       $a0, -360($fp)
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
        # t4 = a
        lw       $t0, 12($fp)
        sw       $t0, -4($fp)
        # t5 = b
        lw       $t0, 8($fp)
        sw       $t0, -8($fp)
        # t6 = t4 + t5
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        add      $t2, $t0, $t1
        sw       $t2, -12($fp)
        # return t6
        lw       $v0, -12($fp)
        j        fin.fn_suma                 # salir de suma
fin.fn_suma:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int factorial(n)
# marco: 40 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_factorial:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -40               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # t7 = n
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t8 = 1
        li       $t0, 1
        sw       $t0, -8($fp)
        # t9 = t7 <= t8
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t9 goto L1
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_factorial.L1 # saltar si es verdadero
        # goto L2
        j        fn_factorial.L2
fn_factorial.L1:
        # t10 = 1
        li       $t0, 1
        sw       $t0, -16($fp)
        # return t10
        lw       $v0, -16($fp)
        j        fin.fn_factorial            # salir de factorial
fn_factorial.L2:
fn_factorial.L3:
        # t11 = n
        lw       $t0, 8($fp)
        sw       $t0, -20($fp)
        # t12 = n
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t13 = 1
        li       $t0, 1
        sw       $t0, -28($fp)
        # t14 = t12 - t13
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -32($fp)
        # param t14   (se mete en la pila al hacer el call)
        # t15 = call factorial, 1
        lw       $t0, -32($fp)
        addi     $sp, $sp, -4                # argumento 1 de factorial
        sw       $t0, 0($sp)
        jal      fn_factorial                # llamar a factorial
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -36($fp)
        # t16 = t11 * t15
        lw       $t0, -20($fp)
        lw       $t1, -36($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -40($fp)
        # return t16
        lw       $v0, -40($fp)
        j        fin.fn_factorial            # salir de factorial
fin.fn_factorial:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int fibonacci(n)
# marco: 52 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_fibonacci:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -52               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # t17 = n
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t18 = 2
        li       $t0, 2
        sw       $t0, -8($fp)
        # t19 = t17 < t18
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t19 goto L4
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_fibonacci.L4 # saltar si es verdadero
        # goto L5
        j        fn_fibonacci.L5
fn_fibonacci.L4:
        # t20 = n
        lw       $t0, 8($fp)
        sw       $t0, -16($fp)
        # return t20
        lw       $v0, -16($fp)
        j        fin.fn_fibonacci            # salir de fibonacci
fn_fibonacci.L5:
fn_fibonacci.L6:
        # t21 = n
        lw       $t0, 8($fp)
        sw       $t0, -20($fp)
        # t22 = 1
        li       $t0, 1
        sw       $t0, -24($fp)
        # t23 = t21 - t22
        lw       $t0, -20($fp)
        lw       $t1, -24($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -28($fp)
        # param t23   (se mete en la pila al hacer el call)
        # t24 = call fibonacci, 1
        lw       $t0, -28($fp)
        addi     $sp, $sp, -4                # argumento 1 de fibonacci
        sw       $t0, 0($sp)
        jal      fn_fibonacci                # llamar a fibonacci
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -32($fp)
        # t25 = n
        lw       $t0, 8($fp)
        sw       $t0, -36($fp)
        # t26 = 2
        li       $t0, 2
        sw       $t0, -40($fp)
        # t27 = t25 - t26
        lw       $t0, -36($fp)
        lw       $t1, -40($fp)
        sub      $t2, $t0, $t1
        sw       $t2, -44($fp)
        # param t27   (se mete en la pila al hacer el call)
        # t28 = call fibonacci, 1
        lw       $t0, -44($fp)
        addi     $sp, $sp, -4                # argumento 1 de fibonacci
        sw       $t0, 0($sp)
        jal      fn_fibonacci                # llamar a fibonacci
        addi     $sp, $sp, 4                 # sacar los argumentos de la pila
        sw       $v0, -48($fp)
        # t29 = t24 + t28
        lw       $t0, -32($fp)
        lw       $t1, -48($fp)
        add      $t2, $t0, $t1
        sw       $t2, -52($fp)
        # return t29
        lw       $v0, -52($fp)
        j        fin.fn_fibonacci            # salir de fibonacci
fin.fn_fibonacci:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int ponderado(a, b, c, d, e, f)
# marco: 84 bytes de locales y temporales, a en 28($fp), b en 24($fp), c en 20($fp), d en 16($fp), e en 12($fp), f en 8($fp)
# ----------------------------------------------------------
fn_ponderado:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -84               # reservar locales, arreglos y temporales
        # param_int a   (en 28($fp))
        # param_int b   (en 24($fp))
        # param_int c   (en 20($fp))
        # param_int d   (en 16($fp))
        # param_int e   (en 12($fp))
        # param_int f   (en 8($fp))
        # t30 = a
        lw       $t0, 28($fp)
        sw       $t0, -4($fp)
        # t31 = b
        lw       $t0, 24($fp)
        sw       $t0, -8($fp)
        # t32 = 10
        li       $t0, 10
        sw       $t0, -12($fp)
        # t33 = t31 * t32
        lw       $t0, -8($fp)
        lw       $t1, -12($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -16($fp)
        # t34 = t30 + t33
        lw       $t0, -4($fp)
        lw       $t1, -16($fp)
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # t35 = c
        lw       $t0, 20($fp)
        sw       $t0, -24($fp)
        # t36 = 100
        li       $t0, 100
        sw       $t0, -28($fp)
        # t37 = t35 * t36
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -32($fp)
        # t38 = t34 + t37
        lw       $t0, -20($fp)
        lw       $t1, -32($fp)
        add      $t2, $t0, $t1
        sw       $t2, -36($fp)
        # t39 = d
        lw       $t0, 16($fp)
        sw       $t0, -40($fp)
        # t40 = 1000
        li       $t0, 1000
        sw       $t0, -44($fp)
        # t41 = t39 * t40
        lw       $t0, -40($fp)
        lw       $t1, -44($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -48($fp)
        # t42 = t38 + t41
        lw       $t0, -36($fp)
        lw       $t1, -48($fp)
        add      $t2, $t0, $t1
        sw       $t2, -52($fp)
        # t43 = e
        lw       $t0, 12($fp)
        sw       $t0, -56($fp)
        # t44 = 10000
        li       $t0, 10000
        sw       $t0, -60($fp)
        # t45 = t43 * t44
        lw       $t0, -56($fp)
        lw       $t1, -60($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -64($fp)
        # t46 = t42 + t45
        lw       $t0, -52($fp)
        lw       $t1, -64($fp)
        add      $t2, $t0, $t1
        sw       $t2, -68($fp)
        # t47 = f
        lw       $t0, 8($fp)
        sw       $t0, -72($fp)
        # t48 = 100000
        li       $t0, 100000
        sw       $t0, -76($fp)
        # t49 = t47 * t48
        lw       $t0, -72($fp)
        lw       $t1, -76($fp)
        mul      $t2, $t0, $t1
        sw       $t2, -80($fp)
        # t50 = t46 + t49
        lw       $t0, -68($fp)
        lw       $t1, -80($fp)
        add      $t2, $t0, $t1
        sw       $t2, -84($fp)
        # return t50
        lw       $v0, -84($fp)
        j        fin.fn_ponderado            # salir de ponderado
fin.fn_ponderado:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# float escalar(v, veces)
# marco: 52 bytes de locales y temporales, v en 12($fp), veces en 8($fp)
# ----------------------------------------------------------
fn_escalar:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -52               # reservar locales, arreglos y temporales
        # param_float v   (en 12($fp))
        # param_int veces   (en 8($fp))
        # local_float r   (en -4($fp))
        # t51 = v
        l.s      $f4, 12($fp)
        s.s      $f4, -8($fp)
        # r = t51
        l.s      $f4, -8($fp)
        s.s      $f4, -4($fp)
        # local_int i   (en -12($fp))
        # t52 = 1
        li       $t0, 1
        sw       $t0, -16($fp)
        # i = t52
        lw       $t0, -16($fp)
        sw       $t0, -12($fp)
fn_escalar.L7:
        # t53 = i
        lw       $t0, -12($fp)
        sw       $t0, -20($fp)
        # t54 = veces
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t55 = t53 < t54
        lw       $t0, -20($fp)
        lw       $t1, -24($fp)
        slt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -28($fp)
        # if t55 goto L8
        lw       $t0, -28($fp)
        bne      $t0, $zero, fn_escalar.L8   # saltar si es verdadero
        # goto L9
        j        fn_escalar.L9
fn_escalar.L8:
        # t56 = r
        l.s      $f4, -4($fp)
        s.s      $f4, -32($fp)
        # t57 = escala
        l.s      $f4, g_escala
        s.s      $f4, -36($fp)
        # t58 = t56 * t57
        l.s      $f4, -32($fp)
        l.s      $f6, -36($fp)
        mul.s    $f8, $f4, $f6
        s.s      $f8, -40($fp)
        # r = t58
        l.s      $f4, -40($fp)
        s.s      $f4, -4($fp)
        # t59 = i
        lw       $t0, -12($fp)
        sw       $t0, -44($fp)
        # t60 = t59 + 1
        lw       $t0, -44($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -48($fp)
        # i = t60
        lw       $t0, -48($fp)
        sw       $t0, -12($fp)
        # goto L7
        j        fn_escalar.L7
fn_escalar.L9:
        # t61 = r
        l.s      $f4, -4($fp)
        s.s      $f4, -52($fp)
        # return t61
        l.s      $f0, -52($fp)
        j        fin.fn_escalar              # salir de escalar
fin.fn_escalar:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# boolean esPar(n)
# marco: 20 bytes de locales y temporales, n en 8($fp)
# ----------------------------------------------------------
fn_esPar:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -20               # reservar locales, arreglos y temporales
        # param_int n   (en 8($fp))
        # t62 = n
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t63 = 2
        li       $t0, 2
        sw       $t0, -8($fp)
        # t64 = t62 % t63
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -12($fp)
        # t65 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # t66 = t64 == t65
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # return t66
        lw       $v0, -20($fp)
        j        fin.fn_esPar                # salir de esPar
fin.fn_esPar:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# char siguiente(c)
# marco: 20 bytes de locales y temporales, c en 8($fp)
# ----------------------------------------------------------
fn_siguiente:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -20               # reservar locales, arreglos y temporales
        # param_char c   (en 8($fp))
        # t67 = c
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t68 = 'a'
        li       $t0, 97
        sw       $t0, -8($fp)
        # t69 = t67 == t68
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t69 goto L10
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_siguiente.L10 # saltar si es verdadero
        # goto L11
        j        fn_siguiente.L11
fn_siguiente.L10:
        # t70 = 'b'
        li       $t0, 98
        sw       $t0, -16($fp)
        # return t70
        lw       $v0, -16($fp)
        j        fin.fn_siguiente            # salir de siguiente
fn_siguiente.L11:
fn_siguiente.L12:
        # t71 = 'z'
        li       $t0, 122
        sw       $t0, -20($fp)
        # return t71
        lw       $v0, -20($fp)
        j        fin.fn_siguiente            # salir de siguiente
fin.fn_siguiente:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int contar(veces)
# marco: 32 bytes de locales y temporales, veces en 8($fp)
# ----------------------------------------------------------
fn_contar:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -32               # reservar locales, arreglos y temporales
        # param_int veces   (en 8($fp))
fn_contar.L13:
        # t72 = veces
        lw       $t0, 8($fp)
        sw       $t0, -4($fp)
        # t73 = 0
        li       $t0, 0
        sw       $t0, -8($fp)
        # t74 = t72 > t73
        lw       $t0, -4($fp)
        lw       $t1, -8($fp)
        sgt      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -12($fp)
        # if t74 goto L14
        lw       $t0, -12($fp)
        bne      $t0, $zero, fn_contar.L14   # saltar si es verdadero
        # goto L15
        j        fn_contar.L15
fn_contar.L14:
        # t75 = contador
        lw       $t0, g_contador
        sw       $t0, -16($fp)
        # t76 = t75 + 1
        lw       $t0, -16($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -20($fp)
        # contador = t76
        lw       $t0, -20($fp)
        sw       $t0, g_contador
        # t77 = veces
        lw       $t0, 8($fp)
        sw       $t0, -24($fp)
        # t78 = t77 - 1
        lw       $t0, -24($fp)
        li       $t1, 1
        sub      $t2, $t0, $t1
        sw       $t2, -28($fp)
        # veces = t78
        lw       $t0, -28($fp)
        sw       $t0, 8($fp)
        # goto L13
        j        fn_contar.L13
fn_contar.L15:
        # t79 = contador
        lw       $t0, g_contador
        sw       $t0, -32($fp)
        # return t79
        lw       $v0, -32($fp)
        j        fin.fn_contar               # salir de contar
fin.fn_contar:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int saludar(nombre)
# marco: 16 bytes de locales y temporales, nombre en 8($fp)
# ----------------------------------------------------------
fn_saludar:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -16               # reservar locales, arreglos y temporales
        # param_string nombre   (en 8($fp))
        # t80 = "Hola "
        la       $t0, str_4
        sw       $t0, -4($fp)
        # write t80
        lw       $a0, -4($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t81 = nombre
        lw       $t0, 8($fp)
        sw       $t0, -8($fp)
        # write t81
        lw       $a0, -8($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t82 = nl
        lw       $t0, g_nl
        sw       $t0, -12($fp)
        # write t82
        lw       $a0, -12($fp)
        li       $v0, 4                      # imprimir string
        syscall
        # t83 = 0
        li       $t0, 0
        sw       $t0, -16($fp)
        # return t83
        lw       $v0, -16($fp)
        j        fin.fn_saludar              # salir de saludar
fin.fn_saludar:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

# ----------------------------------------------------------
# int buscarMultiplo(base, limite)
# marco: 56 bytes de locales y temporales, base en 12($fp), limite en 8($fp)
# ----------------------------------------------------------
fn_buscarMultiplo:
        addi     $sp, $sp, -8                # espacio para $ra y el $fp del llamador
        sw       $ra, 4($sp)                 # guardar direccion de retorno
        sw       $fp, 0($sp)                 # guardar enlace de control ($fp anterior)
        move     $fp, $sp                    # $fp apunta al marco de esta funcion
        addi     $sp, $sp, -56               # reservar locales, arreglos y temporales
        # param_int base   (en 12($fp))
        # param_int limite   (en 8($fp))
        # local_int i   (en -4($fp))
        # t84 = 1
        li       $t0, 1
        sw       $t0, -8($fp)
        # i = t84
        lw       $t0, -8($fp)
        sw       $t0, -4($fp)
fn_buscarMultiplo.L16:
        # t85 = i
        lw       $t0, -4($fp)
        sw       $t0, -12($fp)
        # t86 = limite
        lw       $t0, 8($fp)
        sw       $t0, -16($fp)
        # t87 = t85 <= t86
        lw       $t0, -12($fp)
        lw       $t1, -16($fp)
        sle      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -20($fp)
        # if t87 goto L17
        lw       $t0, -20($fp)
        bne      $t0, $zero, fn_buscarMultiplo.L17 # saltar si es verdadero
        # goto L18
        j        fn_buscarMultiplo.L18
fn_buscarMultiplo.L17:
        # t88 = i
        lw       $t0, -4($fp)
        sw       $t0, -24($fp)
        # t89 = base
        lw       $t0, 12($fp)
        sw       $t0, -28($fp)
        # t90 = t88 % t89
        lw       $t0, -24($fp)
        lw       $t1, -28($fp)
        div      $t0, $t1                    # residuo
        mfhi     $t2                         # residuo (hi)
        sw       $t2, -32($fp)
        # t91 = 0
        li       $t0, 0
        sw       $t0, -36($fp)
        # t92 = t90 == t91
        lw       $t0, -32($fp)
        lw       $t1, -36($fp)
        seq      $t2, $t0, $t1               # 1 si se cumple, 0 si no
        sw       $t2, -40($fp)
        # if t92 goto L19
        lw       $t0, -40($fp)
        bne      $t0, $zero, fn_buscarMultiplo.L19 # saltar si es verdadero
        # goto L20
        j        fn_buscarMultiplo.L20
fn_buscarMultiplo.L19:
        # t93 = i
        lw       $t0, -4($fp)
        sw       $t0, -44($fp)
        # return t93
        lw       $v0, -44($fp)
        j        fin.fn_buscarMultiplo       # salir de buscarMultiplo
fn_buscarMultiplo.L20:
fn_buscarMultiplo.L21:
        # t94 = i
        lw       $t0, -4($fp)
        sw       $t0, -48($fp)
        # t95 = t94 + 1
        lw       $t0, -48($fp)
        li       $t1, 1
        add      $t2, $t0, $t1
        sw       $t2, -52($fp)
        # i = t95
        lw       $t0, -52($fp)
        sw       $t0, -4($fp)
        # goto L16
        j        fn_buscarMultiplo.L16
fn_buscarMultiplo.L18:
        # t96 = -1
        li       $t0, -1
        sw       $t0, -56($fp)
        # return t96
        lw       $v0, -56($fp)
        j        fin.fn_buscarMultiplo       # salir de buscarMultiplo
fin.fn_buscarMultiplo:
        move     $sp, $fp                    # liberar locales y temporales
        lw       $fp, 0($sp)                 # restaurar $fp del llamador
        lw       $ra, 4($sp)                 # restaurar direccion de retorno
        addi     $sp, $sp, 8
        jr       $ra                         # regresar al llamador

