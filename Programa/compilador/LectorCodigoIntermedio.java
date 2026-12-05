package compilador;

import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/*
 * ============================================================================
 * LectorCodigoIntermedio.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : leer un archivo de codigo de tres direcciones (el que genera
 *                 nuestro compilador o uno escrito a mano con el formato del anexo
 *                 del curso) y convertirlo en un ProgramaIntermedio.
 * ENTRADAS      : la ruta del archivo .txt con el codigo intermedio.
 * SALIDAS       : ProgramaIntermedio con la seccion global y las funciones.
 * RESTRICCIONES : se aceptan las dos formas del curso:
 *                 - nuestro formato: etiquetas L1:, fin de funcion int_suma_end:,
 *                   operadores && || !, declaraciones global_/local_/param_.
 *                 - el formato del anexo: etiquetas con nombre (if_true:, while:,
 *                   do:), fin de funcion sin dos puntos (int_suma_end), literales
 *                   dentro de la operacion (t5 = t4 + 1), menos unario (t2 = -t1,
 *                   t1 = menos c), operadores del lenguaje (lambda, theta, sigma), ifFalse,
 *                   if (t3) goto (6) y lineas numeradas "1) t1 = j".
 *                 Si hay instrucciones fuera de toda funcion, se ponen en un main
 *                 implicito para que el programa se pueda correr.
 * ============================================================================
 */
public class LectorCodigoIntermedio {

    /* Tipos que pueden ir al inicio de la etiqueta de una funcion (int_suma:) */
    private static final String TIPOS = "int|float|char|string|boolean|bool|void";
    private static final Pattern INICIO_FUNCION = Pattern.compile("^(" + TIPOS + ")_([A-Za-z_][A-Za-z0-9_]*)$");
    private static final Pattern DECLARACION = Pattern.compile("^(global|local|param)_(" + TIPOS + ")$");
    private static final Pattern LINEA_NUMERADA = Pattern.compile("^(\\d+)\\)\\s*(.*)$");
    private static final Pattern ETIQUETA_Y_RESTO = Pattern.compile("^([A-Za-z_][A-Za-z0-9_]*):\\s*(\\S.*)$");

    /* Operadores binarios, ya con el nombre que usa el generador */
    private static final Set<String> BINARIOS = new HashSet<>(Arrays.asList(
            "+", "-", "*", "/", "//", "%", "^", "<", "<=", ">", ">=", "==", "!=", "&&", "||"));

    private final ProgramaIntermedio programa = new ProgramaIntermedio();
    private ProgramaIntermedio.Funcion actual;        // funcion abierta (null fuera de funciones)
    private String etiquetaActual;                     // "int_suma" de la funcion abierta
    private boolean enGlobal;                          // dentro de global: ... global_end:
    private int numeroLinea;
    private int contadorCondiciones;                   // temporales para if x < y goto L

    /*
     * leer - Lee el archivo completo.
     * ENTRADA : ruta del archivo de codigo intermedio.
     * SALIDA  : el ProgramaIntermedio.
     */
    public static ProgramaIntermedio leer(String ruta) throws IOException {
        List<String> lineas = new ArrayList<>();
        try (BufferedReader lector = new BufferedReader(
                new InputStreamReader(new FileInputStream(ruta), StandardCharsets.UTF_8))) {
            String linea;
            while ((linea = lector.readLine()) != null) lineas.add(linea);
        }
        return leer(lineas);
    }

    /* leer - Igual que el anterior pero con las lineas ya en memoria */
    public static ProgramaIntermedio leer(List<String> lineas) {
        LectorCodigoIntermedio lector = new LectorCodigoIntermedio();
        for (String linea : lineas) {
            lector.numeroLinea++;
            lector.procesar(linea);
        }
        if (lector.actual != null && lector.etiquetaActual != null)
            lector.programa.avisos.add("La funcion '" + lector.actual.nombre + "' no tiene etiqueta de fin; se cerro al final del archivo.");
        return lector.programa;
    }

    // ======================================================================
    // Una linea
    // ======================================================================

    /*
     * procesar - Clasifica una linea del archivo.
     * REGLAS  : se ignoran las lineas vacias, los encabezados (====) y los comentarios
     *           (#, //, |). Una linea numerada "6) ..." define la etiqueta n6, que es a
     *           donde saltan los "goto (6)".
     */
    private void procesar(String linea) {
        linea = linea.replace('\t', ' ').trim();
        if (linea.isEmpty() || linea.startsWith("====") || linea.startsWith("#") || linea.startsWith("//")
                || linea.startsWith("|")) return;

        Matcher numerada = LINEA_NUMERADA.matcher(linea);
        if (numerada.matches()) {
            agregar(etiqueta("n" + numerada.group(1), linea));
            linea = numerada.group(2).trim();
            if (linea.isEmpty()) return;
        }

        // "L2: x = 0": una etiqueta y una instruccion en la misma linea
        Matcher conResto = ETIQUETA_Y_RESTO.matcher(linea);
        if (conResto.matches()) {
            procesarEtiqueta(conResto.group(1), linea);
            linea = conResto.group(2).trim();
        }

        List<String> tokens = tokens(linea);
        if (tokens.isEmpty()) return;

        // etiqueta sola: "L1:" o "int_suma:" o "int_suma_end:"
        if (tokens.size() == 2 && tokens.get(1).equals(":") && esNombre(tokens.get(0))) {
            procesarEtiqueta(tokens.get(0), linea);
            return;
        }
        // fin de funcion sin dos puntos, como en el anexo: "int_suma_end"
        if (tokens.size() == 1 && etiquetaActual != null && tokens.get(0).equals(etiquetaActual + "_end")) {
            cerrarFuncion();
            return;
        }
        // formato de las diapositivas: "label L1", "func begin main", "func end", "jump back"
        if (tokens.get(0).equals("label") && tokens.size() == 2) {
            procesarEtiqueta(tokens.get(1), linea);
            return;
        }
        if (tokens.size() == 3 && tokens.get(0).equals("func") && tokens.get(1).equals("begin")) {
            abrirFuncion(tokens.get(2), Tipo.VOID);
            return;
        }
        if (tokens.size() == 2 && tokens.get(0).equals("func") && tokens.get(1).equals("end")) {
            cerrarFuncion();
            return;
        }

        try {
            Instruccion instruccion = instruccion(tokens, linea);
            if (instruccion != null) agregar(instruccion);
        } catch (RuntimeException formatoInvalido) {
            programa.avisos.add("Linea " + numeroLinea + " del codigo intermedio no se reconocio y se omitio: " + linea);
        }
    }

    /*
     * procesarEtiqueta - Una etiqueta puede ser el inicio de la seccion global, el inicio o
     *                    el fin de una funcion, o una etiqueta normal de salto.
     */
    private void procesarEtiqueta(String nombre, String linea) {
        if (nombre.equals("global") && actual == null) { enGlobal = true; return; }
        if (nombre.equals("global_end")) { enGlobal = false; return; }
        if (etiquetaActual != null && nombre.equals(etiquetaActual + "_end")) { cerrarFuncion(); return; }
        if (nombre.startsWith("_func_begin_")) { abrirFuncion(nombre.substring("_func_begin_".length()), Tipo.VOID); return; }
        if (nombre.equals("_func_end")) { cerrarFuncion(); return; }

        Matcher funcion = INICIO_FUNCION.matcher(nombre);
        if (funcion.matches() && (etiquetaActual == null) && !nombre.endsWith("_end")) {
            enGlobal = false;
            String tipo = funcion.group(1).equals("bool") ? "boolean" : funcion.group(1);
            abrirFuncion(funcion.group(2), Tipo.desdeLexema(tipo));
            etiquetaActual = nombre;
            return;
        }
        agregar(etiqueta(nombre, linea));
    }

    private void abrirFuncion(String nombre, Tipo tipo) {
        if (actual != null && etiquetaActual != null) {
            programa.avisos.add("La funcion '" + actual.nombre + "' no tiene etiqueta de fin; se cerro al empezar '" + nombre + "'.");
        }
        actual = new ProgramaIntermedio.Funcion(nombre, tipo == Tipo.ERROR ? Tipo.INT : tipo);
        programa.funciones.put(nombre, actual);
        etiquetaActual = null;
    }

    private void cerrarFuncion() {
        actual = null;
        etiquetaActual = null;
    }

    /*
     * agregar - Guarda la instruccion donde corresponde: en la funcion abierta, en la
     *           seccion global, o en un main implicito si esta suelta.
     */
    private void agregar(Instruccion instruccion) {
        boolean esGlobal = instruccion.clase == Instruccion.Clase.DECLARACION && "global".equals(instruccion.ambito);
        if (actual == null && (enGlobal || esGlobal)) {
            programa.global.add(instruccion);
            return;
        }
        if (actual == null) {
            // codigo suelto (por ejemplo un fragmento de las diapositivas): main implicito
            actual = programa.funciones.get("main");
            if (actual == null) {
                actual = new ProgramaIntermedio.Funcion("main", Tipo.VOID);
                programa.funciones.put("main", actual);
            }
            etiquetaActual = null;
        }
        if (instruccion.clase == Instruccion.Clase.DECLARACION && "param".equals(instruccion.ambito))
            actual.parametros.add(instruccion);
        actual.instrucciones.add(instruccion);
    }

    // ======================================================================
    // Instrucciones
    // ======================================================================

    /*
     * instruccion - Convierte los tokens de una linea en una Instruccion.
     * SALIDA  : la instruccion, o lanza IllegalArgumentException si la linea no tiene
     *           ninguna de las formas conocidas.
     */
    private Instruccion instruccion(List<String> t, String linea) {
        String primero = t.get(0);

        Matcher declaracion = DECLARACION.matcher(primero);
        if (declaracion.matches()) {
            Instruccion i = new Instruccion(Instruccion.Clase.DECLARACION, linea);
            i.ambito = declaracion.group(1);
            String tipo = declaracion.group(2).equals("bool") ? "boolean" : declaracion.group(2);
            i.tipo = Tipo.desdeLexema(tipo);
            i.nombre = nombre(t, 1);
            if (t.size() >= 5 && t.get(2).equals("[") && t.get(4).equals("]"))
                i.tamano = Integer.parseInt(t.get(3));
            else if (t.size() != 2) throw new IllegalArgumentException();
            return i;
        }

        switch (primero) {
            case "goto": {
                Instruccion i = new Instruccion(Instruccion.Clase.SALTO, linea);
                i.etiqueta = destinoSalto(t.subList(1, t.size()));
                return i;
            }
            case "if": case "ifFalse": case "iffalse": case "if_false": case "ifTrue": {
                int posGoto = t.indexOf("goto");
                if (posGoto < 0) throw new IllegalArgumentException();
                boolean siNo = !primero.equals("if") && !primero.equals("ifTrue");
                Instruccion i = new Instruccion(siNo ? Instruccion.Clase.SALTO_SI_NO : Instruccion.Clase.SALTO_SI, linea);
                i.etiqueta = destinoSalto(t.subList(posGoto + 1, t.size()));
                i.a = condicion(sinParentesis(t.subList(1, posGoto)), linea);
                return i;
            }
            case "param": {
                Instruccion i = new Instruccion(Instruccion.Clase.PARAMETRO, linea);
                i.a = operandoUnico(sinParentesis(t.subList(1, t.size())));
                return i;
            }
            case "call": {
                Instruccion i = llamada(t.subList(1, t.size()), linea);
                return i;
            }
            case "return": {
                Instruccion i = new Instruccion(Instruccion.Clase.RETORNO, linea);
                if (t.size() > 1) i.a = operandoUnico(sinParentesis(t.subList(1, t.size())));
                return i;
            }
            case "jump":
                if (t.size() == 2 && t.get(1).equals("back")) return new Instruccion(Instruccion.Clase.RETORNO, linea);
                break;
            case "write": case "print": {
                Instruccion i = new Instruccion(Instruccion.Clase.ESCRIBIR, linea);
                i.a = operandoUnico(sinParentesis(t.subList(1, t.size())));
                return i;
            }
            case "read": {
                Instruccion i = new Instruccion(Instruccion.Clase.LEER, linea);
                List<String> destino = sinParentesis(t.subList(1, t.size()));
                i.nombre = nombre(destino, 0);
                if (destino.size() > 1) i.indice = indiceArreglo(destino, 1);
                return i;
            }
            default:
                break;
        }

        int igual = t.indexOf("=");
        if (igual > 0) return asignacion(t.subList(0, igual), t.subList(igual + 1, t.size()), linea);
        throw new IllegalArgumentException();
    }

    /* x = ...  o  arr[i] = ... */
    private Instruccion asignacion(List<String> izquierda, List<String> derecha, String linea) {
        if (derecha.isEmpty()) throw new IllegalArgumentException();

        // arr[i] = valor
        if (izquierda.size() > 1) {
            Instruccion i = new Instruccion(Instruccion.Clase.ESCRIBIR_ARREGLO, linea);
            i.nombre = nombre(izquierda, 0);
            i.indice = indiceArreglo(izquierda, 1);
            i.a = operandoUnico(derecha);
            return i;
        }
        String destino = nombre(izquierda, 0);

        // t3 = call suma, 2
        if (derecha.get(0).equals("call")) {
            Instruccion i = llamada(derecha.subList(1, derecha.size()), linea);
            i.destino = destino;
            return i;
        }
        // t2 = (float) t1
        if (derecha.size() >= 4 && derecha.get(0).equals("(") && derecha.get(2).equals(")")
                && Tipo.desdeLexema(derecha.get(1)) != Tipo.ERROR) {
            Instruccion i = new Instruccion(Instruccion.Clase.CONVERSION, linea);
            i.destino = destino;
            i.tipo = Tipo.desdeLexema(derecha.get(1));
            i.a = operandoUnico(derecha.subList(3, derecha.size()));
            return i;
        }
        // t2 = arr[t1]
        if (derecha.size() >= 4 && esNombre(derecha.get(0)) && derecha.get(1).equals("[")) {
            Instruccion i = new Instruccion(Instruccion.Clase.LEER_ARREGLO, linea);
            i.destino = destino;
            i.nombre = derecha.get(0);
            i.indice = indiceArreglo(derecha, 1);
            return i;
        }
        // t2 = -t1   t2 = menos c   t2 = ! t1   t2 = sigma t1
        String unario = operadorUnario(derecha.get(0));
        if (unario != null && derecha.size() >= 2) {
            Operando operando = null;
            try {
                operando = operandoUnico(sinParentesis(derecha.subList(1, derecha.size())));
            } catch (IllegalArgumentException noEsUnario) {
                // por ejemplo "-5 + t2": es una binaria con un literal negativo, se lee abajo
            }
            if (operando != null) {
                if (unario.equals("-") && (operando.clase == Operando.Clase.ENTERO
                        || operando.clase == Operando.Clase.FLOTANTE)) {
                    Instruccion i = new Instruccion(Instruccion.Clase.COPIA, linea);   // literal negativo
                    i.destino = destino;
                    i.a = Operando.desde(operando.texto.startsWith("-") ? operando.texto.substring(1) : "-" + operando.texto);
                    return i;
                }
                Instruccion i = new Instruccion(Instruccion.Clase.UNARIA, linea);
                i.destino = destino;
                i.operador = unario;
                i.a = operando;
                return i;
            }
        }
        // t3 = t1 op t2   o   x = t1
        Instruccion i = expresion(derecha, linea);
        i.destino = destino;
        return i;
    }

    /* Una expresion de a lo sumo un operador: "t1", "t1 + t2", "t4 + 1", "x < 100" */
    private Instruccion expresion(List<String> tokens, String linea) {
        int[] posicion = {0};
        Operando a = operando(tokens, posicion);
        if (posicion[0] == tokens.size()) {
            Instruccion i = new Instruccion(Instruccion.Clase.COPIA, linea);
            i.a = a;
            return i;
        }
        String operador = operadorBinario(tokens.get(posicion[0]++));
        if (operador == null) throw new IllegalArgumentException();
        Operando b = operando(tokens, posicion);
        if (posicion[0] != tokens.size()) throw new IllegalArgumentException();
        Instruccion i = new Instruccion(Instruccion.Clase.BINARIA, linea);
        i.a = a;
        i.operador = operador;
        i.b = b;
        return i;
    }

    /*
     * condicion - La condicion de un if. Normalmente es un temporal (if t3 goto L), pero
     *             las diapositivas tambien usan "if x < 100 goto L2": en ese caso se calcula
     *             la comparacion en un temporal nuevo (_c1) antes del salto.
     */
    private Operando condicion(List<String> tokens, String linea) {
        if (tokens.size() == 1) return operandoUnico(tokens);
        Instruccion comparacion = expresion(tokens, linea);
        comparacion.destino = "_c" + (++contadorCondiciones);
        agregar(comparacion);
        return Operando.desde(comparacion.destino);
    }

    /* call suma, 2  (los tokens despues de "call") */
    private Instruccion llamada(List<String> t, String linea) {
        Instruccion i = new Instruccion(Instruccion.Clase.LLAMADA, linea);
        i.funcion = nombre(t, 0);
        i.cantidad = 0;
        if (t.size() >= 3 && t.get(1).equals(",")) i.cantidad = Integer.parseInt(t.get(2));
        else if (t.size() != 1) throw new IllegalArgumentException();
        return i;
    }

    /* Etiqueta de un salto: "L1", "while" o "(6)" (linea numerada) */
    private String destinoSalto(List<String> t) {
        List<String> limpio = sinParentesis(t);
        if (limpio.size() != 1) throw new IllegalArgumentException();
        String destino = limpio.get(0);
        if (destino.matches("\\d+")) return "n" + destino;
        if (!esNombre(destino)) throw new IllegalArgumentException();
        return destino;
    }

    /* [ indice ] a partir de la posicion del "[" */
    private Operando indiceArreglo(List<String> t, int posicionCorchete) {
        if (!t.get(posicionCorchete).equals("[") || !t.get(t.size() - 1).equals("]"))
            throw new IllegalArgumentException();
        return operandoUnico(t.subList(posicionCorchete + 1, t.size() - 1));
    }

    // ======================================================================
    // Operandos y operadores
    // ======================================================================

    /* Un operando que ocupa todos los tokens (acepta un signo delante de un numero) */
    private Operando operandoUnico(List<String> tokens) {
        int[] posicion = {0};
        Operando resultado = operando(tokens, posicion);
        if (posicion[0] != tokens.size()) throw new IllegalArgumentException();
        return resultado;
    }

    /* Lee un operando desde posicion[0] y avanza: nombre, literal, o -numero */
    private Operando operando(List<String> tokens, int[] posicion) {
        if (posicion[0] >= tokens.size()) throw new IllegalArgumentException();
        String token = tokens.get(posicion[0]++);
        if ((token.equals("-") || token.equals("+")) && posicion[0] < tokens.size()
                && tokens.get(posicion[0]).matches("\\d+(\\.\\d+)?")) {
            token = (token.equals("-") ? "-" : "") + tokens.get(posicion[0]++);
        }
        boolean booleano = token.equals("true") || token.equals("false");
        if (!esNombre(token) && !booleano && !token.matches("-?\\d+(\\.\\d+)?")
                && !token.startsWith("\"") && !token.startsWith("'"))
            throw new IllegalArgumentException();
        return Operando.desde(token);
    }

    /* Nombres equivalentes de los operadores (los del lenguaje y los de las diapositivas) */
    private static String operadorBinario(String token) {
        switch (token) {
            case "\u03BB": case "and": case "&": return "&&";
            case "\u03B8": case "or":  case "|": return "||";
            case "pot": return "^";
            case "mod": return "%";
            case "=<": return "<=";
            case "=>": return ">=";
            case "<>": return "!=";
            default: return BINARIOS.contains(token) ? token : null;
        }
    }

    private static String operadorUnario(String token) {
        switch (token) {
            case "-": case "menos": return "-";
            case "!": case "\u03A3": case "not": return "!";
            default: return null;
        }
    }

    private static List<String> sinParentesis(List<String> t) {
        while (t.size() >= 2 && t.get(0).equals("(") && t.get(t.size() - 1).equals(")"))
            t = t.subList(1, t.size() - 1);
        return t;
    }

    private static String nombre(List<String> t, int posicion) {
        if (posicion >= t.size() || !esNombre(t.get(posicion))) throw new IllegalArgumentException();
        return t.get(posicion);
    }

    private static boolean esNombre(String token) {
        return token.matches("[A-Za-z_][A-Za-z0-9_]*") && !token.equals("true") && !token.equals("false");
    }

    private Instruccion etiqueta(String nombre, String linea) {
        Instruccion i = new Instruccion(Instruccion.Clase.ETIQUETA, linea);
        i.etiqueta = nombre;
        return i;
    }

    // ======================================================================
    // Separar una linea en tokens
    // ======================================================================

    /*
     * tokens - Separa una linea en tokens: nombres, numeros, cadenas "...", caracteres
     *          'a', operadores de uno o dos caracteres y signos ( ) [ ] , :
     */
    static List<String> tokens(String linea) {
        List<String> resultado = new ArrayList<>();
        int i = 0;
        while (i < linea.length()) {
            char c = linea.charAt(i);
            if (Character.isWhitespace(c)) { i++; continue; }
            if (c == '"') {                                        // cadena con escapes
                int fin = i + 1;
                while (fin < linea.length() && linea.charAt(fin) != '"') {
                    if (linea.charAt(fin) == '\\') fin++;
                    fin++;
                }
                fin = Math.min(fin, linea.length() - 1);
                resultado.add(linea.substring(i, fin + 1));
                i = fin + 1;
                continue;
            }
            if (c == '\'') {                                       // caracter 'a' o '\n'
                int fin = linea.indexOf('\'', i + (linea.startsWith("\\", i + 1) ? 3 : 2));
                if (fin < 0) fin = linea.length() - 1;
                resultado.add(linea.substring(i, fin + 1));
                i = fin + 1;
                continue;
            }
            if (Character.isLetterOrDigit(c) && c < 128 || c == '_' || c == '.') {
                int fin = i;
                while (fin < linea.length()) {
                    char d = linea.charAt(fin);
                    if (!(Character.isLetterOrDigit(d) && d < 128 || d == '_' || d == '.')) break;
                    fin++;
                }
                resultado.add(linea.substring(i, fin));
                i = fin;
                continue;
            }
            if (i + 1 < linea.length()) {
                String doble = linea.substring(i, i + 2);
                if (Arrays.asList("//", "<=", ">=", "==", "!=", "&&", "||", "=<", "=>", "<>").contains(doble)) {
                    resultado.add(doble);
                    i += 2;
                    continue;
                }
            }
            resultado.add(String.valueOf(c));
            i++;
        }
        return resultado;
    }
}
