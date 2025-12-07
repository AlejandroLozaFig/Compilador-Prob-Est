/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package codigo;

import java.io.File;


/**
 *
 * @author betoc
 */
public class Principal {
   
    
    public static void main(String[] args) {
     String ruta = "C:/Users/betoc/OneDrive/Documentos/NetBeansProjects/AnalizadorLexico/src/codigo/Lexer.flex";
     generarLexer(ruta);
     
    }
public static void generarLexer(String ruta) {
    try {
        File archivo = new File(ruta);
        JFlex.Main.generate(new File(ruta));
        System.out.println("Lexer generado correctamente.");
    } catch (Exception e) {
        e.printStackTrace();
    }
}



}
