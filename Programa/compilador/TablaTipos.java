package compilador;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/*
 * ============================================================================
 * TablaTipos.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : saber el tipo de cada nombre del codigo intermedio (variables,
 *                 parametros, temporales y arreglos), porque en MIPS los int y los
 *                 float usan registros e instrucciones distintos (add / add.s).
 * ENTRADAS      : el ProgramaIntermedio ya leido.
 * SALIDAS       : el tipo de cada nombre, si es global o local, y el tamano de los
 *                 arreglos.
 * RESTRICCIONES : el 3D no dice el tipo de los temporales, asi que se deduce:
 *                 - de las declaraciones global_tipo, local_tipo y param_tipo,
 *                 - de los literales (5 es int, 2.5 es float, 'a' char, "x" string),
 *                 - de la operacion: una comparacion o una operacion logica da
 *                   boolean, / da float, // y % dan int, + - * dan float si algun
 *                   operando es float, (float) t1 da float, una llamada da el tipo
 *                   de retorno de la funcion.
 *                 Un nombre que no esta declarado y que la funcion lee antes de
 *                 asignarle algo (como j y n en el ejemplo del anexo) se toma como
 *                 variable global implicita de tipo int, inicializada en 0.
 * ============================================================================
 */
public final class TablaTipos {

    /* Nombres globales (declarados o implicitos) con su tipo, y el tamano de los arreglos */
    private final Map<String, Tipo> globales = new LinkedHashMap<>();
    private final Map<String, Integer> tamanoGlobal = new HashMap<>();

    /* Por funcion: sus nombres locales (parametros, locales y temporales) en orden de aparicion */
    private final Map<String, Map<String, Tipo>> locales = new HashMap<>();
    private final Map<String, Map<String, Integer>> tamanoLocal = new HashMap<>();

    /* Tipo de retorno de cada funcion definida en el 3D */
    private final Map<String, Tipo> retornos = new HashMap<>();

    /* Nombres declarados ("funcion.nombre", o ".nombre" si es global) y avisos */
    private final java.util.Set<String> declarados = new java.util.HashSet<>();
    private final List<String> avisos = new java.util.ArrayList<>();

    /* Elementos que se reservan para un arreglo que se usa sin declararse */
    public static final int TAMANO_IMPLICITO = 100;

    /*
     * construir - Recorre todo el programa y deduce los tipos.
     * ENTRADA : el programa leido y las instrucciones que se ejecutan en main antes de
     *           su cuerpo (los valores iniciales de las globales).
     */
    public TablaTipos(ProgramaIntermedio programa) {
        for (ProgramaIntermedio.Funcion funcion : programa.funciones.values())
            retornos.put(funcion.nombre, funcion.tipoRetorno);

        // 1. declaraciones globales
        for (Instruccion i : programa.global)
            if (i.clase == Instruccion.Clase.DECLARACION) {
                declarados.add("." + i.nombre);
                globales.put(i.nombre, i.tipo);
                if (i.tamano >= 0) tamanoGlobal.put(i.nombre, i.tamano);
            }

        // 2. cada funcion; el codigo de la seccion global corre dentro de main
        for (ProgramaIntermedio.Funcion funcion : programa.funciones.values()) {
            locales.put(funcion.nombre, new LinkedHashMap<String, Tipo>());
            tamanoLocal.put(funcion.nombre, new HashMap<String, Integer>());
            if (funcion.esPrincipal()) analizar(funcion.nombre, programa.global);
            analizar(funcion.nombre, funcion.instrucciones);
        }
    }

    /*
     * analizar - Deduce los tipos de una lista de instrucciones de la funcion dada.
     * REGLAS  : un nombre toma el tipo de su declaracion o, si no tiene, el de la
     *           primera instruccion que le asigna un valor.
     */
    private void analizar(final String funcion, List<Instruccion> instrucciones) {
        Map<String, Tipo> propios = locales.get(funcion);
        for (Instruccion i : instrucciones) {
            // primero los nombres que la instruccion lee
            switch (i.clase) {
                case DECLARACION:
                    if (i.ambito.equals("global")) break;           // ya registrada
                    propios.put(i.nombre, i.tipo);
                    declarados.add(funcion + "." + i.nombre);
                    if (i.tamano >= 0) tamanoLocal.get(funcion).put(i.nombre, i.tamano);
                    break;
                case LEER_ARREGLO:
                    usarArreglo(funcion, i.nombre);
                    usar(funcion, i.indice);
                    break;
                case ESCRIBIR_ARREGLO:
                    usar(funcion, i.a);
                    usar(funcion, i.indice);
                    usarArreglo(funcion, i.nombre);
                    break;
                case LEER:
                    usar(funcion, i.indice);
                    if (i.indice != null) usarArreglo(funcion, i.nombre);
                    break;
                default:
                    usar(funcion, i.a);
                    usar(funcion, i.b);
            }
            // despues el nombre que la instruccion define
            String definido = nombreDefinido(i);
            if (definido != null) definir(funcion, definido, tipoResultado(i, new Consulta() {
                public Tipo tipo(Operando operando) { return TablaTipos.this.tipo(funcion, operando); }
                public Tipo tipo(String nombre)     { return TablaTipos.this.tipo(funcion, nombre); }
            }));
        }
    }

    /* Nombre que recibe un valor en la instruccion (o null si no define ninguno) */
    public static String nombreDefinido(Instruccion i) {
        switch (i.clase) {
            case COPIA: case BINARIA: case UNARIA: case CONVERSION: case LEER_ARREGLO: case LLAMADA:
                return i.destino;
            case LEER:
                return i.indice == null ? i.nombre : null;
            default:
                return null;
        }
    }

    /* Forma de consultar el tipo actual de un operando o un nombre */
    public interface Consulta {
        Tipo tipo(Operando operando);
        Tipo tipo(String nombre);
    }

    /*
     * tipoResultado - Tipo del valor que produce una instruccion. La usa esta tabla y
     *                 tambien GeneradorMIPS mientras genera, porque en el formato del anexo
     *                 un mismo temporal (t1) se reutiliza y puede cambiar de tipo.
     */
    public Tipo tipoResultado(Instruccion i, Consulta consulta) {
        switch (i.clase) {
            case COPIA:        return consulta.tipo(i.a);
            case BINARIA:      return tipoBinaria(i.operador, consulta.tipo(i.a), consulta.tipo(i.b));
            case UNARIA:       return i.operador.equals("!") ? Tipo.BOOLEAN : numerico(consulta.tipo(i.a));
            case CONVERSION:   return i.tipo;
            case LEER_ARREGLO: return consulta.tipo(i.nombre);
            case LLAMADA:      return tipoRetorno(i.funcion);
            case LEER:         return Tipo.INT;
            default:           return null;
        }
    }

    /* true si el nombre tiene un tipo fijo (declarado con global_, local_ o param_) */
    public boolean declarado(String funcion, String nombre) {
        return declarados.contains(funcion + "." + nombre) || declarados.contains("." + nombre);
    }

    /* Lista de avisos (arreglos usados sin declarar, por ejemplo) */
    public List<String> avisos() { return avisos; }

    /* Un nombre recibe un valor: si es nuevo, es local de la funcion con ese tipo */
    private void definir(String funcion, String nombre, Tipo tipo) {
        if (nombre == null || locales.get(funcion).containsKey(nombre) || globales.containsKey(nombre)) return;
        locales.get(funcion).put(nombre, tipo == null ? Tipo.INT : tipo);
    }

    /* Un nombre se lee: si nadie lo declaro ni le asigno nada antes, es global implicita */
    private void usar(String funcion, Operando operando) {
        if (operando != null && operando.esNombre()) usarNombre(funcion, operando.texto);
    }

    private void usarNombre(String funcion, String nombre) {
        if (!locales.get(funcion).containsKey(nombre) && !globales.containsKey(nombre))
            globales.put(nombre, Tipo.INT);
    }

    /*
     * usarArreglo - Un arreglo que nadie declaro (puede pasar en un 3D escrito a mano):
     *               se crea como arreglo global int de TAMANO_IMPLICITO elementos, para que
     *               escribir arr[i] no dane otras variables de la memoria.
     */
    private void usarArreglo(String funcion, String nombre) {
        if (locales.get(funcion).containsKey(nombre) || globales.containsKey(nombre)) {
            if (tamano(funcion, nombre) < 0 && esGlobal(funcion, nombre) && !declarado(funcion, nombre)) {
                tamanoGlobal.put(nombre, TAMANO_IMPLICITO);
                avisos.add("El arreglo '" + nombre + "' no esta declarado en el codigo intermedio; se reservaron "
                        + TAMANO_IMPLICITO + " elementos int en .data.");
            }
            return;
        }
        globales.put(nombre, Tipo.INT);
        tamanoGlobal.put(nombre, TAMANO_IMPLICITO);
        avisos.add("El arreglo '" + nombre + "' no esta declarado en el codigo intermedio; se reservaron "
                + TAMANO_IMPLICITO + " elementos int en .data.");
    }

    // ======================================================================
    // Reglas de tipos de las operaciones
    // ======================================================================

    /* Tipo del resultado de t3 = t1 op t2 */
    public static Tipo tipoBinaria(String operador, Tipo a, Tipo b) {
        switch (operador) {
            case "<": case "<=": case ">": case ">=": case "==": case "!=": case "&&": case "||":
                return Tipo.BOOLEAN;
            case "/":
                return Tipo.FLOAT;                        // division decimal
            case "//": case "%":
                return Tipo.INT;                          // division entera y residuo
            case "^":
                return a == Tipo.FLOAT ? Tipo.FLOAT : Tipo.INT;
            default:                                      // + - *
                return (a == Tipo.FLOAT || b == Tipo.FLOAT) ? Tipo.FLOAT : Tipo.INT;
        }
    }

    private static Tipo numerico(Tipo tipo) {
        return tipo == Tipo.FLOAT ? Tipo.FLOAT : Tipo.INT;
    }

    // ======================================================================
    // Consultas (las usan GeneradorMIPS y TraductorInstrucciones)
    // ======================================================================

    /* Tipo de un operando dentro de una funcion */
    public Tipo tipo(String funcion, Operando operando) {
        if (operando == null) return Tipo.INT;
        switch (operando.clase) {
            case ENTERO:   return Tipo.INT;
            case FLOTANTE: return Tipo.FLOAT;
            case CARACTER: return Tipo.CHAR;
            case CADENA:   return Tipo.STRING;
            case BOOLEANO: return Tipo.BOOLEAN;
            default:       return tipo(funcion, operando.texto);
        }
    }

    /* Tipo de un nombre: primero se busca en la funcion y despues en las globales */
    public Tipo tipo(String funcion, String nombre) {
        Map<String, Tipo> propios = locales.get(funcion);
        if (propios != null && propios.containsKey(nombre)) return propios.get(nombre);
        if (globales.containsKey(nombre)) return globales.get(nombre);
        return Tipo.INT;
    }

    public boolean esGlobal(String funcion, String nombre) {
        Map<String, Tipo> propios = locales.get(funcion);
        return (propios == null || !propios.containsKey(nombre)) && globales.containsKey(nombre);
    }

    /* Tamano de un arreglo (-1 si el nombre no es un arreglo) */
    public int tamano(String funcion, String nombre) {
        if (!esGlobal(funcion, nombre)) {
            Integer local = tamanoLocal.get(funcion).get(nombre);
            return local == null ? -1 : local;
        }
        Integer global = tamanoGlobal.get(nombre);
        return global == null ? -1 : global;
    }

    public Tipo tipoRetorno(String funcion) {
        Tipo tipo = retornos.get(funcion);
        return tipo == null ? Tipo.INT : tipo;
    }

    public boolean funcionDefinida(String funcion) { return retornos.containsKey(funcion); }

    /* Nombres locales de una funcion en orden de aparicion (para armar el marco) */
    public Map<String, Tipo> locales(String funcion) { return locales.get(funcion); }

    /* Globales en orden (para la seccion .data) */
    public Map<String, Tipo> globales() { return globales; }

    public int tamanoGlobal(String nombre) {
        Integer tamano = tamanoGlobal.get(nombre);
        return tamano == null ? -1 : tamano;
    }
}
