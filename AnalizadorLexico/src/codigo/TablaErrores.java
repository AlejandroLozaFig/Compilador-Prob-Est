/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package codigo;

import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author betoc
 */


public class TablaErrores {
    private static final ArrayList<Object[]> errores = new ArrayList<>();

    public static void agregar(String token, String tipo, int linea, int columna) {
        errores.add(new Object[]{token, tipo, linea, columna});
    }

    public static List<Object[]> obtener() {
        return new ArrayList<>(errores);
    }

    public static void limpiar() {
        errores.clear();
    }
}
