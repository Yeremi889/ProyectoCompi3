package compilador;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/*
 * ============================================================================
 * GeneradorMIPS.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : generar el codigo destino MIPS (para QtSpim) a partir del codigo
 *                 de tres direcciones. Esta clase arma la estructura del programa:
 *                 la seccion .data, las funciones con su registro de activacion,
 *                 las llamadas (param / call / return) y el main. Las demas
 *                 instrucciones (expresiones, saltos, arreglos, read y write) las
 *                 traduce TraductorInstrucciones.
 * ENTRADAS      : el ProgramaIntermedio (leido con LectorCodigoIntermedio).
 * SALIDAS       : el texto del archivo .asm.
 * RESTRICCIONES : - el procedimiento inicial (principal o main) se llama main en MIPS
 *                   y termina con la llamada al sistema 10 (exit).
 *                 - convencion de llamada: el llamador mete los argumentos en la pila
 *                   (param), hace jal y al volver los saca; el resultado viene en $v0
 *                   (int, char, boolean, string) o en $f0 (float).
 *                 - los nombres del programa llevan prefijo para no chocar con las
 *                   instrucciones de MIPS: g_ globales, fn_ funciones y str_ cadenas.
 *                   Las etiquetas del 3D llevan el nombre de su funcion separado con un
 *                   punto (main.L1, fn_suma.if_end), el epilogo es fin.main o fin.fn_suma
 *                   y las etiquetas internas son pot.1, cmp.2, bool.3. Como un nombre del
 *                   lenguaje no puede tener punto, ninguna etiqueta choca con otra.
 *                 - QtSpim se cuelga con caracteres no ASCII (tildes), por eso los
 *                   comentarios se limpian y las cadenas con tildes se escriben byte
 *                   por byte (.byte) en UTF-8.
 *
 * Registros que usa el generador:
 *   $t0, $t1   operandos int            $f4, $f6   operandos float
 *   $t2        resultado int            $f8        resultado float
 *   $t8, $t9   direccion e indice de arreglos
 *   $v1, $f10  conversiones int <-> float
 *   $v0, $a0, $f12, $f0  llamadas al sistema y valor de retorno
 *   $fp, $sp, $ra        registro de activacion
 * ============================================================================
 */
public final class GeneradorMIPS {

    private final ProgramaIntermedio programa;
    final TablaTipos tipos;
    private final TraductorInstrucciones traductor;

    private final StringBuilder texto = new StringBuilder();             // seccion .text
    private final Map<String, String> cadenas = new LinkedHashMap<>();    // contenido -> etiqueta
    private final Set<String> llamadasSinDefinir = new LinkedHashSet<>();
    private final List<String> avisos = new ArrayList<>();

    // funcion que se esta generando
    String funcionActual;
    private String etiquetaFuncion;           // main o fn_suma
    private MarcoActivacion marco;
    private final List<Operando> argumentosPendientes = new ArrayList<>();
    private final Map<String, Tipo> tiposActuales = new java.util.HashMap<>();   // temporales reutilizados
    private String destinoPendiente;          // nombre que recibe el valor en la instruccion actual
    private Tipo tipoPendiente;
    private int contadorInternas;

    public GeneradorMIPS(ProgramaIntermedio programa) {
        this.programa = programa;
        this.tipos = new TablaTipos(programa);
        this.traductor = new TraductorInstrucciones(this);
        avisos.addAll(programa.avisos);
        avisos.addAll(tipos.avisos());
    }

    public List<String> avisos() { return avisos; }

    // ======================================================================
    // Programa completo
    // ======================================================================

    /*
     * generar - Arma el archivo .asm completo.
     * ENTRADA : nombre del archivo fuente (solo para el comentario del encabezado).
     * SALIDA  : el codigo MIPS como texto.
     * ORDEN   : primero main (QtSpim empieza en main), despues las demas funciones en el
     *           orden del 3D y al final las funciones llamadas que no estan en el 3D.
     */
    public String generar(String origen) {
        ProgramaIntermedio.Funcion principal = programa.principal();
        if (principal != null) {
            funcion(principal, true);
        } else {
            avisos.add("El codigo intermedio no tiene procedimiento principal (principal o main); "
                    + "se genero un main vacio que solo termina el programa.");
            texto.append("main:\n");
            linea("li", "$v0, 10", "sin procedimiento principal: terminar");
            linea("syscall", "", null);
            texto.append("\n");
        }
        for (ProgramaIntermedio.Funcion funcion : programa.funciones.values())
            if (funcion != principal) funcion(funcion, false);
        for (String nombre : llamadasSinDefinir) funcionSinDefinir(nombre);

        StringBuilder asm = new StringBuilder();
        asm.append("# ==========================================================\n");
        asm.append("# Codigo MIPS generado por el compilador (Proyecto 3)\n");
        asm.append("# Fuente: ").append(ascii(origen)).append("\n");
        asm.append("# Se ejecuta en QtSpim: el programa empieza en main.\n");
        asm.append("# ==========================================================\n\n");
        asm.append(datos());
        asm.append("\n        .text\n        .globl main\n\n");
        asm.append(texto);
        return asm.toString();
    }

    // ======================================================================
    // Seccion .data
    // ======================================================================

    /*
     * datos - Seccion .data: las variables globales (un word cada una, los arreglos con
     *         .space), y las cadenas literales. Primero van los words y despues las cadenas
     *         para que los words queden alineados.
     */
    private String datos() {
        StringBuilder datos = new StringBuilder("        .data\n");
        datos.append("# ---- variables globales ----\n");
        for (Map.Entry<String, Tipo> global : tipos.globales().entrySet()) {
            String nombre = global.getKey();
            Tipo tipo = global.getValue();
            int tamano = tipos.tamanoGlobal(nombre);
            String etiqueta = etiquetaGlobal(nombre);
            if (tamano >= 0) {
                datos.append(String.format("%-24s .align 2%n", ""));
                datos.append(String.format("%-24s .space %d      # %s %s[%d]%n",
                        etiqueta + ":", 4 * Math.max(tamano, 1), tipo, ascii(nombre), tamano));
            } else if (tipo == Tipo.FLOAT) {
                datos.append(String.format("%-24s .float 0.0     # float %s%n", etiqueta + ":", ascii(nombre)));
            } else {
                datos.append(String.format("%-24s .word 0        # %s %s%n", etiqueta + ":", tipo, ascii(nombre)));
            }
        }
        datos.append("# ---- cadenas ----\n");
        datos.append(String.format("%-24s .asciiz \"true\"%n", "str_true:"));
        datos.append(String.format("%-24s .asciiz \"false\"%n", "str_false:"));
        for (Map.Entry<String, String> cadena : cadenas.entrySet())
            datos.append(String.format("%-24s %s%n", cadena.getValue() + ":", cadenaData(cadena.getKey())));
        return datos.toString();
    }

    /*
     * cadenaData - La directiva de una cadena: .asciiz si es ASCII, o .byte con los bytes
     *              UTF-8 y un 0 al final si tiene tildes u otros caracteres especiales.
     */
    private static String cadenaData(String contenido) {
        boolean esAscii = true;
        for (char c : contenido.toCharArray()) if (c > 126 || (c < 32 && c != '\n' && c != '\t')) esAscii = false;
        if (esAscii) {
            String escapada = contenido.replace("\\", "\\\\").replace("\"", "\\\"")
                    .replace("\n", "\\n").replace("\t", "\\t");
            return ".asciiz \"" + escapada + "\"";
        }
        StringBuilder bytes = new StringBuilder(".byte ");
        for (byte b : contenido.getBytes(StandardCharsets.UTF_8)) bytes.append(b & 0xFF).append(", ");
        return bytes.append("0").toString();
    }

    /* Etiqueta en .data de una cadena literal (las repetidas se guardan una sola vez) */
    String cadena(String contenido) {
        String etiqueta = cadenas.get(contenido);
        if (etiqueta == null) {
            etiqueta = "str_" + (cadenas.size() + 1);
            cadenas.put(contenido, etiqueta);
        }
        return etiqueta;
    }

    // ======================================================================
    // Funciones y registro de activacion
    // ======================================================================

    /*
     * funcion - Genera una funcion completa: prologo, cuerpo y epilogo.
     * PROLOGO : guarda $ra y el $fp del llamador, apunta $fp al marco nuevo y reserva el
     *           espacio de locales, arreglos y temporales.
     * EPILOGO : libera el marco, restaura $fp y $ra y regresa con jr $ra. En main, en vez
     *           de regresar, termina el programa con la llamada al sistema 10.
     */
    private void funcion(ProgramaIntermedio.Funcion funcion, boolean esPrincipal) {
        funcionActual = funcion.nombre;
        etiquetaFuncion = esPrincipal ? "main" : "fn_" + funcion.nombre;
        marco = new MarcoActivacion(funcion, tipos);
        argumentosPendientes.clear();
        tiposActuales.clear();

        texto.append("# ----------------------------------------------------------\n");
        texto.append("# ").append(funcion.tipoRetorno).append(" ").append(ascii(funcion.nombre))
             .append("(").append(ascii(String.join(", ", marco.parametros()))).append(")")
             .append(esPrincipal ? "   procedimiento principal" : "").append("\n");
        texto.append("# marco: ").append(marco.tamanoLocales()).append(" bytes de locales y temporales");
        for (String parametro : marco.parametros())
            texto.append(", ").append(ascii(parametro)).append(" en ").append(marco.desplazamiento(parametro)).append("($fp)");
        texto.append("\n# ----------------------------------------------------------\n");

        texto.append(etiquetaFuncion).append(":\n");
        linea("addi", "$sp, $sp, -8", "espacio para $ra y el $fp del llamador");
        linea("sw", "$ra, 4($sp)", "guardar direccion de retorno");
        linea("sw", "$fp, 0($sp)", "guardar enlace de control ($fp anterior)");
        linea("move", "$fp, $sp", "$fp apunta al marco de esta funcion");
        if (marco.tamanoLocales() > 0)
            linea("addi", "$sp, $sp, -" + marco.tamanoLocales(), "reservar locales, arreglos y temporales");

        if (esPrincipal && hayCodigoGlobal()) {
            comentario("valores iniciales de las variables globales");
            for (Instruccion instruccion : programa.global)
                if (instruccion.clase != Instruccion.Clase.DECLARACION) instruccion(instruccion);
            comentario("cuerpo del procedimiento principal");
        }
        for (Instruccion instruccion : funcion.instrucciones) instruccion(instruccion);

        texto.append(etiquetaFin()).append(":\n");
        if (esPrincipal) {
            linea("move", "$sp, $fp", "liberar el marco");
            linea("lw", "$fp, 0($sp)", null);
            linea("lw", "$ra, 4($sp)", null);
            linea("addi", "$sp, $sp, 8", null);
            linea("li", "$v0, 10", "fin del programa (exit)");
            linea("syscall", "", null);
        } else {
            linea("move", "$sp, $fp", "liberar locales y temporales");
            linea("lw", "$fp, 0($sp)", "restaurar $fp del llamador");
            linea("lw", "$ra, 4($sp)", "restaurar direccion de retorno");
            linea("addi", "$sp, $sp, 8", null);
            linea("jr", "$ra", "regresar al llamador");
        }
        texto.append("\n");
    }

    private boolean hayCodigoGlobal() {
        for (Instruccion instruccion : programa.global)
            if (instruccion.clase != Instruccion.Clase.DECLARACION) return true;
        return false;
    }

    /*
     * funcionSinDefinir - Una funcion que se llama pero no esta en el 3D (por ejemplo
     *                     dot_prod en el ejemplo del anexo). Se genera una funcion que
     *                     retorna 0 para que el archivo se pueda ensamblar.
     */
    private void funcionSinDefinir(String nombre) {
        avisos.add("La funcion '" + nombre + "' se llama pero no esta definida en el codigo intermedio; "
                + "se genero una version que retorna 0.");
        texto.append("# funcion ").append(ascii(nombre)).append(" llamada pero no definida en el codigo intermedio\n");
        texto.append("fn_").append(nombre).append(":\n");
        linea("li", "$v0, 0", "retorna 0");
        linea("mtc1", "$zero, $f0", null);
        linea("jr", "$ra", null);
        texto.append("\n");
    }

    /*
     * instruccion - Traduce una instruccion. Las de funciones y llamadas se resuelven aqui;
     *               las demas las traduce TraductorInstrucciones.
     */
    private void instruccion(Instruccion i) {
        // un nombre sin declaracion (un temporal) toma el tipo de lo ultimo que se le asigno:
        // los operandos se leen con su tipo anterior y el destino se guarda con el nuevo
        String definido = TablaTipos.nombreDefinido(i);
        destinoPendiente = null;
        if (definido != null && !tipos.declarado(funcionActual, definido) && !tipos.esGlobal(funcionActual, definido)) {
            Tipo tipo = tipos.tipoResultado(i, new TablaTipos.Consulta() {
                public Tipo tipo(Operando operando) { return tipoDe(operando); }
                public Tipo tipo(String nombre)     { return tipoDe(nombre); }
            });
            if (tipo != null) {
                destinoPendiente = definido;
                tipoPendiente = tipo;
            }
        }
        instruccionSinTipo(i);
        if (destinoPendiente != null) tiposActuales.put(destinoPendiente, tipoPendiente);
        destinoPendiente = null;
    }

    private void instruccionSinTipo(Instruccion i) {
        switch (i.clase) {
            case DECLARACION:
                comentario(i.original + "   (" + ubicacionTexto(i.nombre) + ")");
                return;
            case ETIQUETA:
                texto.append(etiqueta(i.etiqueta)).append(":\n");
                return;
            case PARAMETRO:
                comentario(i.original + "   (se mete en la pila al hacer el call)");
                argumentosPendientes.add(i.a);
                return;
            case LLAMADA:
                comentario(i.original);
                llamada(i);
                return;
            case RETORNO:
                comentario(i.original);
                retorno(i);
                return;
            default:
                comentario(i.original);
                traductor.traducir(i);
        }
    }

    /*
     * llamada - t3 = call suma, 2
     * PASOS   : 1. mete en la pila los ultimos n argumentos de los param (en orden), cada
     *              uno convertido al tipo del parametro si la funcion esta definida;
     *           2. jal a la funcion;
     *           3. saca los argumentos de la pila;
     *           4. guarda el resultado ($v0 o $f0) en el destino.
     */
    private void llamada(Instruccion i) {
        int cantidad = Math.min(i.cantidad, argumentosPendientes.size());
        if (cantidad < i.cantidad)
            avisos.add("La llamada '" + i.original + "' indica " + i.cantidad + " argumentos pero solo hay "
                    + cantidad + " param antes.");
        List<Operando> argumentos = new ArrayList<>(
                argumentosPendientes.subList(argumentosPendientes.size() - cantidad, argumentosPendientes.size()));
        argumentosPendientes.subList(argumentosPendientes.size() - cantidad, argumentosPendientes.size()).clear();

        ProgramaIntermedio.Funcion llamada = programa.funciones.get(i.funcion);
        if (llamada == null) llamadasSinDefinir.add(i.funcion);
        String etiqueta = llamada != null && llamada.esPrincipal() ? "main" : "fn_" + i.funcion;

        for (int k = 0; k < argumentos.size(); k++) {
            Tipo tipoParametro = llamada != null && k < llamada.parametros.size()
                    ? llamada.parametros.get(k).tipo : tipoDe(argumentos.get(k));
            if (tipoParametro == Tipo.FLOAT) {
                cargarFlotante("$f4", argumentos.get(k));
                linea("addi", "$sp, $sp, -4", "argumento " + (k + 1) + " de " + ascii(i.funcion));
                linea("s.s", "$f4, 0($sp)", null);
            } else {
                cargarEntero("$t0", argumentos.get(k));
                linea("addi", "$sp, $sp, -4", "argumento " + (k + 1) + " de " + ascii(i.funcion));
                linea("sw", "$t0, 0($sp)", null);
            }
        }
        linea("jal", etiqueta, "llamar a " + ascii(i.funcion));
        if (argumentos.size() > 0)
            linea("addi", "$sp, $sp, " + 4 * argumentos.size(), "sacar los argumentos de la pila");
        if (i.destino != null) {
            if (tipos.tipoRetorno(i.funcion) == Tipo.FLOAT) guardarFlotante("$f0", i.destino);
            else guardarEntero("$v0", i.destino);
        }
    }

    /*
     * retorno - return t3: pone el valor en $v0 (o $f0 si la funcion es float) y salta al
     *           epilogo de la funcion.
     */
    private void retorno(Instruccion i) {
        if (i.a != null) {
            Tipo tipo = tipos.tipoRetorno(funcionActual);
            if (tipo == Tipo.FLOAT) cargarFlotante("$f0", i.a);
            else cargarEntero("$v0", i.a);
        }
        linea("j", etiquetaFin(), "salir de " + ascii(funcionActual));
    }

    // ======================================================================
    // Acceso a variables (lo que usa TraductorInstrucciones)
    // ======================================================================

    /* Tipo de un operando o de un nombre en la funcion actual */
    Tipo tipoDe(Operando operando) {
        if (operando != null && operando.esNombre()) return tipoDe(operando.texto);
        return tipos.tipo(funcionActual, operando);
    }

    Tipo tipoDe(String nombre) {
        Tipo actual = tiposActuales.get(nombre);
        return actual != null ? actual : tipos.tipo(funcionActual, nombre);
    }

    /* Tipo con el que se GUARDA un nombre (para el destino de la instruccion actual es el nuevo) */
    Tipo tipoDestino(String nombre) {
        if (nombre != null && nombre.equals(destinoPendiente)) return tipoPendiente;
        return tipoDe(nombre);
    }

    /* Direccion de un nombre: "-12($fp)" si es local, "g_x" si es global */
    String ubicacion(String nombre) {
        Integer desplazamiento = marco.desplazamiento(nombre);
        if (desplazamiento != null && !tipos.esGlobal(funcionActual, nombre)) return desplazamiento + "($fp)";
        return etiquetaGlobal(nombre);
    }

    private String ubicacionTexto(String nombre) {
        String ubicacion = ubicacion(nombre);
        return ubicacion.endsWith("($fp)") ? "en " + ubicacion : "global " + ubicacion;
    }

    /*
     * cargarEntero - Pone en un registro entero el valor de un operando: un literal (li),
     *                una cadena literal (la) o un nombre (lw). Si el operando es float lo
     *                convierte a int (cvt.w.s).
     */
    void cargarEntero(String registro, Operando operando) {
        switch (operando.clase) {
            case ENTERO: case FLOTANTE: case BOOLEANO: case CARACTER:
                linea("li", registro + ", " + operando.valorEntero(), null);
                return;
            case CADENA:
                linea("la", registro + ", " + cadena(operando.contenidoCadena()), null);
                return;
            default:
                if (tipoDe(operando) == Tipo.FLOAT) {
                    linea("l.s", "$f10, " + ubicacion(operando.texto), "float -> int");
                    linea("cvt.w.s", "$f10, $f10", null);
                    linea("mfc1", registro + ", $f10", null);
                } else {
                    linea("lw", registro + ", " + ubicacion(operando.texto), null);
                }
        }
    }

    /*
     * cargarFlotante - Pone en un registro float el valor de un operando: un literal (li.s)
     *                  o un nombre (l.s). Si el operando es int lo convierte (cvt.s.w).
     */
    void cargarFlotante(String registro, Operando operando) {
        if (operando.esLiteral()) {
            linea("li.s", registro + ", " + operando.valorFlotante(), null);
            return;
        }
        if (tipoDe(operando) == Tipo.FLOAT) {
            linea("l.s", registro + ", " + ubicacion(operando.texto), null);
        } else {
            linea("lw", "$v1, " + ubicacion(operando.texto), "int -> float");
            linea("mtc1", "$v1, " + registro, null);
            linea("cvt.s.w", registro + ", " + registro, null);
        }
    }

    /* guardarEntero - Guarda un registro entero en un nombre (lo convierte si el nombre es float) */
    void guardarEntero(String registro, String destino) {
        if (tipoDestino(destino) == Tipo.FLOAT) {
            linea("mtc1", registro + ", $f10", "int -> float");
            linea("cvt.s.w", "$f10, $f10", null);
            linea("s.s", "$f10, " + ubicacion(destino), null);
        } else {
            linea("sw", registro + ", " + ubicacion(destino), null);
        }
    }

    /* guardarFlotante - Guarda un registro float en un nombre (lo convierte si el nombre no es float) */
    void guardarFlotante(String registro, String destino) {
        if (tipoDestino(destino) == Tipo.FLOAT) {
            linea("s.s", registro + ", " + ubicacion(destino), null);
        } else {
            linea("cvt.w.s", "$f10, " + registro, "float -> int");
            linea("mfc1", "$v1, $f10", null);
            linea("sw", "$v1, " + ubicacion(destino), null);
        }
    }

    /*
     * direccionArreglo - Deja en un registro la direccion de arr[indice]:
     *                    base del arreglo + indice * 4.
     */
    void direccionArreglo(String registro, String arreglo, Operando indice) {
        Integer desplazamiento = marco.desplazamiento(arreglo);
        if (desplazamiento != null && !tipos.esGlobal(funcionActual, arreglo))
            linea("addi", registro + ", $fp, " + desplazamiento, "direccion base de " + ascii(arreglo));
        else
            linea("la", registro + ", " + etiquetaGlobal(arreglo), "direccion base de " + ascii(arreglo));
        if (indice.esLiteral()) {
            int posicion = indice.valorEntero();
            if (posicion != 0) linea("addi", registro + ", " + registro + ", " + 4 * posicion, "elemento " + posicion);
        } else {
            cargarEntero("$t9", indice);
            linea("sll", "$t9, $t9, 2", "indice * 4");
            linea("add", registro + ", " + registro + ", $t9", null);
        }
    }

    // ======================================================================
    // Etiquetas y escritura
    // ======================================================================

    /* Etiqueta MIPS de una etiqueta del 3D: lleva el nombre de la funcion (main.L1) */
    String etiqueta(String etiqueta3D) {
        return etiquetaFuncion + "." + etiqueta3D;
    }

    /* Etiqueta nueva para saltos internos de una instruccion (potencia, comparaciones float) */
    String etiquetaInterna(String base) {
        return base + "." + (++contadorInternas);
    }

    /* Etiqueta del epilogo de la funcion actual (a donde salta return) */
    private String etiquetaFin() {
        return "fin." + etiquetaFuncion;
    }

    static String etiquetaGlobal(String nombre) { return "g_" + nombre; }

    /* Una instruccion MIPS con su comentario opcional */
    void linea(String operacion, String argumentos, String comentario) {
        String instruccion = String.format("        %-8s %s", operacion, argumentos);
        if (comentario != null && !comentario.isEmpty())
            instruccion = String.format("%-44s # %s", instruccion, ascii(comentario));
        texto.append(instruccion.replaceAll("\\s+$", "")).append("\n");
    }

    /* Comentario con la instruccion del 3D que se esta traduciendo */
    void comentario(String comentario) {
        texto.append("        # ").append(ascii(comentario)).append("\n");
    }

    /* Etiqueta suelta (la usan las traducciones que necesitan saltos internos) */
    void etiquetaSuelta(String etiqueta) {
        texto.append(etiqueta).append(":\n");
    }

    /* Quita tildes y caracteres no ASCII (QtSpim se cuelga con ellos aunque esten en comentarios) */
    static String ascii(String texto) {
        if (texto == null) return "";
        String sinTildes = java.text.Normalizer.normalize(texto, java.text.Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "");
        StringBuilder resultado = new StringBuilder();
        for (char c : sinTildes.toCharArray()) {
            switch (c) {
                case '\u03BB': resultado.append("&&"); break;
                case '\u03B8': resultado.append("||"); break;
                case '\u03A3': resultado.append("!"); break;
                default:  resultado.append(c >= 32 && c < 127 ? c : '?');
            }
        }
        return resultado.toString();
    }
}
