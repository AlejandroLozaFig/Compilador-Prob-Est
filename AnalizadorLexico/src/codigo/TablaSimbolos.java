/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package codigo;

/**
 *
 * @author betoc
 */
  
import java.util.ArrayList;
import java.util.List;

public class TablaSimbolos {

    private static final ArrayList<Object[]> simbolos = new ArrayList<>();

    public static void agregar(String token, String tipo, int linea, int columna) {
        simbolos.add(new Object[]{token, tipo, linea, columna});
    }

    public static List<Object[]> obtener() {
        return new ArrayList<>(simbolos);
    }

    public static void limpiar() {
        simbolos.clear();
    }
}

