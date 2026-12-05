package compilador;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/*
 * ============================================================================
 * ProgramaIntermedio.java
 * ----------------------------------------------------------------------------
 * OBJETIVO      : el codigo de tres direcciones ya leido y ordenado: la seccion
 *                 global y la lista de funciones, cada una con sus instrucciones.
 * ENTRADAS      : lo llena LectorCodigoIntermedio.
 * SALIDAS       : lo recorre GeneradorMIPS para escribir el .asm.
 * RESTRICCIONES : el procedimiento inicial es la funcion llamada "principal" o
 *                 "main" (en MIPS siempre se llama main).
 * ============================================================================
 */
public class ProgramaIntermedio {

    /* Una funcion del 3D: de "int_suma:" hasta "int_suma_end" */
    public static class Funcion {
        public final String nombre;              // suma
        public final Tipo tipoRetorno;           // int
        public final List<Instruccion> instrucciones = new ArrayList<>();
        public final List<Instruccion> parametros = new ArrayList<>();   // los param_tipo, en orden

        public Funcion(String nombre, Tipo tipoRetorno) {
            this.nombre = nombre;
            this.tipoRetorno = tipoRetorno;
        }

        public boolean esPrincipal() {
            return nombre.equals("principal") || nombre.equals("main");
        }
    }

    /* Instrucciones de la seccion global: declaraciones global_tipo y valores iniciales */
    public final List<Instruccion> global = new ArrayList<>();

    /* Funciones en el orden del archivo (la clave es el nombre) */
    public final Map<String, Funcion> funciones = new LinkedHashMap<>();

    /* Avisos del lector: lineas que no se reconocieron, funciones sin cerrar, etc. */
    public final List<String> avisos = new ArrayList<>();

    /* El procedimiento inicial (principal o main), o null si el 3D no tiene */
    public Funcion principal() {
        for (Funcion funcion : funciones.values())
            if (funcion.esPrincipal()) return funcion;
        return null;
    }
}
