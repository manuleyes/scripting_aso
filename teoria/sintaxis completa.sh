#!/usr/bin/env bash
# =============================================================================
#              GUIA COMPLETA DE SCRIPTING EN BASH
#              Desde cero: sintaxis, estructuras y ejercicios
# =============================================================================

# Para ejecutar una sección, cópiala en la terminal o ejecuta el script con:
#   bash "sintaxis completa.sh"
# Para ejecutar solo una función:
#   source "sintaxis completa.sh" && nombre_funcion


# =============================================================================
# 1. COMENTARIOS
# =============================================================================

# Comentario de una sola línea (con #)

# Bash NO tiene comentarios de bloque nativos.
# Se puede simular con un heredoc que no se usa:
: '
   Comentario
   de múltiples
   líneas (truco con : y comillas simples)
'


# =============================================================================
# 2. VARIABLES
# =============================================================================
# Las variables NO llevan $ al asignar, pero sí al leer
# NO se ponen espacios alrededor del =
# Todo es texto por defecto (tipado dinámico)

nombre="Ana"                # String
edad=25                     # Número (sigue siendo texto internamente)
precio=9.99                 # Decimal (solo con bc o awk para operar)
activo=true                 # No existe booleano real; se usa true/false como string

# Leer una variable: $variable  o  ${variable}
echo "Nombre: $nombre"
echo "Edad: ${edad}"        # Las llaves son opcionales pero ayudan a delimitar

# Variables de solo lectura (equivalente a constante)
readonly PI=3.14159
# PI=3   → Error: PI is read only

# Variable no definida → cadena vacía por defecto
echo "Vacio: $noDefinida"   # Imprime "Vacio: "

# Comprobar si una variable está definida
if [ -z "$noDefinida" ]; then
    echo "noDefinida está vacía o no existe"
fi

# Variables especiales del sistema
echo "Nombre del script  : $0"
echo "Primer argumento   : $1"
echo "Todos los argumentos: $@"
echo "Número de argumentos: $#"
echo "PID del script     : $$"
echo "Código salida último comando: $?"

# Exportar variables al entorno hijo
export MI_VAR="valor exportado"

# Sustitución de comandos: guardar la salida de un comando en una variable
fecha=$(date +"%Y-%m-%d")
usuario_actual=$(whoami)
echo "Hoy es $fecha, ejecutado por $usuario_actual"

# Aritmética entera con $(( ))
resultado=$((5 + 3))
echo "5 + 3 = $resultado"


# =============================================================================
# 3. OPERADORES
# =============================================================================

a=10
b=3

# --- Aritméticos con $(( )) ---
echo $((a + b))     # 13  Suma
echo $((a - b))     # 7   Resta
echo $((a * b))     # 30  Multiplicación
echo $((a / b))     # 3   División entera (bash solo opera con enteros)
echo $((a % b))     # 1   Módulo (resto)
echo $((a ** b))    # 1000 Potencia (bash 4+)

# Para decimales usar bc
echo "scale=2; $a / $b" | bc   # 3.33

# --- Comparación NUMÉRICA (dentro de [ ] o [[ ]]) ---
# Con [ ] o test:
[ $a -eq $b ]   # Equal            (igual)
[ $a -ne $b ]   # Not Equal        (distinto)
[ $a -gt $b ]   # Greater Than     (mayor)
[ $a -ge $b ]   # Greater or Equal (mayor o igual)
[ $a -lt $b ]   # Less Than        (menor)
[ $a -le $b ]   # Less or Equal    (menor o igual)

# Con (( )) (más intuitivo para números):
(( a == b ))
(( a != b ))
(( a >  b ))
(( a >= b ))
(( a <  b ))
(( a <= b ))

# --- Comparación de CADENAS (con [ ] o [[ ]]) ---
s1="hola"
s2="HOLA"
[ "$s1" = "$s2"  ]   # Igual       (case-sensitive)
[ "$s1" != "$s2" ]   # Distinto
[ -z "$s1" ]         # True si la cadena está VACÍA
[ -n "$s1" ]         # True si la cadena NO está vacía

# [[ ]] permite patrones glob y regex
[[ "$s1" == h*  ]]   # True: empieza por h
[[ "$s1" =~ ^ho ]]   # True: regex (bash 3.2+)

# --- Lógicos ---
[ $a -gt 0 ] && [ $b -gt 0 ]   # AND  (ambas condiciones)
[ $a -gt 0 ] || [ $b -gt 20 ]  # OR   (al menos una)
! [ $a -eq 0 ]                  # NOT

# Dentro de [[ ]]:
[[ $a -gt 0 && $b -gt 0 ]]
[[ $a -gt 0 || $b -gt 20 ]]

# --- Operadores de archivos ---
[ -f "archivo.txt" ]   # True si existe y es fichero regular
[ -d "carpeta" ]       # True si existe y es directorio
[ -e "ruta" ]          # True si existe (fichero o directorio)
[ -r "archivo.txt" ]   # True si tiene permiso de lectura
[ -w "archivo.txt" ]   # True si tiene permiso de escritura
[ -x "script.sh" ]     # True si tiene permiso de ejecución
[ -s "archivo.txt" ]   # True si el archivo existe y NO está vacío

# --- Asignación compuesta ---
x=10
(( x += 5 ))    # x = 15
(( x -= 3 ))    # x = 12
(( x *= 2 ))    # x = 24
(( x /= 4 ))    # x = 6
(( x++ ))       # x = 7
(( x-- ))       # x = 6


# =============================================================================
# 4. STRINGS - OPERACIONES ÚTILES
# =============================================================================

s="  Hola, Bash!  "

# Longitud
echo ${#s}                          # Longitud total (con espacios)

# Subcadena: ${variable:inicio:longitud}
echo ${s:2:4}                       # "Hola"

# Reemplazar primera ocurrencia: ${variable/buscar/reemplazo}
echo ${s/Bash/Shell}                # "  Hola, Shell!  "

# Reemplazar todas las ocurrencias: ${variable//buscar/reemplazo}
echo ${s//l/L}                      # "  HoLa, Bash!  "

# Quitar prefijo (más corto): ${variable#patron}
ruta="/home/usuario/archivo.txt"
echo ${ruta#*/}                     # "home/usuario/archivo.txt"

# Quitar prefijo (más largo): ${variable##patron}
echo ${ruta##*/}                    # "archivo.txt"   (nombre del fichero)

# Quitar sufijo (más corto): ${variable%patron}
echo ${ruta%.*}                     # "/home/usuario/archivo"  (sin extensión)

# Quitar sufijo (más largo): ${variable%%patron}
echo ${ruta%%/*}                    # ""  (quita todo desde la primera /)

# Mayúsculas / minúsculas (bash 4+)
cadena="Hola Mundo"
echo ${cadena^^}    # "HOLA MUNDO"  (todo mayúsculas)
echo ${cadena,,}    # "hola mundo"  (todo minúsculas)
echo ${cadena^}     # "Hola Mundo"  (primera letra mayúscula)
echo ${cadena,}     # "hola Mundo"  (primera letra minúscula)

# Trim (quitar espacios): no hay operador nativo, se usa xargs o sed
echo "  hola  " | xargs            # "hola"
echo "  hola  " | sed 's/^ *//;s/ *$//'  # "hola"

# Dividir por delimitador (IFS)
cadena2="a,b,c"
IFS=',' read -ra partes <<< "$cadena2"
for p in "${partes[@]}"; do echo "Parte: $p"; done

# Unir array con delimitador
arr=("a" "b" "c")
echo "${arr[*]}"            # "a b c"  (con IFS como separador)
IFS='-'; echo "${arr[*]}"   # "a-b-c"
IFS=' '                     # Restaurar IFS

# Cadenas multilínea (heredoc)
multilinea=$(cat <<'EOF'
Línea 1
Línea 2
Línea 3
EOF
)
echo "$multilinea"

# Formato de salida con printf (equivalente a -f en PowerShell)
printf "%-10s %5d\n" "Ana" 25      # "Ana           25"
printf "%.2f\n" 3.14159            # "3.14"

# Valor por defecto si la variable está vacía: ${variable:-defecto}
vacio=""
echo "${vacio:-valor por defecto}"  # "valor por defecto"

# Asignar valor por defecto y guardar si está vacía: ${variable:=defecto}
echo "${vacio:=nuevo valor}"        # Asigna y muestra "nuevo valor"


# =============================================================================
# 5. ENTRADA DEL USUARIO
# =============================================================================

# read lee una línea del usuario
read -p "Escribe tu nombre: " inputNombre
echo "Hola, $inputNombre!"

# Leer con prompt y convertir (en bash todo es string, se opera con (( )))
read -p "Escribe tu edad: " inputEdad
echo "El año que viene tendrás $((inputEdad + 1)) años"

# Leer contraseña sin eco
# read -s -p "Contraseña: " pass

# Leer con tiempo límite (timeout en segundos)
# read -t 5 -p "Tienes 5 segundos: " respuesta

# Leer solo N caracteres
# read -n 1 -p "Pulsa una tecla: " tecla


# =============================================================================
# 6. IF / ELIF / ELSE
# =============================================================================

nota=72

if [ $nota -ge 90 ]; then
    echo "Sobresaliente"
elif [ $nota -ge 70 ]; then
    echo "Notable"
elif [ $nota -ge 50 ]; then
    echo "Aprobado"
else
    echo "Suspenso"
fi

# Forma compacta en una línea
[ $nota -ge 50 ] && echo "Aprobado" || echo "Suspenso"

# Operador ternario con $(( )) (solo números)
aprobado=$(( nota >= 50 ? 1 : 0 ))
echo "¿Aprobado? $aprobado"

# Valor por defecto (fusión nula): ${variable:-defecto}
valor=""
definitivo="${valor:-Valor por defecto}"
echo "$definitivo"

# if con sustitución de comando
if grep -q "root" /etc/passwd 2>/dev/null; then
    echo "El usuario root existe en el sistema"
fi

# if con aritmética
if (( nota > 50 )); then
    echo "Más de 50"
fi


# =============================================================================
# 7. CASE (SWITCH)
# =============================================================================
# case evalúa una variable contra patrones (glob, no regex)
# Distingue mayúsculas/minúsculas por defecto

dia="lunes"

case "$dia" in
    "lunes")     echo "Inicio de semana" ;;
    "martes")    echo "Segundo día" ;;
    "miércoles") echo "Mitad de semana" ;;
    "jueves")    echo "Casi viernes" ;;
    "viernes")   echo "¡Por fin viernes!" ;;
    "sábado")    echo "Fin de semana" ;;
    "domingo")   echo "Último día" ;;
    *)           echo "Día no reconocido" ;;   # default
esac

# Case con números
opcion=2
case $opcion in
    1) echo "Opción 1 seleccionada" ;;
    2) echo "Opción 2 seleccionada" ;;
    3) echo "Opción 3 seleccionada" ;;
    *) echo "Opción inválida" ;;
esac

# Case con patrones glob (comodines)
case "PowerShell" in
    Power*)  echo "Empieza por Power" ;;
    *Shell)  echo "Termina en Shell" ;;   # Solo coincide si el anterior no matcheó
esac

# Múltiples patrones en una rama (con |)
case "$dia" in
    "sábado" | "domingo") echo "Es fin de semana" ;;
    *)                    echo "Es día laborable" ;;
esac

# Case con rangos usando condición extra (bash 4.0+ con ;&  y ;;&)
numero=42
case $numero in
    [0-9])    echo "Un dígito" ;;
    [0-9][0-9]) echo "Dos dígitos" ;;        # Coincide
    *)        echo "Tres o más dígitos" ;;
esac


# =============================================================================
# 8. BUCLE WHILE
# =============================================================================
# Se ejecuta MIENTRAS la condición sea verdadera

contador=1
while [ $contador -le 5 ]; do
    echo "While - iteración: $contador"
    (( contador++ ))
done

# While leyendo líneas de un archivo
# while IFS= read -r linea; do
#     echo "Línea: $linea"
# done < "archivo.txt"

# While con pipeline
# echo -e "uno\ndos\ntres" | while read -r linea; do
#     echo "Item: $linea"
# done

# Bucle infinito con break
i=0
while true; do
    (( i++ ))
    if (( i >= 5 )); then
        break
    fi
done
echo "Salimos del bucle infinito en i=$i"


# =============================================================================
# 9. BUCLE UNTIL  (equivalente a DO-WHILE/DO-UNTIL de PowerShell)
# =============================================================================
# until: se ejecuta HASTA que la condición sea verdadera (opuesto a while)

j=1
until [ $j -gt 5 ]; do
    echo "Until - iteración: $j"
    (( j++ ))
done

# Simular DO-WHILE (ejecutar al menos una vez) con while:
k=1
while true; do
    echo "Do-While simulado - iteración: $k"
    (( k++ ))
    [ $k -le 5 ] || break    # Condición al final
done


# =============================================================================
# 10. BUCLE FOR
# =============================================================================

# For estilo C
for (( m=0; m<5; m++ )); do
    echo "For - índice: $m"
done

# Recorrer al revés
for (( m=5; m>=1; m-- )); do
    echo "Contando atrás: $m"
done

# For con rango de números (seq o {inicio..fin})
for n in {1..10}; do
    echo "Número: $n"
done

# Con paso: {inicio..fin..paso}
for n in {0..20..2}; do
    echo "Par: $n"
done

# Con seq (más flexible)
for n in $(seq 1 2 10); do    # De 1 a 10 de 2 en 2
    echo "seq: $n"
done


# =============================================================================
# 11. BUCLE FOREACH (FOR sobre listas/arrays)
# =============================================================================
# En Bash el bucle for sirve también para iterar colecciones

frutas=("manzana" "pera" "naranja" "uva")

for fruta in "${frutas[@]}"; do
    echo "Fruta: $fruta"
done

# Iterar con índice
for i in "${!frutas[@]}"; do
    echo "[$i] ${frutas[$i]}"
done

# Iterar palabras de una cadena
for palabra in uno dos tres cuatro; do
    echo "Palabra: $palabra"
done

# Iterar archivos (glob)
# for archivo in *.txt; do
#     echo "Archivo: $archivo"
# done

# Filtrar con condicional dentro del for
numeros=(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20)
pares=()
for n in "${numeros[@]}"; do
    if (( n % 2 == 0 )); then
        pares+=($n)
    fi
done
echo "Pares: ${pares[*]}"


# =============================================================================
# 12. BREAK, CONTINUE Y RETURN EN BUCLES
# =============================================================================

# break → sale del bucle inmediatamente
for (( m=0; m<10; m++ )); do
    if (( m == 5 )); then break; fi
    echo "Break demo: $m"
done

# continue → salta a la siguiente iteración
for (( m=0; m<10; m++ )); do
    if (( m % 2 == 0 )); then continue; fi   # salta los pares
    echo "Continue demo (impares): $m"
done

# break N → sale de N niveles de bucle anidado
for i in 1 2 3; do
    for j in 1 2 3; do
        if (( i == 2 && j == 2 )); then
            break 2    # Sale de ambos bucles
        fi
        echo "i=$i j=$j"
    done
done


# =============================================================================
# 13. ARRAYS (LISTAS INDEXADAS)
# =============================================================================

# Crear arrays
vacio2=()                                   # Array vacío
colores=("rojo" "verde" "azul")             # Array de strings
mixto=(1 "dos" true 3.14)                   # Array mixto (todo como strings)
rango=({1..10})                             # Array del 1 al 10

# Acceso por índice (base 0)
echo "${colores[0]}"        # "rojo"
echo "${colores[-1]}"       # "azul" (último, bash 4.3+)
echo "${colores[@]:0:2}"    # "rojo verde" (slice: desde 0, 2 elementos)

# Propiedades
echo "${#colores[@]}"       # 3  (número de elementos)
echo "${#colores[0]}"       # 4  (longitud del primer elemento)

# Todos los elementos
echo "${colores[@]}"        # "rojo verde azul"
echo "${!colores[@]}"       # "0 1 2"  (índices)

# Agregar elementos
colores+=("amarillo")
colores[4]="morado"

# Eliminar un elemento (deja hueco en el índice)
unset colores[1]            # Elimina "verde"
# Para reindexar: colores=("${colores[@]}")

# Comprobar si un valor existe
for c in "${colores[@]}"; do
    [ "$c" = "rojo" ] && echo "rojo encontrado"
done

# Ordenar (no nativo, se usa sort)
ordenados=($(echo "${colores[@]}" | tr ' ' '\n' | sort))

# Iterar
for c in "${colores[@]}"; do echo "$c"; done

# Subarray (slice)
echo "${colores[@]:1:2}"    # 2 elementos desde el índice 1


# =============================================================================
# 14. ARRAYS ASOCIATIVOS (DICCIONARIOS) — bash 4+
# =============================================================================
# Requieren declaración explícita con declare -A

declare -A persona
persona["Nombre"]="Carlos"
persona["Edad"]=30
persona["Ciudad"]="Madrid"

# Forma alternativa de inicialización
declare -A config=( [host]="localhost" [puerto]="8080" [modo]="debug" )

# Acceso
echo "${persona[Nombre]}"       # "Carlos"
echo "${persona["Edad"]}"       # 30

# Añadir / modificar
persona["Profesion"]="Ingeniero"
persona["Edad"]=31

# Eliminar
unset persona["Ciudad"]

# Recorrer claves
for clave in "${!persona[@]}"; do
    echo "$clave : ${persona[$clave]}"
done

# Recorrer solo valores
for valor in "${persona[@]}"; do
    echo "Valor: $valor"
done

# Comprobar si una clave existe
if [[ -v persona["Nombre"] ]]; then
    echo "Clave 'Nombre' existe"
fi

# Número de entradas
echo "${#persona[@]}"


# =============================================================================
# 15. FUNCIONES
# =============================================================================

# Sintaxis básica (dos formas equivalentes)
saludar() {
    echo "¡Hola desde una función!"
}
function saludar2 {
    echo "¡Hola también desde una función!"
}
saludar
saludar2

# Función con parámetros posicionales ($1, $2, ...)
sumar() {
    local a=$1
    local b=$2
    echo $(( a + b ))        # "return" en bash solo devuelve código de salida (0-255)
}
resultado2=$(sumar 5 3)      # Capturar la salida con $(...)
echo "5 + 3 = $resultado2"

# Variables locales: usar 'local' para evitar contaminar el scope global
# Sin 'local', la variable sería global

# Función con valor por defecto en parámetro
potencia() {
    local base=$1
    local exponente=${2:-2}     # Si no se pasa $2, usa 2
    echo $(echo "$base ^ $exponente" | bc)
}
potencia 4        # 16  (exponente = 2 por defecto)
potencia 2 8      # 256

# Función que "devuelve" un valor (mediante variable global o echo)
dividir() {
    local dividendo=$1
    local divisor=$2
    if (( divisor == 0 )); then
        echo "Error: division por cero" >&2
        return 1               # Código de error (distinto de 0 = fallo)
    fi
    echo "scale=4; $dividendo / $divisor" | bc
}
resultado_div=$(dividir 10 3)
echo "10 / 3 = $resultado_div"

# Función que devuelve múltiples valores (por echo o por variables globales)
min_max() {
    local -a nums=("$@")
    local min=${nums[0]}
    local max=${nums[0]}
    for n in "${nums[@]}"; do
        (( n < min )) && min=$n
        (( n > max )) && max=$n
    done
    echo "$min $max"    # Se parsea en el llamador
}
read -r minVal maxVal <<< "$(min_max 3 1 7 2 9 4)"
echo "Min: $minVal  Max: $maxVal"

# Función recursiva
factorial() {
    local n=$1
    if (( n <= 1 )); then
        echo 1
    else
        echo $(( n * $(factorial $((n - 1))) ))
    fi
}

# Alcance de variables
contador_global=0
incrementar() {
    (( contador_global++ ))   # Modifica la variable global directamente
}
incrementar; incrementar
echo "Contador global: $contador_global"   # 2

# Subshell: las variables en ( ) no afectan al padre
(
    contador_global=999
    echo "Dentro de subshell: $contador_global"
)
echo "Fuera del subshell: $contador_global"   # Sigue siendo 2


# =============================================================================
# 16. MANEJO DE ERRORES (TRAP / EXIT CODES)
# =============================================================================

# Cada comando devuelve un código de salida: 0 = éxito, distinto de 0 = error
ls /tmp > /dev/null 2>&1
echo "Código de salida de ls: $?"

# Comprobar errores inline
if ! comando_que_puede_fallar 2>/dev/null; then
    echo "El comando falló"
fi

# set -e → el script termina si cualquier comando falla
# set -u → error si se usa variable no definida
# set -o pipefail → un pipe falla si cualquier parte falla
# set -euo pipefail  (combinación recomendada para scripts robustos)

# trap: ejecutar código cuando ocurre una señal o evento
trap 'echo "Script interrumpido (CTRL+C)"; exit 1' INT
trap 'echo "Script terminado (SIGTERM)"; exit 1'   TERM
trap 'echo "Limpieza al salir"'                     EXIT

# Limpiar trampa
# trap - EXIT

# try/catch simulado con || y &&
{
    resultado3=$(echo "no_es_numero" | awk '{ print $1 + 0 }')  # No falla, devuelve 0
    echo "Resultado: $resultado3"
} || {
    echo "Hubo un error en el bloque"
}

# Función con manejo de errores
operacion_segura() {
    local archivo="$1"
    if [ ! -f "$archivo" ]; then
        echo "Error: '$archivo' no existe" >&2
        return 1
    fi
    cat "$archivo"
}


# =============================================================================
# 17. PARÁMETROS DE SCRIPT
# =============================================================================

# Los argumentos del script se reciben como $1, $2, ..., $@, $*
# $0 = nombre del script
# $# = número de argumentos
# $@ = todos los argumentos como array
# $* = todos los argumentos como cadena

# Parseo básico de argumentos
parsear_argumentos() {
    local nombre=""
    local edad=18
    local verbose=false

    while [ $# -gt 0 ]; do
        case "$1" in
            -nombre)   shift; nombre="$1" ;;
            -edad)     shift; edad="$1" ;;
            -verbose)  verbose=true ;;
            -help | --help)
                echo "Uso: script.sh -nombre <nombre> [-edad <edad>] [-verbose]"
                return 0
                ;;
            *) echo "Opción desconocida: $1" >&2; return 1 ;;
        esac
        shift
    done

    echo "Nombre: $nombre, Edad: $edad, Verbose: $verbose"
}

# Parseo con getopts (solo opciones cortas: -n -e -v)
parsear_getopts() {
    local nombre="" edad=18 verbose=false
    while getopts "n:e:v" opt; do
        case "$opt" in
            n) nombre="$OPTARG" ;;
            e) edad="$OPTARG"   ;;
            v) verbose=true     ;;
            *) echo "Uso: script.sh -n nombre [-e edad] [-v]"; return 1 ;;
        esac
    done
    echo "Nombre: $nombre, Edad: $edad, Verbose: $verbose"
}


# =============================================================================
# 18. TRABAJO CON ARCHIVOS Y RUTAS
# =============================================================================

# Rutas
ruta2="/home/usuario/documentos/archivo.txt"
echo "${ruta2##*/}"                 # "archivo.txt"          (basename)
echo "${ruta2%/*}"                  # "/home/usuario/documentos" (dirname)
echo "${ruta2##*.}"                 # "txt"                  (extensión)
basename "$ruta2"                   # "archivo.txt"
dirname  "$ruta2"                   # "/home/usuario/documentos"

# Leer y escribir archivos
echo  "Línea 1"    >  prueba.txt    # Sobrescribe (equivale a Set-Content)
echo  "Línea 2"    >> prueba.txt    # Agrega      (equivale a Add-Content)
echo  "Línea 3"    >> prueba.txt

# Leer línea a línea
while IFS= read -r linea; do
    echo "$linea"
done < prueba.txt

# Leer todo el contenido en una variable
contenido=$(cat prueba.txt)
echo "$contenido"

# Leer en un array (una línea por elemento)
mapfile -t lineas < prueba.txt     # bash 4+  (equivale a Get-Content)
echo "Total líneas: ${#lineas[@]}"
echo "Primera línea: ${lineas[0]}"

# Últimas N líneas
tail -n 5 prueba.txt

# Primeras N líneas
head -n 5 prueba.txt

# Comprobar existencia
[ -f prueba.txt ] && echo "El archivo existe"
[ -d /tmp ]       && echo "El directorio existe"

# Eliminar
rm -f prueba.txt

# Crear directorio (con padres si no existen)
mkdir -p /tmp/demo/sub

# Copiar y mover
cp origen.txt destino.txt
mv origen.txt nuevo_nombre.txt

# Permisos
chmod +x script.sh        # Dar permiso de ejecución
chmod 644 archivo.txt     # rw-r--r--
chown usuario archivo.txt # Cambiar propietario (requiere permisos)

# Encontrar archivos
# find . -name "*.txt" -type f        # Archivos .txt
# find . -mtime -1                    # Modificados en las últimas 24h
# find . -size +1M                    # Mayores de 1 MB

# Redirecciones avanzadas
# comando > salida.txt        # stdout a archivo
# comando 2> errores.txt      # stderr a archivo
# comando &> todo.txt         # stdout y stderr a archivo
# comando > /dev/null 2>&1    # Descartar toda la salida
# comando < entrada.txt       # Leer stdin desde archivo


# =============================================================================
# 19. PROCESOS Y SUBSHELLS
# =============================================================================
# Bash no tiene clases; el equivalente más cercano son los subprocesos/subshells

# Subshell: ejecutar en un entorno aislado
(
    cd /tmp
    pwd     # /tmp
)
pwd         # Sigue en el directorio original

# Sustitución de proceso: tratar la salida de un comando como archivo
# diff <(ls /tmp) <(ls /var)

# Ejecutar en segundo plano
# comando_largo &
# PID=$!         # PID del proceso en segundo plano
# wait $PID      # Esperar a que termine

# Pipes: encadenar comandos
ls -la | grep ".txt" | sort | head -5

# xargs: pasar argumentos desde stdin
# find . -name "*.log" | xargs rm -f

# Grupos de comandos (sin subshell)
{ echo "Primero"; echo "Segundo"; } > resultado.txt

# here-string: pasar string como stdin
grep "root" <<< "root:x:0:0:root:/root:/bin/bash"


# =============================================================================
# 20. EXPRESIONES REGULARES
# =============================================================================

texto2="Mi teléfono es 612-345-678 y el fijo 91 234 56 78"

# Comprobar coincidencia con =~ (dentro de [[ ]])
if [[ "$texto2" =~ [0-9]{3}-[0-9]{3}-[0-9]{3} ]]; then
    echo "Coincide con patrón de móvil"
fi

# Capturar grupos con =~ → ${BASH_REMATCH[]}
if [[ "$texto2" =~ ([0-9]{3})-([0-9]{3})-([0-9]{3}) ]]; then
    echo "Móvil completo : ${BASH_REMATCH[0]}"
    echo "Prefijo        : ${BASH_REMATCH[1]}"
    echo "Parte media    : ${BASH_REMATCH[2]}"
fi

# grep: buscar patrón en texto
echo "$texto2" | grep -o '[0-9]\+'   # Todos los números (uno por línea)

# grep -E (ERE) para regex extendidas
echo "$texto2" | grep -oE '[0-9]{3}[-][0-9]{3}[-][0-9]{3}'

# sed: sustituir con regex
echo "hola mundo" | sed 's/mundo/bash/'            # "hola bash"
echo "aababc" | sed 's/a/X/g'                      # Reemplazar todas las 'a'
echo "$texto2" | sed 's/[0-9]\+/NUM/g'             # Sustituye números por NUM

# awk: procesado de campos
echo "Ana,25,Madrid" | awk -F',' '{ print $1 " tiene " $2 " años" }'

# Validar formato con regex
validar_email() {
    local email="$1"
    if [[ "$email" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
        echo "'$email' es un email válido"
    else
        echo "'$email' NO es un email válido"
    fi
}
validar_email "usuario@ejemplo.com"
validar_email "esto-no-es-email"


# =============================================================================
#                        ===  EJERCICIOS  ===
# =============================================================================


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 1 — Variables y operadores
# Enunciado: Pide al usuario su nombre y año de nacimiento.
#            Calcula su edad actual (año 2026) y muestra un saludo
#            indicando si es mayor o menor de edad.
# ─────────────────────────────────────────────────────────────────────────────

ejercicio1() {
    read -p "¿Cómo te llamas? " nombre
    read -p "¿En qué año naciste? " anio
    local edad=$(( 2026 - anio ))

    echo ""
    echo "Hola, $nombre. Tienes $edad años."

    if (( edad >= 18 )); then
        echo "Eres MAYOR de edad."
    else
        echo "Eres MENOR de edad. Te faltan $((18 - edad)) años."
    fi
}
# ejercicio1   # Descomenta para ejecutar


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 2 — Bucle FOR: tabla de multiplicar
# Enunciado: Pide un número al usuario y muestra su tabla de multiplicar
#            del 1 al 10 con formato alineado.
# ─────────────────────────────────────────────────────────────────────────────

ejercicio2() {
    read -p "Introduce un número: " n
    echo ""
    echo "--- Tabla del $n ---"
    for (( i=1; i<=10; i++ )); do
        printf "%d x %2d = %3d\n" "$n" "$i" $(( n * i ))
    done
}
# ejercicio2


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 3 — WHILE: adivinar número
# Enunciado: El script genera un número aleatorio entre 1 y 100.
#            El usuario intenta adivinarlo. Tras cada intento se indica
#            si el número buscado es mayor o menor. Al acertar, muestra
#            cuántos intentos necesitó.
# ─────────────────────────────────────────────────────────────────────────────

ejercicio3() {
    local secreto=$(( (RANDOM % 100) + 1 ))
    local intentos=0
    local adivinado=false

    echo ""
    echo "He pensado un número entre 1 y 100. ¡Adivínalo!"

    while ! $adivinado; do
        read -p "Tu intento: " intento
        (( intentos++ ))

        if (( intento < secreto )); then
            echo "El número es MAYOR."
        elif (( intento > secreto )); then
            echo "El número es MENOR."
        else
            adivinado=true
            echo "¡Correcto! Era $secreto. Lo adivinaste en $intentos intento(s)."
        fi
    done
}
# ejercicio3


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 4 — FOR + ARRAY: estadísticas
# Enunciado: Dado el array de notas, calcula y muestra:
#            media, nota máxima, nota mínima y cuántos aprobaron (>= 50).
# ─────────────────────────────────────────────────────────────────────────────

ejercicio4() {
    local notas=(45 78 92 33 65 88 51 20 73 60)
    local suma=0
    local max=${notas[0]}
    local min=${notas[0]}
    local aprobados=0

    for nota2 in "${notas[@]}"; do
        (( suma      += nota2 ))
        (( nota2 > max )) && max=$nota2
        (( nota2 < min )) && min=$nota2
        (( nota2 >= 50 )) && (( aprobados++ ))
    done

    local media
    media=$(echo "scale=2; $suma / ${#notas[@]}" | bc)

    echo ""
    echo "--- Estadísticas de notas ---"
    echo "Notas     : ${notas[*]}"
    printf "Media     : %s\n" "$media"
    echo "Máxima    : $max"
    echo "Mínima    : $min"
    echo "Aprobados : $aprobados de ${#notas[@]}"
}
# ejercicio4


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 5 — CASE: calculadora
# Enunciado: Crea una calculadora simple. Pide dos números y la operación
#            (+, -, *, /) y muestra el resultado usando case.
# ─────────────────────────────────────────────────────────────────────────────

ejercicio5() {
    read -p "Primer número: "  n1
    read -p "Segundo número: " n2
    read -p "Operación (+, -, *, /): " op

    local res
    case "$op" in
        "+") res=$(echo "scale=4; $n1 + $n2" | bc) ;;
        "-") res=$(echo "scale=4; $n1 - $n2" | bc) ;;
        "*") res=$(echo "scale=4; $n1 * $n2" | bc) ;;
        "/")
            if [ "$n2" = "0" ]; then
                res="Error: division por cero"
            else
                res=$(echo "scale=4; $n1 / $n2" | bc)
            fi
            ;;
        *) res="Operación no reconocida" ;;
    esac

    echo ""
    echo "Resultado: $n1 $op $n2 = $res"
}
# ejercicio5


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 6 — FUNCIONES RECURSIVAS: factorial y Fibonacci
# Enunciado: Implementa una función recursiva para calcular el factorial
#            de n y otra para el n-ésimo número de Fibonacci.
# ─────────────────────────────────────────────────────────────────────────────

fact() {
    local n=$1
    if (( n <= 1 )); then
        echo 1
    else
        echo $(( n * $(fact $((n - 1))) ))
    fi
}

fib() {
    local n=$1
    if (( n <= 0 )); then echo 0
    elif (( n == 1 )); then echo 1
    else echo $(( $(fib $((n-1))) + $(fib $((n-2))) ))
    fi
}

ejercicio6() {
    read -p "Introduce un número: " num
    echo "Factorial($num) = $(fact $num)"
    echo "Fibonacci($num) = $(fib $num)"

    echo ""
    echo "Secuencia Fibonacci hasta posición $num :"
    for (( i=0; i<=num; i++ )); do
        echo "F($i) = $(fib $i)"
    done
}
# ejercicio6


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 7 — ARRAY ASOCIATIVO: agenda de contactos
# Enunciado: Implementa un menú con opciones para:
#            1) Añadir contacto  2) Buscar contacto
#            3) Eliminar contacto  4) Listar todos  5) Salir
# ─────────────────────────────────────────────────────────────────────────────

ejercicio7() {
    declare -A agenda
    local opcion2

    while true; do
        echo ""
        echo "=== AGENDA ==="
        echo "1. Añadir contacto"
        echo "2. Buscar contacto"
        echo "3. Eliminar contacto"
        echo "4. Listar todos"
        echo "5. Salir"
        read -p "Elige una opción: " opcion2

        case "$opcion2" in
            1)
                read -p "Nombre: "    clave
                read -p "Teléfono: "  tlf
                agenda["$clave"]="$tlf"
                echo "Contacto '$clave' añadido."
                ;;
            2)
                read -p "Nombre a buscar: " buscar
                if [[ -v agenda["$buscar"] ]]; then
                    echo "$buscar → ${agenda[$buscar]}"
                else
                    echo "Contacto no encontrado."
                fi
                ;;
            3)
                read -p "Nombre a eliminar: " borrar
                if [[ -v agenda["$borrar"] ]]; then
                    unset agenda["$borrar"]
                    echo "Contacto '$borrar' eliminado."
                else
                    echo "No existe ese contacto."
                fi
                ;;
            4)
                if [ ${#agenda[@]} -eq 0 ]; then
                    echo "La agenda está vacía."
                else
                    echo ""
                    echo "--- Contactos ---"
                    for c in $(echo "${!agenda[@]}" | tr ' ' '\n' | sort); do
                        echo "$c : ${agenda[$c]}"
                    done
                fi
                ;;
            5)
                echo "¡Hasta luego!"
                break
                ;;
            *)
                echo "Opción inválida."
                ;;
        esac
    done
}
# ejercicio7


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 8 — FUNCIONES COMO "CLASE": cuenta bancaria
# Enunciado: Simula una cuenta bancaria con funciones que comparten
#            estado a través de variables con prefijo.
#            Operaciones: crear cuenta, depositar, retirar, mostrar saldo.
# ─────────────────────────────────────────────────────────────────────────────

# En Bash no hay clases. Se simula con funciones + variables prefijadas.

cuenta_crear() {
    local id="$1" titular="$2" saldo_ini="$3"
    eval "cuenta_${id}_titular='$titular'"
    eval "cuenta_${id}_saldo='$saldo_ini'"
}

cuenta_depositar() {
    local id="$1" cantidad="$2"
    local saldo_actual
    eval "saldo_actual=\$cuenta_${id}_saldo"
    if (( cantidad <= 0 )); then
        echo "Advertencia: la cantidad debe ser positiva." >&2; return 1
    fi
    local nuevo=$(echo "$saldo_actual + $cantidad" | bc)
    eval "cuenta_${id}_saldo='$nuevo'"
    echo "Depósito de ${cantidad}€. Nuevo saldo: ${nuevo}€"
}

cuenta_retirar() {
    local id="$1" cantidad="$2"
    local saldo_actual
    eval "saldo_actual=\$cuenta_${id}_saldo"
    if (( cantidad <= 0 )); then
        echo "Advertencia: la cantidad debe ser positiva." >&2; return 1
    fi
    if (( $(echo "$cantidad > $saldo_actual" | bc) )); then
        echo "Advertencia: saldo insuficiente." >&2; return 1
    fi
    local nuevo=$(echo "$saldo_actual - $cantidad" | bc)
    eval "cuenta_${id}_saldo='$nuevo'"
    echo "Retirada de ${cantidad}€. Nuevo saldo: ${nuevo}€"
}

cuenta_mostrar_saldo() {
    local id="$1"
    local titular saldo
    eval "titular=\$cuenta_${id}_titular"
    eval "saldo=\$cuenta_${id}_saldo"
    echo "[$titular] Saldo: ${saldo}€"
}

ejercicio8() {
    cuenta_crear "c1" "Ana López"   1000
    cuenta_crear "c2" "Carlos Ruiz"  500

    cuenta_depositar "c1" 250
    cuenta_retirar   "c1" 100
    cuenta_retirar   "c1" 2000    # Saldo insuficiente

    cuenta_depositar "c2" 300
    cuenta_retirar   "c2" 200

    echo ""
    cuenta_mostrar_saldo "c1"
    cuenta_mostrar_saldo "c2"
}
# ejercicio8


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 9 — ARCHIVOS: registro de log
# Enunciado: Escribe una función que añada entradas con fecha/hora a un
#            archivo de log, luego lee y muestra las últimas 5 entradas.
# ─────────────────────────────────────────────────────────────────────────────

registrar() {
    local mensaje="$1"
    local archivo="${2:-./registro.log}"
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    local linea="[$timestamp] $mensaje"
    echo "$linea" >> "$archivo"
    echo "LOG: $linea"
}

ejercicio9() {
    local logFile="./registro.log"
    [ -f "$logFile" ] && rm -f "$logFile"

    registrar "Script iniciado"               "$logFile"
    registrar "Conectando a la base de datos" "$logFile"
    registrar "Consulta ejecutada OK"         "$logFile"
    registrar "Procesando 100 registros"      "$logFile"
    registrar "Script finalizado"             "$logFile"

    echo ""
    echo "--- Últimas entradas del log ---"
    tail -n 5 "$logFile"

    # Limpiar
    rm -f "$logFile"
}
# ejercicio9


# ─────────────────────────────────────────────────────────────────────────────
# EJERCICIO 10 — REGEX y PROCESAMIENTO: datos mixtos
# Enunciado: Dado un array con valores mixtos (números y texto), filtra
#            solo los que sean numéricos, eleva al cuadrado cada uno
#            y muestra los resultados con estado OK o Error.
# ─────────────────────────────────────────────────────────────────────────────

ejercicio10() {
    local datos=("4" "error" "7" "abc" "3" "x" "10" "5")
    local validos=0

    echo ""
    echo "--- Procesamiento de datos ---"
    printf "%-10s %-10s %-20s\n" "Original" "Cuadrado" "Estado"
    printf "%-10s %-10s %-20s\n" "--------" "--------" "------"

    for dato in "${datos[@]}"; do
        if [[ "$dato" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
            local cuadrado
            cuadrado=$(echo "$dato * $dato" | bc)
            printf "%-10s %-10s %-20s\n" "$dato" "$cuadrado" "OK"
            (( validos++ ))
        else
            printf "%-10s %-10s %-20s\n" "$dato" "-" "Error de conversión"
        fi
    done

    echo ""
    echo "Procesados correctamente: $validos de ${#datos[@]}"
}
# ejercicio10


# =============================================================================
# PARA EJECUTAR TODOS LOS EJERCICIOS:
# Descomenta las llamadas a funciones de arriba, o llama directamente:
# =============================================================================

# ejercicio1
# ejercicio2
# ejercicio3
# ejercicio4
# ejercicio5
# ejercicio6
# ejercicio7
# ejercicio8
# ejercicio9
# ejercicio10
