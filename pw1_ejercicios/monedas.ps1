# monedas.ps1
# Simula 1000 lanzamientos de 3 monedas y calcula la probabilidad
# de que las tres salgan cara (0) al mismo tiempo.

$numero_tiradas = 1000   # Número total de experimentos
$tres_caras     = 0      # Contador de veces que salen las 3 caras

for ($i = 0; $i -lt $numero_tiradas; $i++) {

    # Get-Random -Minimum 0 -Maximum 2 genera 0 o 1 (el máximo es EXCLUIDO).
    # 0 = cara, 1 = cruz (convenio arbitrario).
    $m1 = Get-Random -Minimum 0 -Maximum 2
    $m2 = Get-Random -Minimum 0 -Maximum 2
    $m3 = Get-Random -Minimum 0 -Maximum 2

    # Comprobamos si las tres monedas salieron cara (todas valen 0).
    # -and requiere que las tres condiciones sean verdaderas simultáneamente.
    if (($m1 -eq 0) -and ($m2 -eq 0) -and ($m3 -eq 0)) {
        $tres_caras++   # Incrementamos el contador de éxitos
    }
}

# Mostramos la probabilidad empírica: éxitos / total de intentos.
# La subexpresión $(...) evalúa la división dentro de la cadena de texto.
Write-Output "La probabilidad de 3 caras es ($($tres_caras / $numero_tiradas))"
