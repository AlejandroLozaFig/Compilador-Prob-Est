package codigo;

import codigo.TablaSimbolos;
import codigo.TablaErrores;

%%
%class Lexer
%unicode
%public
%line
%column
%ignorecase

%function yylex
%type String

%{
    // código Java opcional
    public String lexeme;
%}

/* --- DEFINICIONES --- */

/* --- TIPOS DE DATOS --- */
TIPO_NUMERO   = "numero"
TIPO_BOOLEANO = "booleano"
TIPO_FLOTANTE = "flotante"
CONJUNTO      = "conjunto"


/* --- OPERADORES ARITMÉTICOS --- */
SUMA  = "+"
RESTA = "-"
MULT = "*"
DIV  = "/"
POT = "^"

MODULO = "%"

/* --- OPERADORES DE ASIGNACIÓN COMPUESTA --- */
SUMAIGUAL    = "+="
RESTAIGUAL   = "-="
MULTIIGUAL   = "*="
DIVIIGUAL    = "/="

/* --- OPERADOR DE MODELADO --- */
TILDE = "~"

MAYORIG    = ">="
MENORIG    = "<="
IGUAL      = "=="
DIFERENTE  = "!="
MAYOR      = ">"
MENOR      = "<"
ASIGNACION = "="

VAR      = "var"
FUNC     = "func"
SI       = "si"
ENTONCES = "entonces"
SINO     = "sino"
MIENTRAS = "mientras"
RETORNA  = "retorna"
IMPRIME  = "imprime"
HISTOGRAMA = "histograma"
DISPERSION = "dispersion"
REGRESION = "regresion"

/* --- DELIMITADORES --- */
CORCHEAA = "["
CORCHEAB = "]"
CORA      = "("
CORB      = ")"
LLAVEA    = "{"
LLAVEB    = "}"
COMA      = ","
PUNTO     = "."
PUNTOCOMA = ";"

MEDIA       = "media"
MEDIANA     = "mediana"
MODA        = "moda"
VARIANZA    = "varianza"
DESVEST     = "desvest"
POBLACION   = "poblacion"
MUESTRA     = "muestra"
FRECUENCIA  = "frecuencia"
RANGO       = "rango"
MEDIA_GEO   = "media_geo"
MEDIA_POND  = "media_pond"
CLASE       = "clase"
R_CUAD      = "r_cuad"
PENDIENTE   = "pendiente"
INTERCEPTO  = "intercepto"

DIST        = "dist"
PROB        = "prob"
COMB        = "comb"
PERM        = "perm"
UNION       = "union"
INTSEC      = "intsec"
COMPLEMENTO = "complemento"
FACTORIAL   = "factorial"
BAYES       = "bayes"
COND        = "cond"
ESPACIO     = "espacio"
ESPERANZA   = "esperanza"
ACUMULADA   = "acumulada"
DENSIDAD    = "densidad"
MASA        = "masa"


NORMAL      = "normal"
BINOMIAL    = "binomial"
POISSON     = "poisson"
UNIFORME    = "uniforme"
GEOMETRICA  = "geometrica"
EXPONENCIAL = "exponencial"
HIPERGEOMETRICA = "hipergeometrica"
STUDENT     = "student"
CHI_CUADRADA = "chi_cuadrada"
FISHER       = "fisher"

/* --- PALABRAS RESERVADAS (inicio-fin programa) --- */
HIPOTESIS  = "hipotesis"
CONCLUSION = "conclusion"
CORRELACION = "correlacion"

AND = "&&"
OR  = "||"
NOT = "!"


/* --- ALFABETO --- */
Let = [a-zA-Z_\u00F1\u00D1] // \u00F1='ñ', \u00D1='Ñ'
Dig = [0-9]
Identificador = {Let}({Let}|{Dig})*
Cadena = \"([^\"\\]|\\.)*\"
BOOLEANO = (verdadero|falso)
NUMERODEC = [+-]?{Dig}+.{Dig}+
NUMEROENT = [+-]?{Dig}+
esp = [ \t\r\n]+

%%

<YYINITIAL>{

/* --- OPERADORES ARITMÉTICOS --- */
{SUMA}   { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "SUMA"; }
{RESTA}  { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "RESTA"; }
{MULT}  { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "MULTI"; }
{DIV}   { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "DIVI"; }
{POT}  { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "POTEN"; }

/* --- OPERADORES ARITMÉTICOS (Adición) --- */
{MODULO}     { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "MODULO"; }
{TILDE}      { TablaSimbolos.agregar(yytext(), "OPERADOR_ARITMETICO", yyline+1, yycolumn+1); return "TILDE"; }

/* --- ASIGNACIONES COMPUESTAS (Adición) --- */
{SUMAIGUAL}  { TablaSimbolos.agregar(yytext(), "ASIGNACION_COMPUESTA", yyline+1, yycolumn+1); return "SUMAIGUAL"; }
{RESTAIGUAL} { TablaSimbolos.agregar(yytext(), "ASIGNACION_COMPUESTA", yyline+1, yycolumn+1); return "RESTAIGUAL"; }
{MULTIIGUAL} { TablaSimbolos.agregar(yytext(), "ASIGNACION_COMPUESTA", yyline+1, yycolumn+1); return "MULTIIGUAL"; }
{DIVIIGUAL}  { TablaSimbolos.agregar(yytext(), "ASIGNACION_COMPUESTA", yyline+1, yycolumn+1); return "DIVIIGUAL"; }

/* --- RELACIONALES --- */
{MAYORIG}    { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "MAYORIG"; }
{MENORIG}    { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "MENORIG"; }
{IGUAL}      { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "IGUAL"; }
{DIFERENTE}  { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "DIFERENTE"; }
{MAYOR}      { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "MAYOR"; }
{MENOR}      { TablaSimbolos.agregar(yytext(), "OPERADOR_RELACIONAL", yyline+1, yycolumn+1); return "MENOR"; }
{ASIGNACION} { TablaSimbolos.agregar(yytext(), "ASIGNACION", yyline+1, yycolumn+1); return "ASIGNACION"; }

/* --- PALABRAS RESERVADAS --- */
{VAR}        { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "VAR"; }
{FUNC}       { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "FUNC"; }
{SI}         { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "SI"; }
{ENTONCES}   { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "ENTONCES"; }
{SINO}       { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "SINO"; }
{MIENTRAS}   { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "MIENTRAS"; }
{RETORNA}    { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "RETORNA"; }
{IMPRIME}    { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "IMPRIME"; }
{HISTOGRAMA} { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "HISTOGRAMA"; }
{DISPERSION} { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "DISPERSION"; }
{REGRESION}  { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "REGRESION"; }
{CORRELACION} { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "CORRELACION"; }

/* --- PALABRAS RESERVADAS (Adiciones) --- */
{HIPOTESIS}  { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "HIPOTESIS"; }
{CONCLUSION} { TablaSimbolos.agregar(yytext(), "PALABRA_RESERVADA", yyline+1, yycolumn+1); return "CONCLUSION"; }

/* --- DELIMITADORES --- */
{CORA}       { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "PAR_A"; }
{CORB}       { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "PAR_C"; }
{LLAVEA}     { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "LLAVE_A"; }
{LLAVEB}     { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "LLAVE_B"; }
{COMA}       { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "COMA"; }
{PUNTO}      { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "PUNTO"; }
{PUNTOCOMA}  { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "PUNTOCOMA"; }
{CORCHEAA}   { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "CORCHEAA"; }
{CORCHEAB}   { TablaSimbolos.agregar(yytext(), "DELIMITADOR", yyline+1, yycolumn+1); return "CORCHEAB"; }

/* --- FUNCIONES ESTADÍSTICAS --- */
{MEDIA}       { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MEDIA"; }
{MEDIANA}     { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MEDIANA"; }
{MODA}        { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MODA"; }
{VARIANZA}    { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "VARIANZA"; }
{DESVEST}     { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "DESVEST"; }
{POBLACION}   { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "POBLACION"; }
{MUESTRA}     { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MUESTRA"; }
{FRECUENCIA}  { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "FRECUENCIA"; }
{RANGO}       { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "RANGO"; }
{MEDIA_GEO}   { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MEDIA_GEO"; }
{MEDIA_POND}  { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "MEDIA_POND"; }
{CLASE}       { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "CLASE"; }
{R_CUAD}      { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "R_CUAD"; }
{PENDIENTE}   { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "PENDIENTE"; }
{INTERCEPTO}  { TablaSimbolos.agregar(yytext(),"FUNCION_ESTADISTICA",yyline+1,yycolumn+1); return "INTERCEPTO"; }

/* --- PROBABILIDAD --- */
{DIST}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "DIST"; }
{PROB}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "PROB"; }
{COMB}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "COMB"; }
{PERM}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "PERM"; }
{UNION}       { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "UNION"; }
{INTSEC}      { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "INTSEC"; }
{COMPLEMENTO} { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "COMPLEMENTO"; }
{FACTORIAL}   { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "FACTORIAL"; }
{BAYES}       { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "BAYES"; }
{COND}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "COND"; }
{ESPACIO}     { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "ESPACIO_FUNC"; }
{ESPERANZA}   { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "ESPERANZA"; }
{ACUMULADA}   { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "ACUMULADA"; }
{DENSIDAD}    { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "DENSIDAD"; }
{MASA}        { TablaSimbolos.agregar(yytext(),"FUNCION_PROBABILIDAD",yyline+1,yycolumn+1); return "MASA"; }

/* --- DISTRIBUCIONES --- */
{NORMAL}          { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "NORMAL"; }
{BINOMIAL}        { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "BINOMIAL"; }
{POISSON}         { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "POISSON"; }
{UNIFORME}        { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "UNIFORME"; }
{GEOMETRICA}      { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "GEOMETRICA"; }
{EXPONENCIAL}     { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "EXPONENCIAL"; }
{HIPERGEOMETRICA} { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "HIPERGEOMETRICA"; }
{STUDENT}         { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "STUDENT"; }
{CHI_CUADRADA}    { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "CHI_CUADRADA"; }
{FISHER}          { TablaSimbolos.agregar(yytext(),"DISTRIBUCION",yyline+1,yycolumn+1); return "FISHER"; }


/* --- TIPOS DE DATOS --- */
{TIPO_NUMERO} {
    TablaSimbolos.agregar(yytext(), "TIPO_DATO", yyline+1, yycolumn+1);
    return "NUMERO";
}

{TIPO_BOOLEANO} {
    TablaSimbolos.agregar(yytext(), "TIPO_DATO", yyline+1, yycolumn+1);
    return "BOOLEANO";
}

{TIPO_FLOTANTE} {
    TablaSimbolos.agregar(yytext(), "TIPO_DATO", yyline+1, yycolumn+1);
    return "FLOTANTE";
}

{CONJUNTO} {
    TablaSimbolos.agregar(yytext(), "TIPO_DATO", yyline+1, yycolumn+1);
    return "CONJUNTO";
}


/* --- OPERADORES LÓGICOS --- */
{AND}     { TablaSimbolos.agregar(yytext(),"OPERADOR_LOGICO",yyline+1,yycolumn+1); return "AND"; }
{OR}      { TablaSimbolos.agregar(yytext(),"OPERADOR_LOGICO",yyline+1,yycolumn+1); return "OR"; }
{NOT}     { TablaSimbolos.agregar(yytext(),"OPERADOR_LOGICO",yyline+1,yycolumn+1); return "NOT"; }

/* BOOLEANO */
{BOOLEANO} {
    TablaSimbolos.agregar(yytext(),"BOOLEANO",yyline+1,yycolumn+1);
    return "BOOLEANO";
}

/* NÚMEROS: buscar decimales primero */
{NUMERODEC} {
    TablaSimbolos.agregar(yytext(),"NUMERO_DECIMAL",yyline+1,yycolumn+1);
    return "NUMERO_DECIMAL";
}
{NUMEROENT} {
    TablaSimbolos.agregar(yytext(),"NUMERO_ENTERO",yyline+1,yycolumn+1);
    return "NUMERO_ENTERO";
}

/* --- COMENTARIOS (Lógica Requerida) --- */
"//"[^\r\n]* { /* ignorar el comentario */ }

/* IDENTIFICADORES (debe ir después de las palabras reservadas) */
{Identificador} {
    TablaSimbolos.agregar(yytext(),"IDENTIFICADOR",yyline+1,yycolumn+1);
    return "IDENTIFICADOR";
}

/* CADENAS */
{Cadena} {
    String contenido = yytext().substring(1, yytext().length() - 1);
    TablaSimbolos.agregar(contenido,"CADENA",yyline+1,yycolumn+1);
    return "CADENA";
}

/* ESPACIOS */
{esp} { /* ignorar (no retornar) */ }

/* Regla para fin de archivo */
<<EOF>> { return null; }

}


/* ------------------
        ERRORES
   ------------------ */
/* L-01 carácter no válido */
. {
    TablaErrores.agregar(yytext(), "L-01: CARACTER_NO_VALIDO", yyline+1, yycolumn+1);
}

/* L-02 identificador mal formado */
{Dig}+{Let}+({Let}|{Dig})* {
    TablaErrores.agregar(yytext(), "L-02: IDENTIFICADOR_MAL_FORMADO", yyline+1, yycolumn+1);
}

/* L-03 cadena no cerrada */
\"[^\"\n]*\n {
    TablaErrores.agregar(yytext(), "L-03: CADENA_NO_CERRADA", yyline+1, yycolumn+1);
}

/* L-04 número mal formado */
[+-]?{Dig}+\.{Dig}+\.{Dig}+ {
    TablaErrores.agregar(yytext(), "L-04: NUMERO_MAL_FORMADO", yyline+1, yycolumn+1);
}



/* ================
   ERROR LÉXICO
   ================ 
. {
    System.err.println(
        "Error léxico: '" + yytext() + "' en línea "
        + (yyline + 1) + ", columna " + (yycolumn + 1)
    );
    TablaSimbolos.agregar(yytext(), "ERROR", yyline+1, yycolumn+1);
    return "ERROR";
}*/