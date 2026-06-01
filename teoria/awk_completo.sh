#!/usr/bin/env bash
# =============================================================================
#              GUIA COMPLETA DE AWK
#              Desde cero: sintaxis, variables, funciones y ejercicios
# =============================================================================
#
# Para ejecutar cualquier ejemplo, copia la línea en la terminal.
# Los archivos de datos de ejemplo se generan al final de este script.


# =============================================================================
# 1. ¿QUÉ ES AWK?
# =============================================================================
# awk es un lenguaje de procesamiento de texto orientado a registros y campos.
# Lee un archivo (o stdin) línea a línea, divide cada línea en campos
# y ejecuta bloques de código cuando se cumple un patrón.
#
# Estructura básica:
#
#   awk 'patrón { acción }' archivo
#
# Se pueden encadenar varios bloques patrón/acción:
#
#   awk 'patrón1 { acción1 }  patrón2 { acción2 }' archivo
#
# Si se omite el patrón → la acción se aplica a TODAS las líneas.
# Si se omite la acción → se imprime la línea completa ($0).


# =============================================================================
# 2. VARIABLES INTERNAS (AUTOMÁTICAS)
# =============================================================================
#
#  $0        Línea completa (registro completo)
#  $1,$2..   Campos 1, 2, ... de la línea actual
#  $NF       Último campo  (NF = número de campos)
#  $(NF-1)   Penúltimo campo
#  NR        Número de registro (línea) actual — se incrementa con cada línea
#  NF        Número de campos en la línea actual
#  FNR       Número de línea dentro del archivo actual (útil con varios archivos)
#  FS        Field Separator — separador de entrada  (por defecto: espacio/tab)
#  OFS       Output Field Separator — separador de salida (por defecto: espacio)
#  RS        Record Separator — separador de registros (por defecto: \n)
#  ORS       Output Record Separator (por defecto: \n)
#  FILENAME  Nombre del archivo que se está procesando
#  ARGC      Número de argumentos pasados a awk
#  ARGV      Array con los argumentos
#
# Ejemplo rápido (con datos.dat):
#   $ awk '{ print NR, NF, $1, $NF }' datos.dat


# =============================================================================
# 3. BLOQUES ESPECIALES: BEGIN y END
# =============================================================================
# BEGIN { }  → Se ejecuta UNA VEZ antes de leer ninguna línea
# END   { }  → Se ejecuta UNA VEZ después de procesar todas las líneas

# Cabecera y pie de tabla:
# $ awk 'BEGIN { print "=== Inicio ===" }
#        { print $0 }
#        END   { print "=== Fin: " NR " líneas ===" }' datos.dat

# Inicializar variables en BEGIN:
# $ awk 'BEGIN { suma=0 } { suma+=$2 } END { print "Total col2:", suma }' datos.dat

# Cambiar el separador de campo en BEGIN:
# $ awk 'BEGIN { FS=":" } { print $1, $3 }' /etc/passwd
# (equivalente a:  awk -F':' '{ print $1, $3 }' /etc/passwd )


# =============================================================================
# 4. SEPARADORES DE CAMPO (FS / OFS)
# =============================================================================

# Separador de entrada: -F en línea de comandos o FS en BEGIN
# $ awk -F',' '{ print $1, $2 }' archivo.csv
# $ awk 'BEGIN{ FS="," } { print $1, $2 }' archivo.csv

# Separador de salida (OFS): cambia el carácter entre campos en print
# $ awk -F',' 'BEGIN{ OFS=" | " } { print $1, $2, $3 }' archivo.csv

# Separador de múltiples caracteres o regex:
# $ awk -F'[,;]' '{ print $1 }' archivo.txt      # coma O punto y coma
# $ awk -F'  *' '{ print $2 }' archivo.txt        # uno o más espacios

# Reconstruir la línea con OFS:
# $1=$1  fuerza la reconstrucción de $0 con el nuevo OFS
# $ awk -F',' 'BEGIN{ OFS="\t" } { $1=$1; print }' archivo.csv


# =============================================================================
# 5. PATRONES
# =============================================================================

# --- 5.1 Expresiones regulares ---
# /regex/   → coincide si la línea contiene el patrón
# !/regex/  → coincide si la línea NO contiene el patrón

# $ awk '/^[Mm]aria/' datos.dat          # Líneas que empiezan por "Maria" o "maria"
# $ awk '/bash$/' /etc/passwd            # Líneas que terminan en "bash"
# $ awk '!/^#/' archivo.conf             # Líneas que NO son comentarios

# --- 5.2 Comparaciones ---
# $ awk '$3 > 50'         datos.dat      # col3 > 50
# $ awk '$1 == "pedro"'   datos.dat      # col1 es "pedro"
# $ awk '$2 >= 10'        datos.dat
# $ awk 'NR > 2 && NR < 6' datos.dat    # Líneas 3, 4 y 5

# --- 5.3 Rango de líneas (patrón1, patrón2) ---
# Procesa desde la línea que coincide con patrón1 hasta patrón2 (inclusive)
# $ awk '/pedro/,/elena/' datos.dat

# --- 5.4 Número de línea ---
# $ awk 'NR==1'         datos.dat        # Solo la primera línea (cabecera)
# $ awk 'NR>1'          datos.dat        # Saltar cabecera
# $ awk 'NR%2==0'       datos.dat        # Solo líneas pares
# $ awk 'NR>=3 && NR<=5' datos.dat       # Líneas 3 a 5

# --- 5.5 Coincidencia en un campo concreto: ~ y !~ ---
# $ awk '$1 ~ /^[aeiou]/'  datos.dat    # col1 empieza por vocal
# $ awk '$1 !~ /^[aeiou]/' datos.dat    # col1 NO empieza por vocal


# =============================================================================
# 6. OPERADORES
# =============================================================================

# Aritméticos:   +  -  *  /  %  ^  (potencia)
# Comparación:   ==  !=  <  <=  >  >=
# Lógicos:       &&  ||  !
# Concatenación: espacio entre valores  ("hola" " " "mundo" → "hola mundo")
# Asignación:    =  +=  -=  *=  /=  %=  ^=
# Incremento:    ++  --  (prefijo y postfijo)
# Ternario:      condición ? valor_si_true : valor_si_false

# $ awk '{ print ($2 > 10) ? "alto" : "bajo" }' datos.dat


# =============================================================================
# 7. ESTRUCTURAS DE CONTROL
# =============================================================================

# --- if / else ---
# $ awk '{
#     if ($2 > 15)
#         print $1, "alto"
#     else if ($2 > 8)
#         print $1, "medio"
#     else
#         print $1, "bajo"
# }' datos.dat

# --- while ---
# $ awk '{
#     i=1
#     while (i <= NF) {
#         printf "campo[%d]=%s  ", i, $i
#         i++
#     }
#     print ""
# }' datos.dat

# --- for (estilo C) ---
# $ awk '{
#     for (i=1; i<=NF; i++)
#         printf "%s ", $i
#     print ""
# }' datos.dat

# --- for (sobre array) ---
# $ awk '{
#     for (clave in arr)
#         print clave, arr[clave]
# }' datos.dat

# --- do...while ---
# $ awk 'BEGIN {
#     i=1
#     do { print i; i++ } while (i<=5)
# }'

# --- break y continue ---
# $ awk '{
#     for (i=1; i<=NF; i++) {
#         if ($i == "0") continue
#         if ($i > 100)  break
#         print $i
#     }
# }' datos.dat

# --- next (saltar al siguiente registro) ---
# $ awk '/^#/ { next } { print }' archivo.conf  # Ignorar comentarios

# --- exit (terminar awk) ---
# $ awk 'NR==5 { exit } { print }' datos.dat    # Procesar solo las 5 primeras líneas


# =============================================================================
# 8. ARRAYS (ASOCIATIVOS)
# =============================================================================
# En awk todos los arrays son asociativos (clave → valor).
# No se declaran; se crean al asignar.

# Contar ocurrencias:
# $ awk '{ conteo[$1]++ } END { for (k in conteo) print k, conteo[k] }' datos.dat

# Sumar por categoría:
# $ awk '{ suma[$1]+=$2 } END { for (k in suma) print k, suma[k] }' datos.dat

# Comprobar si existe una clave:
# $ awk '{ if ($1 in conteo) print $1, "ya visto" }' datos.dat

# Eliminar una clave:
# $ awk '{ delete conteo[$1] }' datos.dat

# Arrays multidimensionales (se simula con clave compuesta):
# $ awk '{ mat[$1][$2]+=$3 }' datos.dat         # awk moderno (gawk)
# $ awk '{ mat[$1","$2]+=$3 }' datos.dat        # compatible POSIX

# Ordenar claves (necesita gawk o sort externo):
# $ awk '{ c[$1]++ } END { for (k in c) print c[k], k }' datos.dat | sort -rn


# =============================================================================
# 9. FUNCIONES DE CADENA
# =============================================================================

# length(s)          → longitud de la cadena (sin arg: longitud de $0)
# substr(s, i, n)    → subcadena de s desde posición i, longitud n (base 1)
# index(s, t)        → posición de t dentro de s (0 si no encontrado)
# split(s, arr, fs)  → divide s por fs y guarda en arr; devuelve nº de partes
# sub(r, s, t)       → reemplaza la PRIMERA ocurrencia de regex r por s en t
# gsub(r, s, t)      → reemplaza TODAS las ocurrencias de regex r por s en t
# match(s, r)        → posición donde r coincide en s; pone RSTART y RLENGTH
# sprintf(fmt, ...)  → como printf pero devuelve la cadena en lugar de imprimirla
# tolower(s)         → convierte a minúsculas
# toupper(s)         → convierte a mayúsculas

# Ejemplos:
# $ awk '{ print length($1), toupper($1) }' datos.dat
# $ awk '{ print substr($1, 1, 3) }' datos.dat      # Primeras 3 letras
# $ awk '{ gsub(/a/, "A"); print }' datos.dat        # Sustituir todas las 'a' por 'A'
# $ awk '{ n=split($0, partes, ","); for(i=1;i<=n;i++) print partes[i] }' arch.csv


# =============================================================================
# 10. FUNCIONES MATEMÁTICAS
# =============================================================================

# sin(x)    cos(x)    atan2(y,x)
# exp(x)    log(x)
# sqrt(x)
# int(x)    → trunca al entero (no redondea)
# rand()    → número aleatorio [0,1)
# srand(s)  → semilla para rand(); sin arg usa la hora actual

# $ awk 'BEGIN { srand(); for(i=1;i<=5;i++) print int(rand()*100)+1 }'
# $ awk '{ print $1, sqrt($2^2 + $3^2) }' datos.dat


# =============================================================================
# 11. FUNCIONES DEFINIDAS POR EL USUARIO
# =============================================================================

# function nombre(param1, param2,    local1, local2) {
#     ...
#     return valor
# }
# Nota: las variables locales se declaran como parámetros extra (convención)

# $ awk '
# function max(a, b) { return (a > b) ? a : b }
# function min(a, b) { return (a < b) ? a : b }
# {
#     print $1, "max:", max($2,$3), "min:", min($2,$3)
# }
# ' datos.dat


# =============================================================================
# 12. PRINTF Y FORMAT
# =============================================================================
# printf funciona igual que en C:
#
# %s   cadena
# %d   entero decimal
# %f   flotante          (%8.2f → ancho 8, 2 decimales)
# %e   notación científica
# %g   el más corto entre %f y %e
# %-10s → alineado a la izquierda en campo de 10 caracteres
# %05d  → relleno con ceros hasta 5 dígitos

# $ awk '{ printf "%-10s %6.2f %6.2f\n", $1, $2, $3 }' datos.dat


# =============================================================================
# 13. MÚLTIPLES ARCHIVOS Y PIPES
# =============================================================================

# Procesar varios archivos (FNR se reinicia por archivo, NR no):
# $ awk 'FNR==1 { print "--- Archivo:", FILENAME }
#        { print NR, FNR, $0 }' archivo1.dat archivo2.dat

# Redirigir salida a un archivo dentro de awk:
# $ awk '{ print > "salida.txt" }' datos.dat
# $ awk '{ print >> "salida.txt" }' datos.dat   # Append

# Enviar salida a un comando:
# $ awk '{ print | "sort -rn" }' datos.dat
# $ awk '{ print | "mail -s Informe admin@host" }' datos.dat

# Leer de un comando (getline):
# $ awk 'BEGIN { while (("date" | getline linea) > 0) print linea }'

# Leer de stdin con getline:
# $ awk '{ getline respuesta < "/dev/tty"; print "Dijiste:", respuesta }' datos.dat


# =============================================================================
# 14. OPCIONES DE LÍNEA DE COMANDOS
# =============================================================================

# -F sep         Separador de campos
# -v var=valor   Asignar variable antes de ejecutar (disponible en BEGIN)
# -f script.awk  Leer el programa awk desde un archivo
# -W compat      Modo compatibilidad POSIX (según implementación)

# Pasar variable de shell a awk con -v:
# umbral=10
# $ awk -v u="$umbral" '$2 > u { print }' datos.dat

# Usar un script awk externo:
# $ awk -f mi_script.awk datos.dat


# =============================================================================
# 15. RECETAS ÚTILES (one-liners)
# =============================================================================

# Número de líneas (equivalente a wc -l):
# $ awk 'END { print NR }' datos.dat

# Sumar una columna:
# $ awk '{ s+=$2 } END { print s }' datos.dat

# Media de una columna:
# $ awk '{ s+=$2 } END { print s/NR }' datos.dat

# Máximo y mínimo:
# $ awk 'NR==1 { max=$2; min=$2 }
#        $2>max { max=$2 }
#        $2<min { min=$2 }
#        END { print "max:", max, "min:", min }' datos.dat

# Eliminar líneas duplicadas (conservando orden):
# $ awk '!visto[$0]++' datos.dat

# Imprimir líneas únicas de un campo:
# $ awk '!visto[$1]++' datos.dat

# Imprimir solo líneas pares/impares:
# $ awk 'NR%2==0' datos.dat     # pares
# $ awk 'NR%2!=0' datos.dat     # impares

# Invertir el orden de los campos:
# $ awk '{ for(i=NF;i>=1;i--) printf "%s%s", $i, (i>1?OFS:ORS) }' datos.dat

# Transponer (filas ↔ columnas):
# $ awk '{ for(i=1;i<=NF;i++) mat[i][NR]=$i }
#        END { for(i=1;i<=NF;i++) { for(j=1;j<=NR;j++) printf "%s ", mat[i][j]; print "" } }' datos.dat

# Añadir número de línea al inicio:
# $ awk '{ print NR": "$0 }' datos.dat

# Imprimir entre dos patrones (inclusive):
# $ awk '/INICIO/,/FIN/' datos.dat

# Contar palabras:
# $ awk '{ palabras+=NF } END { print palabras }' datos.dat

# Mostrar columnas en orden diferente:
# $ awk '{ print $3, $1, $2 }' datos.dat

# Filtrar CSV y reformatear:
# $ awk -F',' '$3 > 100 { printf "%s,%.2f\n", $1, $3*1.21 }' ventas.csv

# Procesar /etc/passwd — usuarios con shell bash:
# $ awk -F':' '$7~/bash/ { print $1 }' /etc/passwd

# Contar usuarios por shell:
# $ awk -F':' '{ shells[$7]++ } END { for(s in shells) print shells[s], s }' /etc/passwd | sort -rn


# =============================================================================
# 16. EJERCICIOS CON datos.dat
# =============================================================================
#
# Archivo datos.dat:
#   maria    8.9   54.2
#   pedro    15.2  20.2
#   ana      7.6   5.6
#   carlos   20.3  8.9
#   elena    10.8  43.2
#   sergio   3.4   4.4
#   laura    6.7   5.5
#   david    9.2   6.6

echo "=== Generando datos.dat ==="
cat << 'EOF' > /tmp/datos.dat
maria    8.9   54.2
pedro    15.2  20.2
ana      7.6   5.6
carlos   20.3  8.9
elena    10.8  43.2
sergio   3.4   4.4
laura    6.7   5.5
david    9.2   6.6
EOF

echo ""
echo "--- EJ1: Imprimir solo la primera columna ---"
awk '{ print $1 }' /tmp/datos.dat

echo ""
echo "--- EJ2: Columnas 1 y 3 ---"
awk '{ print $1, $3 }' /tmp/datos.dat

echo ""
echo "--- EJ3: Suma de la columna 3 ---"
awk '{ suma += $3 } END { print "Suma col3:", suma }' /tmp/datos.dat

echo ""
echo "--- EJ4: Media de la columna 3 ---"
awk '{ suma += $3 } END { printf "Media col3: %.4f\n", suma/NR }' /tmp/datos.dat

echo ""
echo "--- EJ5: Número de líneas ---"
awk 'END { print "Líneas:", NR }' /tmp/datos.dat

echo ""
echo "--- EJ6: Líneas donde col2 > 10 ---"
awk '$2 > 10 { print }' /tmp/datos.dat

echo ""
echo "--- EJ7: Líneas donde col2 > 10 Y col3 > 10 ---"
awk '$2 > 10 && $3 > 10 { print }' /tmp/datos.dat

echo ""
echo "--- EJ8: Líneas donde col2 > 10 O col3 > 10 ---"
awk '$2 > 10 || $3 > 10 { print }' /tmp/datos.dat

echo ""
echo "--- EJ9: Suma de col2 + col3 por fila ---"
awk '{ suma=$2+$3; print $1, $2, $3, "→", suma }' /tmp/datos.dat

echo ""
echo "--- EJ10: Total de col2+col3 al final ---"
awk '{ suma += $2+$3 } END { print "Total:", suma }' /tmp/datos.dat

echo ""
echo "--- EJ11: Tabla formateada con cabecera ---"
awk 'BEGIN { printf "%-10s %8s %8s %8s\n", "Nombre", "Col2", "Col3", "Suma"
             print  "------------------------------------" }
     { printf "%-10s %8.2f %8.2f %8.2f\n", $1, $2, $3, $2+$3 }
     END { print "------------------------------------" }' /tmp/datos.dat

echo ""
echo "--- EJ12: Máximo y mínimo de col2 ---"
awk 'NR==1 { max=$2; min=$2 }
     $2>max { max=$2 }
     $2<min { min=$2 }
     END { print "Máx col2:", max, "| Mín col2:", min }' /tmp/datos.dat

echo ""
echo "--- EJ13: Clasificar por col2 (alto/medio/bajo) ---"
awk '{
    if ($2 > 15)      nivel="alto"
    else if ($2 > 8)  nivel="medio"
    else              nivel="bajo"
    print $1, "→", nivel
}' /tmp/datos.dat

echo ""
echo "--- EJ14: Contar cuántos hay en cada nivel ---"
awk '{
    if ($2 > 15)      niveles["alto"]++
    else if ($2 > 8)  niveles["medio"]++
    else              niveles["bajo"]++
}
END {
    for (n in niveles) print n":", niveles[n]
}' /tmp/datos.dat

echo ""
echo "--- EJ15: Reemplazar valores con sub/gsub ---"
awk '{ gsub(/a/, "@"); print }' /tmp/datos.dat

echo ""
echo "--- EJ16: Mostrar solo nombre en mayúsculas y longitud ---"
awk '{ print toupper($1), "(longitud:", length($1)")" }' /tmp/datos.dat

echo ""
echo "--- EJ17: Imprimir en orden inverso de campos ---"
awk '{ for(i=NF;i>=1;i--) printf "%s%s",$i,(i>1?" ":"\n") }' /tmp/datos.dat

echo ""
echo "--- EJ18: Numerar las líneas ---"
awk '{ print NR". "$0 }' /tmp/datos.dat

echo ""
echo "--- EJ19: Eliminar duplicados (si los hubiera) ---"
awk '!visto[$0]++' /tmp/datos.dat

echo ""
echo "--- EJ20: Pasar variable de shell a awk ---"
umbral=10
awk -v u="$umbral" '$2 > u { print $1, "supera el umbral de", u }' /tmp/datos.dat

echo ""
echo "=== Fin de los ejercicios ==="
