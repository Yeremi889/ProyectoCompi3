package compilador;

/*
 * ============================================================================
 * TraductorInstrucciones.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : traducir a MIPS las instrucciones de tres direcciones de
 *                 expresiones y control: copias, operaciones aritmeticas,
 *                 relacionales, logicas y unarias, conversiones de tipo, saltos,
 *                 acceso a arreglos, read y write.
 * ENTRADAS      : una Instruccion (ya clasificada por LectorCodigoIntermedio).
 * SALIDAS       : las instrucciones MIPS, que escribe GeneradorMIPS.
 * RESTRICCIONES : el valor de cada operando se obtiene con generador.cargarEntero o
 *                 generador.cargarFlotante, y el resultado se guarda con
 *                 generador.guardarEntero o generador.guardarFlotante. Asi esta clase
 *                 no necesita saber si una variable esta en la pila o en .data.
 *                 - int, char y boolean usan los registros $t y las instrucciones
 *                   enteras (add, sub, mul, div, slt...).
 *                 - float usa los registros $f y las instrucciones de punto
 *                   flotante (add.s, sub.s, mul.s, div.s, c.lt.s...).
 *                 - si una operacion mezcla int y float, el int se convierte a float.
 *
 * Plantillas (iguales a las de la presentacion de generacion de codigo):
 *   if t1 goto L        ->  bne $t0, $zero, L
 *   ifFalse t1 goto L   ->  beq $t0, $zero, L
 *   goto L              ->  j L
 * ============================================================================
 */
public class TraductorInstrucciones {

    private final GeneradorMIPS g;

    public TraductorInstrucciones(GeneradorMIPS generador) {
        this.g = generador;
    }

    /*
     * traducir - Elige la traduccion segun la clase de instruccion.
     * ENTRADA : instruccion de expresion, control, arreglo, read o write.
     */
    public void traducir(Instruccion i) {
        switch (i.clase) {
            case COPIA:            copia(i); break;
            case BINARIA:          binaria(i); break;
            case UNARIA:           unaria(i); break;
            case CONVERSION:       conversion(i); break;
            case LEER_ARREGLO:     leerArreglo(i); break;
            case ESCRIBIR_ARREGLO: escribirArreglo(i); break;
            case SALTO:            g.linea("j", g.etiqueta(i.etiqueta), null); break;
            case SALTO_SI:         saltoCondicional(i, "bne", "si es verdadero"); break;
            case SALTO_SI_NO:      saltoCondicional(i, "beq", "si es falso"); break;
            case ESCRIBIR:         escribir(i); break;
            case LEER:             leer(i); break;
            default:               break;
        }
    }

    // ======================================================================
    // Copias y conversiones
    // ======================================================================

    /* x = y   (si alguno de los dos es float se usa un registro float) */
    private void copia(Instruccion i) {
        if (esFloat(g.tipoDestino(i.destino)) || esFloat(g.tipoDe(i.a))) {
            g.cargarFlotante("$f4", i.a);
            g.guardarFlotante("$f4", i.destino);
        } else {
            g.cargarEntero("$t0", i.a);
            g.guardarEntero("$t0", i.destino);
        }
    }

    /* t2 = (float) t1   o   t2 = (int) t1 */
    private void conversion(Instruccion i) {
        if (i.tipo == Tipo.FLOAT) {
            g.cargarFlotante("$f8", i.a);          // cargarFlotante convierte el int con cvt.s.w
            g.guardarFlotante("$f8", i.destino);
        } else {
            g.cargarEntero("$t2", i.a);            // cargarEntero convierte el float con cvt.w.s
            g.guardarEntero("$t2", i.destino);
        }
    }

    // ======================================================================
    // Operaciones binarias
    // ======================================================================

    /*
     * binaria - t3 = t1 op t2
     * REGLAS  : + - *   : int o float segun los operandos
     *           /       : division decimal, siempre en float (div.s)
     *           //      : division entera (div y mflo)
     *           %       : residuo (div y mfhi)
     *           ^       : potencia con un ciclo de multiplicaciones
     *           < <= > >= == != : comparaciones, el resultado es 1 o 0
     *           && ||   : and / or de valores 0 o 1
     */
    private void binaria(Instruccion i) {
        Tipo a = g.tipoDe(i.a), b = g.tipoDe(i.b);
        switch (i.operador) {
            case "+": case "-": case "*":
                if (esFloat(a) || esFloat(b)) aritmeticaFloat(i);
                else aritmeticaEntera(i);
                break;
            case "/":
                aritmeticaFloat(i);
                break;
            case "//": case "%":
                g.cargarEntero("$t0", i.a);
                g.cargarEntero("$t1", i.b);
                g.linea("div", "$t0, $t1", i.operador.equals("//") ? "division entera" : "residuo");
                g.linea(i.operador.equals("//") ? "mflo" : "mfhi", "$t2", i.operador.equals("//")
                        ? "cociente (lo)" : "residuo (hi)");
                g.guardarEntero("$t2", i.destino);
                break;
            case "^":
                potencia(i, esFloat(a));
                break;
            case "<": case "<=": case ">": case ">=": case "==": case "!=":
                if (esFloat(a) || esFloat(b)) comparacionFloat(i);
                else comparacionEntera(i);
                break;
            case "&&": case "||":
                g.cargarEntero("$t0", i.a);
                g.cargarEntero("$t1", i.b);
                g.linea(i.operador.equals("&&") ? "and" : "or", "$t2, $t0, $t1",
                        i.operador.equals("&&") ? "y logico" : "o logico");
                g.guardarEntero("$t2", i.destino);
                break;
            default:
                g.comentario("operador no soportado: " + i.operador);
        }
    }

    private void aritmeticaEntera(Instruccion i) {
        g.cargarEntero("$t0", i.a);
        g.cargarEntero("$t1", i.b);
        String operacion = i.operador.equals("+") ? "add" : i.operador.equals("-") ? "sub" : "mul";
        g.linea(operacion, "$t2, $t0, $t1", null);
        g.guardarEntero("$t2", i.destino);
    }

    private void aritmeticaFloat(Instruccion i) {
        g.cargarFlotante("$f4", i.a);
        g.cargarFlotante("$f6", i.b);
        String operacion;
        switch (i.operador) {
            case "+": operacion = "add.s"; break;
            case "-": operacion = "sub.s"; break;
            case "*": operacion = "mul.s"; break;
            default:  operacion = "div.s";
        }
        g.linea(operacion, "$f8, $f4, $f6", i.operador.equals("/") ? "division decimal" : null);
        g.guardarFlotante("$f8", i.destino);
    }

    /*
     * potencia - t3 = t1 ^ t2 (t2 es el exponente entero). Multiplica la base tantas veces
     *            como indica el exponente; con exponente 0 o negativo el resultado es 1.
     */
    private void potencia(Instruccion i, boolean baseFloat) {
        String ciclo = g.etiquetaInterna("pot");
        String fin = ciclo + ".fin";
        g.cargarEntero("$t1", i.b);                              // exponente
        if (baseFloat) {
            g.cargarFlotante("$f4", i.a);
            g.linea("li.s", "$f8, 1.0", "resultado = 1");
        } else {
            g.cargarEntero("$t0", i.a);
            g.linea("li", "$t2, 1", "resultado = 1");
        }
        g.etiquetaSuelta(ciclo);
        g.linea("blez", "$t1, " + fin, "termina cuando el exponente llega a 0");
        if (baseFloat) g.linea("mul.s", "$f8, $f8, $f4", "resultado = resultado * base");
        else g.linea("mul", "$t2, $t2, $t0", "resultado = resultado * base");
        g.linea("addi", "$t1, $t1, -1", "exponente - 1");
        g.linea("j", ciclo, null);
        g.etiquetaSuelta(fin);
        if (baseFloat) g.guardarFlotante("$f8", i.destino);
        else g.guardarEntero("$t2", i.destino);
    }

    /* Comparacion de int, char o boolean: slt, sle, sgt, sge, seq, sne dejan 1 o 0 */
    private void comparacionEntera(Instruccion i) {
        g.cargarEntero("$t0", i.a);
        g.cargarEntero("$t1", i.b);
        String operacion;
        switch (i.operador) {
            case "<":  operacion = "slt"; break;
            case "<=": operacion = "sle"; break;
            case ">":  operacion = "sgt"; break;
            case ">=": operacion = "sge"; break;
            case "==": operacion = "seq"; break;
            default:   operacion = "sne";
        }
        g.linea(operacion, "$t2, $t0, $t1", "1 si se cumple, 0 si no");
        g.guardarEntero("$t2", i.destino);
    }

    /*
     * comparacionFloat - Las comparaciones float (c.lt.s, c.le.s, c.eq.s) prenden una
     *                    bandera del coprocesador; con bc1t / bc1f se pasa a 1 o 0.
     *                    a > b se calcula como b < a, y a >= b como b <= a.
     */
    private void comparacionFloat(Instruccion i) {
        g.cargarFlotante("$f4", i.a);
        g.cargarFlotante("$f6", i.b);
        String comparacion, operandos = "$f4, $f6", salto = "bc1t";
        switch (i.operador) {
            case "<":  comparacion = "c.lt.s"; break;
            case "<=": comparacion = "c.le.s"; break;
            case ">":  comparacion = "c.lt.s"; operandos = "$f6, $f4"; break;
            case ">=": comparacion = "c.le.s"; operandos = "$f6, $f4"; break;
            case "==": comparacion = "c.eq.s"; break;
            default:   comparacion = "c.eq.s"; salto = "bc1f";     // !=
        }
        String fin = g.etiquetaInterna("cmp");
        g.linea(comparacion, operandos, "compara y prende la bandera");
        g.linea("li", "$t2, 1", null);
        g.linea(salto, fin, "si se cumple queda 1");
        g.linea("li", "$t2, 0", "si no, 0");
        g.etiquetaSuelta(fin);
        g.guardarEntero("$t2", i.destino);
    }

    // ======================================================================
    // Operaciones unarias
    // ======================================================================

    /* t2 = -t1  (menos unario)   t2 = ! t1  (negacion logica) */
    private void unaria(Instruccion i) {
        if (i.operador.equals("!")) {
            g.cargarEntero("$t0", i.a);
            g.linea("seq", "$t2, $t0, $zero", "negacion: 1 si era 0, 0 si era 1");
            g.guardarEntero("$t2", i.destino);
        } else if (esFloat(g.tipoDe(i.a))) {
            g.cargarFlotante("$f4", i.a);
            g.linea("neg.s", "$f8, $f4", "menos unario");
            g.guardarFlotante("$f8", i.destino);
        } else {
            g.cargarEntero("$t0", i.a);
            g.linea("sub", "$t2, $zero, $t0", "menos unario");
            g.guardarEntero("$t2", i.destino);
        }
    }

    // ======================================================================
    // Saltos
    // ======================================================================

    /* if t goto L  ->  bne   ;   ifFalse t goto L  ->  beq */
    private void saltoCondicional(Instruccion i, String salto, String explicacion) {
        g.cargarEntero("$t0", i.a);
        g.linea(salto, "$t0, $zero, " + g.etiqueta(i.etiqueta), "saltar " + explicacion);
    }

    // ======================================================================
    // Arreglos
    // ======================================================================

    /* t2 = arr[t1] : direccion = base + t1 * 4, y se lee el word */
    private void leerArreglo(Instruccion i) {
        g.direccionArreglo("$t8", i.nombre, i.indice);
        if (esFloat(g.tipoDe(i.nombre))) {
            g.linea("l.s", "$f8, 0($t8)", "leer el elemento");
            g.guardarFlotante("$f8", i.destino);
        } else {
            g.linea("lw", "$t2, 0($t8)", "leer el elemento");
            g.guardarEntero("$t2", i.destino);
        }
    }

    /* arr[t1] = t2 : primero el valor, despues la direccion, y se guarda el word */
    private void escribirArreglo(Instruccion i) {
        if (esFloat(g.tipoDe(i.nombre))) {
            g.cargarFlotante("$f4", i.a);
            g.direccionArreglo("$t8", i.nombre, i.indice);
            g.linea("s.s", "$f4, 0($t8)", "guardar el elemento");
        } else {
            g.cargarEntero("$t0", i.a);
            g.direccionArreglo("$t8", i.nombre, i.indice);
            g.linea("sw", "$t0, 0($t8)", "guardar el elemento");
        }
    }

    // ======================================================================
    // Entrada y salida (llamadas al sistema de QtSpim)
    // ======================================================================

    /*
     * escribir - write t1. El servicio depende del tipo:
     *            int 1, float 2, string 4, char 11. Un boolean se imprime como
     *            true o false (servicio 4 con la cadena que corresponda).
     */
    private void escribir(Instruccion i) {
        Tipo tipo = g.tipoDe(i.a);
        switch (tipo) {
            case FLOAT:
                g.cargarFlotante("$f12", i.a);
                g.linea("li", "$v0, 2", "imprimir float");
                break;
            case STRING:
                g.cargarEntero("$a0", i.a);
                g.linea("li", "$v0, 4", "imprimir string");
                break;
            case CHAR:
                g.cargarEntero("$a0", i.a);
                g.linea("li", "$v0, 11", "imprimir char");
                break;
            case BOOLEAN: {
                String fin = g.etiquetaInterna("bool");
                g.cargarEntero("$t0", i.a);
                g.linea("la", "$a0, str_false", null);
                g.linea("beq", "$t0, $zero, " + fin, null);
                g.linea("la", "$a0, str_true", null);
                g.etiquetaSuelta(fin);
                g.linea("li", "$v0, 4", "imprimir true o false");
                break;
            }
            default:
                g.cargarEntero("$a0", i.a);
                g.linea("li", "$v0, 1", "imprimir int");
        }
        g.linea("syscall", "", null);
    }

    /*
     * leer - read x  o  read arr[t1]. Servicios: int 5 (queda en $v0), float 6 (en $f0),
     *        char 12 (en $v0), string 8 (con un espacio de 256 bytes pedido con el
     *        servicio 9). Un boolean se lee como int y queda 1 si es distinto de 0.
     */
    private void leer(Instruccion i) {
        Tipo tipo = i.indice != null ? g.tipoDe(i.nombre) : g.tipoDestino(i.nombre);
        if (i.indice != null) g.direccionArreglo("$t8", i.nombre, i.indice);
        switch (tipo) {
            case FLOAT:
                g.linea("li", "$v0, 6", "leer float");
                g.linea("syscall", "", null);
                if (i.indice != null) g.linea("s.s", "$f0, 0($t8)", null);
                else g.guardarFlotante("$f0", i.nombre);
                return;
            case CHAR:
                g.linea("li", "$v0, 12", "leer char");
                g.linea("syscall", "", null);
                break;
            case STRING:
                g.linea("li", "$a0, 256", "pedir 256 bytes para el texto");
                g.linea("li", "$v0, 9", null);
                g.linea("syscall", "", null);
                g.linea("move", "$a0, $v0", null);
                g.linea("move", "$t2, $v0", null);
                g.linea("li", "$a1, 256", null);
                g.linea("li", "$v0, 8", "leer string");
                g.linea("syscall", "", null);
                g.linea("move", "$v0, $t2", "la variable guarda la direccion del texto");
                break;
            case BOOLEAN:
                g.linea("li", "$v0, 5", "leer boolean como int");
                g.linea("syscall", "", null);
                g.linea("sne", "$v0, $v0, $zero", "distinto de 0 es true");
                break;
            default:
                g.linea("li", "$v0, 5", "leer int");
                g.linea("syscall", "", null);
        }
        if (i.indice != null) g.linea("sw", "$v0, 0($t8)", null);
        else g.guardarEntero("$v0", i.nombre);
    }

    private static boolean esFloat(Tipo tipo) { return tipo == Tipo.FLOAT; }
}
