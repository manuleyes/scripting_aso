# =============================================================================
# criba_eratostenes.ps1
#
# ENUNCIADO:
#   Implementa la Criba de Eratóstenes, uno de los algoritmos más antiguos
#   para encontrar todos los números primos hasta un límite N.
#
#   El algoritmo funciona así:
#     1. Crea una lista de todos los números del 2 hasta N, marcados como primos.
#     2. Empieza por el primer primo (2).
#     3. Marca como NO primos todos sus múltiplos (4, 6, 8, ...).
#     4. Avanza al siguiente número no marcado (el siguiente primo).
#     5. Repite hasta que el primo actual sea mayor que √N.
#     6. Los números que siguen marcados como primos son todos los primos ≤ N.
#
#   El script recibe como parámetro el límite superior N y muestra:
#     - El array completo marcado (primo / no primo)
#     - La lista de números primos encontrados
#     - El total de primos hallados
#
# Uso:
#   .\criba_eratostenes.ps1 -N <numero>
#   .\criba_eratostenes.ps1 -help
#
# Ejemplos:
#   .\criba_eratostenes.ps1 -N 50
#   .\criba_eratostenes.ps1 -N 100
# =============================================================================

# --- Parseo de argumentos ---------------------------------------------------
# $args es el array automático con todo lo que el usuario escribe tras el
# nombre del script. Lo recorremos posición a posición con un FOR clásico.
# Usamos $i++ dentro del switch para 'saltar' al valor que viene justo
# detrás de un flag que necesita un argumento (en este caso -N).
$accion = $null   # Guardará la acción a realizar: "help" o $null (calcular)
$limite = $null   # Guardará el valor numérico que el usuario pase con -N

# Recorremos todos los argumentos recibidos
for ($i = 0; $i -lt $args.Count; $i++) {
    switch ($args[$i]) {
        "-help" { $accion = "help" }              # El usuario pidió ayuda
        "-N"    { $i++; $limite = $args[$i] }    # El siguiente token es el número N
    }
}

# Si el usuario no pasó nada → mostrar ayuda por defecto
if ($null -eq $accion -and $null -eq $limite) { $accion = "help" }

# --- Función de ayuda -------------------------------------------------------
# Definimos la función ANTES de usarla (PowerShell la carga al inicio).
# Se llama cuando el usuario pide -help o cuando la entrada es incorrecta.
function Mostrar-Ayuda {
    Write-Host ""
    Write-Host "Uso:"
    Write-Host "  .\criba_eratostenes.ps1 -N <numero>    Calcula primos hasta <numero>"
    Write-Host "  .\criba_eratostenes.ps1 -help          Muestra esta ayuda"
    Write-Host ""
    Write-Host "Ejemplos:"
    Write-Host "  .\criba_eratostenes.ps1 -N 50"
    Write-Host "  .\criba_eratostenes.ps1 -N 100"
    Write-Host ""
    Write-Host "Notas:"
    Write-Host "  - <numero> debe ser un entero mayor que 1."
    Write-Host ""
}

# --- Bloque principal: gestión de la acción ----------------------------------
# Si la acción es "help" mostramos la ayuda y salimos con código 0 (éxito).
# exit 0 → todo correcto | exit 1 → error
switch ($accion) {
    "help" { Mostrar-Ayuda; exit 0 }
}

# --- Validaciones de entrada -------------------------------------------------
# 1) Comprobar que el usuario realmente pasó -N con un valor detrás
if ($null -eq $limite) {
    Write-Host "Error: falta el parametro -N."
    Mostrar-Ayuda
    exit 1
}

# 2) Intentar convertir el valor recibido a entero.
#    [int]::TryParse devuelve $true si la conversión tiene éxito y escribe
#    el resultado en la variable $N (pasada por referencia con [ref]).
#    Si falla (p.ej. el usuario escribió "hola") mostramos error.
$N = 0
if (-not [int]::TryParse($limite, [ref]$N)) {
    Write-Host "Error: '$limite' no es un numero entero valido."
    Mostrar-Ayuda
    exit 1
}

# 3) El algoritmo necesita al menos N=2 para tener sentido (el 2 es el
#    primer número primo). Con N<2 no hay nada que cribar.
if ($N -lt 2) {
    Write-Host "Error: el numero debe ser mayor que 1 (minimo 2)."
    Mostrar-Ayuda
    exit 1
}

# --- Criba de Eratóstenes ---------------------------------------------------

# PASO 1: Crear el array de booleanos
# New-Object bool[] (N+1) crea un array de N+1 posiciones de tipo bool.
# Por defecto todos los elementos se inicializan a $false en .NET.
# Los índices 0 y 1 los dejamos en $false (0 y 1 no son primos por definición).
# Desde el índice 2 hasta N los ponemos a $true: "asumimos que todos son primos"
# y el algoritmo se encargará de desmentir los que no lo sean.
$esPrimo = New-Object bool[] ($N + 1)

# Bucle de inicialización: marca como primo todo número entre 2 y N
for ($i = 2; $i -le $N; $i++) {
    $esPrimo[$i] = $true    # Suponemos primo hasta que se demuestre lo contrario
}

# PASO 2: Calcular hasta dónde necesitamos iterar
# Optimización matemática: solo hace falta buscar divisores hasta √N.
# Si N = p × q y p > √N, entonces q < √N, por lo que q ya habría eliminado
# los múltiplos antes. No necesitamos ir más allá de la raíz cuadrada.
$raiz = [Math]::Floor([Math]::Sqrt($N))

# PASO 3: Aplicar la criba — bucle exterior (sobre candidatos a primo)
# Recorremos desde p=2 hasta √N.
# Si $esPrimo[$p] sigue siendo $true, p es primo y toca eliminar sus múltiplos.
for ($p = 2; $p -le $raiz; $p++) {

    if ($esPrimo[$p]) {
        # $p es primo → eliminamos todos sus múltiplos que aún no estén marcados

        # PASO 4: Bucle interior — tachar múltiplos de $p
        # Empezamos en p*p (p²) porque todos los múltiplos menores que p²
        # (es decir, 2p, 3p, ..., (p-1)p) ya fueron tachados por primos
        # anteriores (2, 3, ..., p-1). Así evitamos trabajo repetido.
        # Avanzamos de $p en $p (sumamos el propio primo) para ir al siguiente
        # múltiplo: p², p²+p, p²+2p, ...
        for ($m = $p * $p; $m -le $N; $m += $p) {
            $esPrimo[$m] = $false   # $m es divisible por $p → no es primo
        }
    }
    # Si $esPrimo[$p] es $false, $p ya fue tachado por un primo anterior,
    # así que lo saltamos sin hacer nada.
}

# --- Mostrar resultados -------------------------------------------------------
Write-Host ""
Write-Host "=============================================="
Write-Host "   Criba de Eratostenes  —  N = $N"
Write-Host "=============================================="

# Bucle de visualización: recorre el array y muestra el estado de cada número
# -f es el operador de formato: {0,-8} significa campo de 8 chars alineado a izquierda
Write-Host ""
Write-Host "--- Estado de cada numero (2 hasta $N) ---"
Write-Host ("{0,-8} {1}" -f "Numero", "Es primo?")
Write-Host ("{0,-8} {1}" -f "------", "---------")
for ($i = 2; $i -le $N; $i++) {
    # Operador ternario: si es primo imprime "Primo", si no "Multiplo"
    $estado = if ($esPrimo[$i]) { "Primo" } else { "Multiplo" }
    Write-Host ("{0,-8} {1}" -f $i, $estado)
}

# Bucle de recolección: construye un array solo con los números primos
# para poder mostrarlos juntos y contar cuántos hay.
$primos = @()                        # Array vacío donde acumularemos los primos
for ($i = 2; $i -le $N; $i++) {
    if ($esPrimo[$i]) { $primos += $i }   # Solo añadimos los marcados como primo
}

Write-Host ""
Write-Host "--- Numeros primos encontrados ---"
Write-Host ($primos -join ", ")

Write-Host ""
Write-Host "Total de primos hasta $N : $($primos.Count)"
Write-Host "=============================================="
Write-Host ""

<#
.\criba_eratostenes.ps1 -help
.\criba_eratostenes.ps1 -N 50
.\criba_eratostenes.ps1 -N 100
.\criba_eratostenes.ps1 -N 2
.\criba_eratostenes.ps1 -N 1
.\criba_eratostenes.ps1 -N hola
.\criba_eratostenes.ps1
#>
