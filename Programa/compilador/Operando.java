package compilador;

/*
 * ============================================================================
 * Operando.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : representar un operando de una instruccion de tres direcciones:
 *                 un nombre (variable o temporal) o un literal.
 * ENTRADAS      : el texto del operando tal como aparece en el codigo intermedio
 *                 (t3, x, 5, -2.5, 'a', "hola", true).
 * SALIDAS       : la clase del operando y su valor ya interpretado (por ejemplo el
 *                 codigo ASCII de un caracter o el texto de una cadena sin comillas).
 * RESTRICCIONES : un numero con punto es float, sin punto es int. true y false son
 *                 boolean. Todo lo demas que empiece con letra o '_' es un nombre.
 * ============================================================================
 */
public class Operando {

    /* Clases de operando */
    public enum Clase { NOMBRE, ENTERO, FLOTANTE, CARACTER, CADENA, BOOLEANO }

    public final Clase clase;
    public final String texto;      // texto original (para nombres: el nombre)

    private Operando(Clase clase, String texto) {
        this.clase = clase;
        this.texto = texto;
    }

    /*
     * desde - Crea el operando a partir de su texto.
     * ENTRADA : texto del operando (ya sin espacios alrededor).
     * SALIDA  : el Operando, o null si el texto esta vacio.
     */
    public static Operando desde(String texto) {
        if (texto == null) return null;
        texto = texto.trim();
        if (texto.isEmpty()) return null;
        if (texto.startsWith("\"")) return new Operando(Clase.CADENA, texto);
        if (texto.startsWith("'")) return new Operando(Clase.CARACTER, texto);
        if (texto.equals("true") || texto.equals("false")) return new Operando(Clase.BOOLEANO, texto);
        if (texto.matches("[-+]?\\d+\\.\\d*([eE][-+]?\\d+)?") || texto.matches("[-+]?\\d*\\.\\d+"))
            return new Operando(Clase.FLOTANTE, texto);
        if (texto.matches("[-+]?\\d+")) return new Operando(Clase.ENTERO, texto);
        return new Operando(Clase.NOMBRE, texto);
    }

    public boolean esNombre()   { return clase == Clase.NOMBRE; }
    public boolean esLiteral()  { return clase != Clase.NOMBRE; }

    /* Valor de un literal int (sirve tambien para true/false y caracteres) */
    public int valorEntero() {
        switch (clase) {
            case ENTERO:   return (int) Long.parseLong(texto.startsWith("+") ? texto.substring(1) : texto);
            case FLOTANTE: return (int) Double.parseDouble(texto);
            case BOOLEANO: return texto.equals("true") ? 1 : 0;
            case CARACTER: return codigoCaracter();
            default:       return 0;
        }
    }

    /* Valor de un literal como float, con el formato que acepta li.s (siempre con punto) */
    public String valorFlotante() {
        double valor;
        switch (clase) {
            case FLOTANTE: valor = Double.parseDouble(texto); break;
            default:       valor = valorEntero();
        }
        String resultado = Double.toString(valor);
        if (resultado.contains("E")) resultado = new java.math.BigDecimal(valor).toPlainString();
        if (!resultado.contains(".")) resultado += ".0";
        return resultado;
    }

    /*
     * codigoCaracter - Codigo ASCII de un literal 'a'. Acepta las secuencias de escape
     *                  mas comunes: '\n', '\t', '\0', '\\', '\''.
     */
    public int codigoCaracter() {
        String interior = texto.length() >= 2 ? texto.substring(1, texto.length() - 1) : "";
        if (interior.isEmpty()) return 0;
        if (interior.startsWith("\\") && interior.length() >= 2) {
            switch (interior.charAt(1)) {
                case 'n':  return 10;
                case 't':  return 9;
                case '0':  return 0;
                case 'r':  return 13;
                default:   return interior.charAt(1);
            }
        }
        return interior.charAt(0);
    }

    /*
     * contenidoCadena - Texto de un literal "..." sin las comillas y con las secuencias
     *                   de escape (\n, \t, \", \\) ya convertidas en sus caracteres.
     */
    public String contenidoCadena() {
        String interior = texto.length() >= 2 ? texto.substring(1, texto.length() - 1) : "";
        StringBuilder resultado = new StringBuilder();
        for (int i = 0; i < interior.length(); i++) {
            char c = interior.charAt(i);
            if (c == '\\' && i + 1 < interior.length()) {
                char siguiente = interior.charAt(++i);
                switch (siguiente) {
                    case 'n':  resultado.append('\n'); break;
                    case 't':  resultado.append('\t'); break;
                    case 'r':  resultado.append('\r'); break;
                    case '0':  resultado.append('\0'); break;
                    default:   resultado.append(siguiente);
                }
            } else {
                resultado.append(c);
            }
        }
        return resultado.toString();
    }

    @Override
    public String toString() { return texto; }
}
