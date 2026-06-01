# tragaperras.ps1
# Simula una tragaperras con 3 rulos y rastrea el saldo del jugador
# a lo largo de 1000 tiradas. El jugador empieza con 10 monedas.
# Cada tirada cuesta 1 moneda (ganancia = -1 por defecto).
# Si los 3 rulos coinciden se recupera la moneda (ganancia = 0).
# Si los 3 rulos son "siete" se cobran 100 monedas extra (ganancia = 100).

# Array con los símbolos posibles de cada rulo.
$rulos = @('limon', 'manzana', 'platano', 'siete')

$numero_tiradas = 1000   # Número de tiradas de la simulación

# ─── Función: simula una tirada y devuelve la ganancia neta ─────────────────
function Girar-Rulos {

    # Ganancia inicial de -1: cada tirada tiene un coste de 1 moneda.
    $ganancia = -1

    # Elegimos un símbolo aleatorio para cada rulo.
    # $rulos.Length es el número de elementos del array.
    # Get-Random devuelve un índice entre 0 y Length-1 (máximo excluido).
    $rulo1 = $rulos[(Get-Random -Minimum 0 -Maximum $rulos.Length)]
    $rulo2 = $rulos[(Get-Random -Minimum 0 -Maximum $rulos.Length)]
    $rulo3 = $rulos[(Get-Random -Minimum 0 -Maximum $rulos.Length)]

    # Comprobamos si los tres rulos son iguales entre sí.
    # Basta con que rulo1 == rulo2 y rulo1 == rulo3 (transitividad).
    if (($rulo1 -eq $rulo2) -and ($rulo1 -eq $rulo3)) {

        # Premio base: recuperamos la moneda apostada → ganancia = 0.
        $ganancia += 1

        # Premio especial si el símbolo ganador es "siete": +100 monedas.
        if ($rulo1 -eq "siete") {
            $ganancia += 99   # +1 ya sumado arriba; total = +100
        }
    }

    return $ganancia
}

# ─── Bucle principal ─────────────────────────────────────────────────────────
$jugador = 10   # Saldo inicial del jugador

for ($j = 0; $j -lt $numero_tiradas; $j++) {

    # Sumamos al saldo la ganancia (o pérdida) de cada tirada.
    $jugador += Girar-Rulos

    Write-Output "Tirada $($j+1): saldo = $jugador"

    # Si el saldo cae a negativo, el jugador se ha arruinado: salimos del bucle.
    if ($jugador -lt 0) {
        Write-Output "El jugador se arruina en la tirada $($j+1)."
        break
    }
}

Write-Output "Saldo final: $jugador monedas."
