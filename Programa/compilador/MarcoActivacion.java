package compilador;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/*
 * ============================================================================
 * MarcoActivacion.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : calcular el registro de activacion (marco o frame) de una
 *                 funcion: en que posicion de la pila queda cada parametro, cada
 *                 variable local, cada arreglo local y cada temporal.
 * ENTRADAS      : la funcion y la TablaTipos (que ya sabe sus nombres locales).
 * SALIDAS       : el desplazamiento de cada nombre respecto a $fp y el tamano del
 *                 espacio de locales.
 * RESTRICCIONES : todo ocupa 4 bytes (un word): int, char, boolean, float y la
 *                 direccion de un string. Un arreglo de n elementos ocupa 4*n bytes
 *                 seguidos. Como cada llamada crea su propio marco, la recursion
 *                 funciona (cada activacion tiene sus propias variables).
 *
 * Organizacion del marco (la pila crece hacia abajo):
 *
 *        direcciones altas
 *        +--------------------+
 *        | parametro 1        |  8 + 4*(n-1)($fp)   (los mete el llamador con param,
 *        | ...                |                      en orden: el ultimo queda abajo)
 *        | parametro n        |  8($fp)
 *        +--------------------+
 *        | $ra (retorno)      |  4($fp)             estado de la maquina guardado
 *        | $fp del llamador   |  0($fp)  <- $fp     enlace de control
 *        +--------------------+
 *        | locales, arreglos  | -4($fp), -8($fp)... datos locales
 *        | y temporales       |
 *        +--------------------+  <- $sp
 *        direcciones bajas
 * ============================================================================
 */
public class MarcoActivacion {

    private final Map<String, Integer> desplazamientos = new HashMap<>();
    private final List<String> parametros = new ArrayList<>();
    private int tamanoLocales;   // bytes reservados debajo de $fp

    /*
     * MarcoActivacion - Arma el marco de la funcion.
     * ENTRADA : la funcion del 3D y la tabla de tipos.
     */
    public MarcoActivacion(ProgramaIntermedio.Funcion funcion, TablaTipos tipos) {
        // parametros: el llamador los mete en orden, el primero queda mas arriba
        for (Instruccion parametro : funcion.parametros) parametros.add(parametro.nombre);
        int cantidad = parametros.size();
        for (int i = 0; i < cantidad; i++)
            desplazamientos.put(parametros.get(i), 8 + 4 * (cantidad - 1 - i));

        // locales y temporales, en el orden en que aparecen
        int ocupado = 0;
        for (String nombre : tipos.locales(funcion.nombre).keySet()) {
            if (desplazamientos.containsKey(nombre)) continue;      // es parametro
            int tamano = tipos.tamano(funcion.nombre, nombre);
            ocupado += 4 * (tamano > 0 ? tamano : 1);
            // en un arreglo el desplazamiento es el de su elemento 0 (la direccion mas baja)
            desplazamientos.put(nombre, -ocupado);
        }
        tamanoLocales = ocupado;
    }

    /* Desplazamiento de un nombre respecto a $fp, o null si no es local de esta funcion */
    public Integer desplazamiento(String nombre) { return desplazamientos.get(nombre); }

    public int tamanoLocales() { return tamanoLocales; }

    public List<String> parametros() { return parametros; }
}
