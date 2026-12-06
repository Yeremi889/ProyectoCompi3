package compilador;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.List;

/*
 * objetivo: 
 * para leer el codigo que se esta esribiendo y despues pasarlo por el jflex,
 * luego el cup para ver si lo que se esta mandando en codigo no tiene errores
 * 
 * entradas: la ruta del archivo de texto que se va a analizar
 * 
 * salidas: crea los reportes despues de la revision para poder verificar tokens, tablas de símbolos, 
 *  lexico y sintaxis para ver los resultados
 * 
 * restricciones: ser un archivo que exista en la direccion que se esta poniendo y se tiene que conectar al CUP
 */
public class Main {
    /*
     * main - Punto de entrada del compilador.
     * USO     : java compilador.Main <archivo_fuente> [carpeta_salida]
     *               compila el archivo y, si es valido, genera el codigo intermedio y el
     *               codigo MIPS <archivo_fuente sin extension>.asm junto al fuente.
     *           java compilador.Main -3d <archivo_codigo_intermedio> [archivo.asm]
     *               genera MIPS a partir de un codigo intermedio que no genero el
     *               compilador (por ejemplo uno escrito a mano con el formato del anexo).
     *           java compilador.Main
     *               abre una ventana para elegir el archivo fuente.
     */
    public static void main(String[] args) {
        if (args.length >= 2 && args[0].equalsIgnoreCase("-3d")) {
            String destino = args.length > 2 ? args[2] : archivoAsm(args[1]);
            generarMIPS(args[1], destino, args[1]);
            return;
        }

        String archivoFuente;
        if (args.length >= 1) {
            archivoFuente = args[0];
        } else {
            archivoFuente = elegirArchivo();
            if (archivoFuente == null) {
                System.err.println("Uso: java compilador.Main <archivo_fuente> [carpeta_salida]");
                System.err.println("     java compilador.Main -3d <codigo_intermedio.txt> [archivo.asm]");
                return;
            }
        }
        String salida = args.length > 1 ? args[1] : ".";
        new File(salida).mkdirs();

        System.out.println("==================================================");
        System.out.println("            Compilador Proyecto 03                ");
        System.out.println("==================================================");
        System.out.println("Analizando: " + archivoFuente);

        try {
            // ==========================================================
            // analiador lexico:
            // ==========================================================
            Lexer lexerTokens;
            try (Reader in = new InputStreamReader(new FileInputStream(archivoFuente), StandardCharsets.UTF_8)) {
                lexerTokens = new Lexer(in);
                // lee el codigo sacando los tokens para ir revisando detenidamente hasta terminar de revisar el documento
                while (lexerTokens.next_token().sym != sym.EOF) { 
                }
            }

            // se guardan los tokens y las tablas de simbolos en los archivos que se van a generar de los reportes al final
            escribir(salida + "/tokens.txt", lexerTokens.getTablaSimbolos()::escribirTokens);
            escribir(salida + "/tablas_simbolos.txt", lexerTokens.getTablaSimbolos()::escribirTablas);
            
            List<String> erroresLexicos = lexerTokens.getErrores();
            escribir(salida + "/errores_lexicos.txt", pw -> {
                if (erroresLexicos.isEmpty()) pw.println("Sin errores lexicos.");
                for (String e : erroresLexicos) pw.println(e);
            });

            System.out.println("\nReportes léxicos generados:");
            System.out.println("  - tokens.txt");
            System.out.println("  - tablas_simbolos.txt");
            System.out.println("  - errores_lexicos.txt");

            // ==========================================================
            // analizador sintactico
            // ==========================================================
            Reader lectorParser = new InputStreamReader(new FileInputStream(archivoFuente), StandardCharsets.UTF_8);
            Lexer scannerParser = new Lexer(lectorParser);
            parser sintactico = new parser(scannerParser);

            // se revisa si hay errores activando el panico por si se encuentran errores, que se anote lo que esta mal,
            // se pasa por alto la parte mala y luego se sigue revisando el resto del codigo
            try {
                sintactico.parse();
            } catch (Exception e) {
                // si el error ya es demasiado fuerte y rompe la estructura, se va al exception y se guarda de igual forma
            }

            // se anotan aqui los errores que se pudieron encontrar para escribirlos en el txt del reporte
            List<String> erroresSintacticos = sintactico.erroresSintacticos;
            escribir(salida + "/errores_sintacticos.txt", pw -> {
                if (erroresSintacticos.isEmpty()) pw.println("Sin errores sintacticos.");
                for (String e : erroresSintacticos) pw.println(e);
            });
            System.out.println("  - errores_sintacticos.txt");

            // ==========================================================
            // analizador semantico (se hizo durante el parse, con las acciones del .cup)
            // ==========================================================
            TablaSemantica tablaSemantica = sintactico.tabla;
            tablaSemantica.verificarPrincipal();     // debe haber al menos un principal
            List<String> erroresSemanticos = tablaSemantica.getErrores();
            for (String e : erroresSemanticos) System.out.println(e);
            escribir(salida + "/errores_semanticos.txt", pw -> {
                if (erroresSemanticos.isEmpty()) pw.println("Sin errores semanticos.");
                for (String e : erroresSemanticos) pw.println(e);
            });
            escribir(salida + "/tabla_simbolos_semantica.txt", tablaSemantica::escribirTabla);
            System.out.println("  - errores_semanticos.txt");
            System.out.println("  - tabla_simbolos_semantica.txt");

            // ========================================================================
            // dar el resultado de la evaluacion del codigo que se le dio al analizador
            // (es valido solo si no hay errores lexicos, sintacticos ni semanticos)
            // ========================================================================
            boolean valido = erroresLexicos.isEmpty() && erroresSintacticos.isEmpty() && erroresSemanticos.isEmpty();

            // ==========================================================
            // codigo intermedio (se armo durante el parse, con las acciones del .cup)
            // solo se escribe si el programa no tiene ningun error
            // ==========================================================
            File archivoCodigo = new File(salida, "codigo_intermedio.txt");
            String archivoMIPS = archivoAsm(archivoFuente);
            if (valido) {
                escribir(archivoCodigo.getPath(), sintactico.generador::escribir);
                System.out.println("  - codigo_intermedio.txt");

                // ======================================================
                // codigo destino MIPS: se genera A PARTIR del archivo de
                // codigo intermedio (se vuelve a leer el texto del 3D)
                // ======================================================
                generarMIPS(archivoCodigo.getPath(), archivoMIPS, archivoFuente);
            } else {
                archivoCodigo.delete();   // no dejar el de una corrida anterior
                new File(archivoMIPS).delete();
                System.out.println("  (no se genero codigo_intermedio.txt ni el codigo MIPS porque el programa tiene errores)");
            }

            System.out.println("\n==================================================");
            System.out.println(valido
                ? " Resultado: el programa es valido"
                : " Resultado: el programa NO es valido ("
                  + erroresLexicos.size() + " lexicos, " + erroresSintacticos.size() + " sintacticos, "
                  + erroresSemanticos.size() + " semanticos)");
            System.out.println("==================================================");

        } catch (Exception e) {
            System.err.println("Error al procesar el archivo: " + e.getMessage());
        }
    }

    /*
     * generarMIPS - Lee un archivo de codigo de tres direcciones y escribe el codigo MIPS.
     * ENTRADA : ruta del codigo intermedio, ruta del .asm y nombre del fuente (para el
     *           encabezado del .asm).
     * SALIDA  : el archivo .asm, listo para cargarlo en QtSpim.
     */
    private static void generarMIPS(String codigoIntermedio, String archivoMIPS, String origen) {
        try {
            ProgramaIntermedio programa = LectorCodigoIntermedio.leer(codigoIntermedio);
            GeneradorMIPS generador = new GeneradorMIPS(programa);
            String asm = generador.generar(new File(origen).getName());
            try (PrintWriter pw = new PrintWriter(new OutputStreamWriter(new FileOutputStream(archivoMIPS),
                    StandardCharsets.US_ASCII))) {
                pw.print(asm);
            }
            for (String aviso : generador.avisos()) System.out.println("  Aviso: " + aviso);
            System.out.println("  - " + archivoMIPS + "  (codigo MIPS para QtSpim)");
        } catch (IOException e) {
            System.err.println("No se pudo generar el codigo MIPS: " + e.getMessage());
        }
    }

    /* archivoAsm - Mismo nombre del fuente con extension .asm (prueba.txt -> prueba.asm) */
    static String archivoAsm(String fuente) {
        File archivo = new File(fuente);
        String nombre = archivo.getName();
        int punto = nombre.lastIndexOf('.');
        String base = punto > 0 ? nombre.substring(0, punto) : nombre;
        File carpeta = archivo.getAbsoluteFile().getParentFile();
        return new File(carpeta, base + ".asm").getPath();
    }

    /* elegirArchivo - Ventana para escoger el archivo fuente (si no se paso por parametro) */
    private static String elegirArchivo() {
        try {
            javax.swing.JFileChooser selector = new javax.swing.JFileChooser(new File("."));
            selector.setDialogTitle("Seleccione el archivo fuente");
            if (selector.showOpenDialog(null) == javax.swing.JFileChooser.APPROVE_OPTION)
                return selector.getSelectedFile().getPath();
        } catch (java.awt.HeadlessException sinPantalla) {
            // sin interfaz grafica: se usa la linea de comandos
        }
        return null;
    }

    // esto se usa como ayuda para generar los reportes, con esto se abren los rchivos y luego solo los cierra 
    private static void escribir(String ruta, java.util.function.Consumer<PrintWriter> c) throws IOException {
        try (PrintWriter pw = new PrintWriter(new OutputStreamWriter(new FileOutputStream(ruta), StandardCharsets.UTF_8))) { 
            c.accept(pw); 
        }
    }
}