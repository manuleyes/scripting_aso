# =============================================================================
# ejercicio_examen_powershell_1.ps1 — Juego "Par o Impar" entre dos jugadores
#
# Uso (cualquier orden):
#   .\ejercicio_examen_powershell_1.ps1 -jugador1 [Nombre] [par/impar] [numero] -jugador2 [Nombre] [numero]
#   .\ejercicio_examen_powershell_1.ps1 -jugador2 [Nombre] [numero] -jugador1 [Nombre] [par/impar] [numero]
#
# Ejemplos:
#   .\ejercicio_examen_powershell_1.ps1 -jugador1 Carlos par 3 -jugador2 Ana 4
#   .\ejercicio_examen_powershell_1.ps1 -jugador2 Luis 5 -jugador1 Marta impar 2
# =============================================================================

# --- Localizar las posiciones de -jugador1 y -jugador2 en $args ---------------
# $args es el array automático que PowerShell rellena con todo lo que el
# usuario escribe tras el nombre del script.
# Necesitamos saber EN QUÉ POSICIÓN aparece cada flag (-jugador1 / -jugador2)
# porque los datos de cada jugador vienen inmediatamente después.
# Guardamos el índice (número de posición) en $idx1 e $idx2.
# Si alguno vale $null al terminar el bucle, el usuario no lo escribió → error.
$idx1 = $null   # Posición de "-jugador1" dentro de $args
$idx2 = $null   # Posición de "-jugador2" dentro de $args

# Recorremos $args de 0 hasta el final comparando cada elemento con los flags
for ($i = 0; $i -lt $args.Count; $i++) {
    if ($args[$i] -eq "-jugador1") { $idx1 = $i }   # Guardamos la posición
    if ($args[$i] -eq "-jugador2") { $idx2 = $i }   # Guardamos la posición
}

# Si alguno de los dos flags no apareció en $args, la llamada es incorrecta
if ($null -eq $idx1 -or $null -eq $idx2) {
    Write-Host "Uso: .\ejercicio_examen_powershell_1.ps1 -jugador1 [Nombre] [par/impar] [numero] -jugador2 [Nombre] [numero]"
    exit 1   # exit 1 = terminamos con código de error
}

# --- Extraer datos del jugador 1 (Nombre, eleccion, numero) ------------------
# Sabemos que justo después de "-jugador1" vienen en orden:
#   +1 → Nombre del jugador 1
#   +2 → Su elección ("par" o "impar")
#   +3 → Su número apostado
# .ToLower() convierte la elección a minúsculas para que "Par", "PAR" etc.
# funcionen igual que "par" en la comparación posterior.
# [int] convierte el string del argumento a entero para poder operar con él.
$nombre1   = $args[$idx1 + 1]              # Token inmediatamente después de -jugador1
$eleccion1 = ($args[$idx1 + 2]).ToLower()  # Forzamos minúsculas
$numero1   = [int]$args[$idx1 + 3]         # Convertimos a entero

# --- Extraer datos del jugador 2 (Nombre, numero) ----------------------------
# El jugador 2 solo aporta nombre y número (no elige par/impar,
# porque automáticamente le corresponde la opción contraria al jugador 1).
$nombre2 = $args[$idx2 + 1]       # Nombre
$numero2 = [int]$args[$idx2 + 2]  # Número apostado (convertido a entero)

# --- Validar elección del jugador 1 ------------------------------------------
# Solo son válidos los valores "par" e "impar" (ya convertidos a minúsculas).
# -ne = not equal. Usamos -and porque las DOS condiciones deben cumplirse
# para que sea inválido: no es "par" Y ADEMÁS no es "impar".
if ($eleccion1 -ne "par" -and $eleccion1 -ne "impar") {
    Write-Host "Error: la eleccion del jugador 1 debe ser 'par' o 'impar'."
    exit 1
}

# --- Jugador 2 obtiene la elección contraria ---------------------------------
# En el juego de par o impar cada jugador elige un lado diferente.
# Usamos el operador ternario de PowerShell (condición ? A : B equivale a
# if (...) { A } else { B } usado como expresión que devuelve un valor).
$eleccion2 = if ($eleccion1 -eq "par") { "impar" } else { "par" }

# --- Calcular resultado -------------------------------------------------------
# Sumamos los dos números apostados. La paridad de la suma determina
# si "salió par" o "salió impar".
# Operador módulo %: si la división por 2 no deja resto (resto = 0) → par.
$suma      = $numero1 + $numero2
$resultado = if ($suma % 2 -eq 0) { "par" } else { "impar" }

# --- Determinar ganador -------------------------------------------------------
# Si la elección del jugador 1 coincide con el resultado (ambos "par" o
# ambos "impar"), gana el jugador 1. En caso contrario gana el jugador 2
# (porque eligió la opción contraria y esa fue la que salió).
$ganador = if ($eleccion1 -eq $resultado) { $nombre1 } else { $nombre2 }

# --- Salida -------------------------------------------------------------------
Write-Host "$nombre1 ha elegido $eleccion1, $nombre2 ha elegido $eleccion2. Ha salido $resultado"
Write-Host "Ha salido $resultado gana $ganador al juego"

<# 

.\ejercicio_examen_powershell_1.ps1 -jugador1 Carlos par 3 -jugador2 Ana 4
.\ejercicio_examen_powershell_1.ps1 -jugador2 Luis 5 -jugador1 Marta impar 2
.\ejercicio_examen_powershell_1.ps1 -jugador1 Pedro par 4 -jugador2 Sofia 2
.\ejercicio_examen_powershell_1.ps1 -jugador2 Sofia 2 -jugador1 Pedro par 4
.\ejercicio_examen_powershell_1.ps1 -jugador1 Carlos medio 3 -jugador2 Ana 4

#>