#!/usr/bin/env bash
# =============================================================================
# ejercicio_examen_bash_1.sh — Juego "Par o Impar" entre dos jugadores
#
# Uso (cualquier orden):
#   ./ejercicio_examen_bash_1.sh -jugador1 [Nombre] [par/impar] [numero] -jugador2 [Nombre] [numero]
#   ./ejercicio_examen_bash_1.sh -jugador2 [Nombre] [numero] -jugador1 [Nombre] [par/impar] [numero]
#
# Ejemplos:
#   ./ejercicio_examen_bash_1.sh -jugador1 Carlos par 3 -jugador2 Ana 4
#   ./ejercicio_examen_bash_1.sh -jugador2 Luis 5 -jugador1 Marta impar 2
# =============================================================================

# En Bash, $@ contiene todos los argumentos recibidos por el script.
# Los volcamos en un array llamado "args" para poder acceder a ellos
# por posición con ${args[i]}, igual que en PowerShell.
args=("$@")

# Inicializamos los índices a -1.
# Usamos -1 como "valor centinela" porque en bash los índices de array
# empiezan en 0, así que -1 significa "no encontrado".
# (En PowerShell se usaba $null con el mismo propósito.)
idx1=-1
idx2=-1

# --- Localizar las posiciones de -jugador1 y -jugador2 en args ---------------
# Recorremos el array args de 0 hasta el último elemento.
# ${#args[@]} devuelve el número total de elementos del array.
# Cuando encontramos el flag correspondiente, guardamos su índice $i.
# Usamos &&  (AND) en una sola línea como atajo de if: si la condición
# izquierda es true, ejecuta la derecha.
for (( i=0; i<${#args[@]}; i++ )); do
    [ "${args[$i]}" = "-jugador1" ] && idx1=$i   # Guarda posición de -jugador1
    [ "${args[$i]}" = "-jugador2" ] && idx2=$i   # Guarda posición de -jugador2
done

# Si alguno sigue valiendo -1, el flag no estaba en la llamada → error
if [ $idx1 -eq -1 ] || [ $idx2 -eq -1 ]; then
    echo "Uso: ./ejercicio_examen_bash_1.sh -jugador1 [Nombre] [par/impar] [numero] -jugador2 [Nombre] [numero]"
    exit 1   # exit 1 = terminamos con código de error
fi

# --- Extraer datos del jugador 1 (Nombre, eleccion, numero) ------------------
# Sabemos que justo después del flag -jugador1 vienen en orden:
#   idx1+1 → Nombre
#   idx1+2 → Elección ("par" o "impar")
#   idx1+3 → Número apostado
# $(( idx1 + 1 )) hace aritmética entera en bash (equivale a $idx1 + 1).
# El sufijo ,, convierte la cadena a minúsculas (bash 4+), igual que
# .ToLower() en PowerShell, para que "Par" o "PAR" funcionen igual.
nombre1="${args[$((idx1 + 1))]}"
eleccion1="${args[$((idx1 + 2))],,}"   # ,, = forzar minúsculas (bash 4+)
numero1="${args[$((idx1 + 3))]}"

# --- Extraer datos del jugador 2 (Nombre, numero) ----------------------------
# El jugador 2 solo aporta nombre y número; no elige par/impar porque
# automáticamente le corresponde la opción contraria al jugador 1.
nombre2="${args[$((idx2 + 1))]}"
numero2="${args[$((idx2 + 2))]}"

# --- Validar elección del jugador 1 ------------------------------------------
# Solo son válidos "par" e "impar" (ya en minúsculas).
# != compara cadenas en bash (dentro de [ ]).
# Usamos && porque las DOS condiciones deben cumplirse para que sea inválido:
# no es "par" Y ADEMÁS no es "impar".
if [ "$eleccion1" != "par" ] && [ "$eleccion1" != "impar" ]; then
    echo "Error: la eleccion del jugador 1 debe ser 'par' o 'impar'."
    exit 1
fi

# --- Jugador 2 obtiene la elección contraria ---------------------------------
# En bash no hay operador ternario directo, usamos if/then/else.
# Si el jugador 1 eligió "par", al jugador 2 le toca "impar" y viceversa.
if [ "$eleccion1" = "par" ]; then
    eleccion2="impar"
else
    eleccion2="par"
fi

# --- Calcular resultado -------------------------------------------------------
# $(( )) hace aritmética entera en bash.
# Sumamos los dos números apostados; la paridad (par/impar) de la suma
# determina quién gana.
# % es el operador módulo: si suma % 2 == 0 el resultado es par.
# (( )) también evalúa aritmética y devuelve código de éxito si el resultado
# es distinto de 0 (verdadero), o fallo si es 0 (falso).
suma=$(( numero1 + numero2 ))
if (( suma % 2 == 0 )); then
    resultado="par"
else
    resultado="impar"
fi

# --- Determinar ganador -------------------------------------------------------
# Comparamos la elección del jugador 1 con el resultado de la suma.
# Si coinciden (ambos "par" o ambos "impar") → gana el jugador 1.
# Si no coinciden → gana el jugador 2 (porque eligió la opción contraria).
if [ "$eleccion1" = "$resultado" ]; then
    ganador="$nombre1"
else
    ganador="$nombre2"
fi

# --- Salida -------------------------------------------------------------------
echo "$nombre1 ha elegido $eleccion1, $nombre2 ha elegido $eleccion2. Ha salido $resultado"
echo "Ha salido $resultado gana $ganador al juego"

# =============================================================================
# Ejemplos de uso:
#
# ./ejercicio_examen_bash_1.sh -jugador1 Carlos par 3 -jugador2 Ana 4
# ./ejercicio_examen_bash_1.sh -jugador2 Luis 5 -jugador1 Marta impar 2
# ./ejercicio_examen_bash_1.sh -jugador1 Pedro par 4 -jugador2 Sofia 2
# ./ejercicio_examen_bash_1.sh -jugador2 Sofia 2 -jugador1 Pedro par 4
# ./ejercicio_examen_bash_1.sh -jugador1 Carlos medio 3 -jugador2 Ana 4
