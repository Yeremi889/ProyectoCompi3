package compilador;

/*
 * ============================================================================
 * Instruccion.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : una linea del codigo de tres direcciones ya separada en partes,
 *                 para que el generador de MIPS no tenga que volver a leer texto.
 * ENTRADAS      : la crea LectorCodigoIntermedio al leer el archivo del 3D.
 * SALIDAS       : la clase de instruccion y sus campos (destino, operandos,
 *                 operador, etiqueta, funcion, etc.).
 * RESTRICCIONES : solo se llenan los campos que usa cada clase de instruccion
 *                 (ver la tabla de abajo); los demas quedan en null.
 *
 * Clase            Ejemplo del 3D                 Campos
 * ---------------  -----------------------------  ------------------------------
 * ETIQUETA         L3:   if_true:                 etiqueta
 * DECLARACION      local_int x   param_float y    ambito, tipo, nombre, tamano
 *                  global_int arr[5]
 * COPIA            x = t1   t1 = 5                destino, a
 * BINARIA          t3 = t1 + t2                   destino, a, operador, b
 * UNARIA           t2 = -t1   t2 = ! t1           destino, operador, a
 * CONVERSION       t2 = (float) t1                destino, tipo, a
 * LEER_ARREGLO     t2 = arr[t1]                   destino, nombre, indice
 * ESCRIBIR_ARREGLO arr[t1] = t2                   nombre, indice, a
 * SALTO            goto L1                        etiqueta
 * SALTO_SI         if t3 goto L1                  a, etiqueta
 * SALTO_SI_NO      ifFalse t3 goto L1             a, etiqueta
 * PARAMETRO        param t1                       a
 * LLAMADA          t3 = call suma, 2  call f, 0   destino (o null), funcion, cantidad
 * RETORNO          return t3   return             a (o null)
 * ESCRIBIR         write t1                       a
 * LEER             read x   read arr[t1]          nombre, indice (o null)
 * ============================================================================
 */
public class Instruccion {

    public enum Clase {
        ETIQUETA, DECLARACION, COPIA, BINARIA, UNARIA, CONVERSION, LEER_ARREGLO, ESCRIBIR_ARREGLO,
        SALTO, SALTO_SI, SALTO_SI_NO, PARAMETRO, LLAMADA, RETORNO, ESCRIBIR, LEER
    }

    public final Clase clase;
    public final String original;      // la linea tal como venia en el 3D (para comentarios)

    public String destino;             // nombre que recibe el resultado
    public Operando a, b;              // operandos
    public String operador;            // + - * / // % ^ < <= > >= == != && || ! -
    public String etiqueta;            // etiqueta (ETIQUETA y saltos)
    public String funcion;             // funcion llamada (LLAMADA)
    public int cantidad;               // cantidad de argumentos (LLAMADA)
    public String ambito;              // global, local o param (DECLARACION)
    public Tipo tipo;                  // tipo declarado o tipo de la conversion
    public String nombre;              // variable declarada, arreglo o destino de read
    public int tamano = -1;            // tamano del arreglo (DECLARACION), -1 si es escalar
    public Operando indice;            // indice del arreglo

    public Instruccion(Clase clase, String original) {
        this.clase = clase;
        this.original = original;
    }

    @Override
    public String toString() { return original; }
}
