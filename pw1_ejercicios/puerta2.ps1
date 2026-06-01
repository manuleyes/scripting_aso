# puerta2.ps1
# Juego de puertas con lógica de victoria/derrota.
# Solo la puerta verde permite continuar; las demás pierden de inmediato.
# Si elige la puerta verde, debe además acertar en el lanzamiento de moneda.

$codigo = Read-Host "Seleccione una puerta (1 - roja, 2 - azul, 3 - verde, 4 - amarilla)"

switch ($codigo) {

    # Puertas perdedoras directas
    1 { Write-Output "Has seleccionado la puerta roja. Has perdido."     }
    2 { Write-Output "Has seleccionado la puerta azul. Has perdido."     }
    4 { Write-Output "Has seleccionado la puerta amarilla. Has perdido." }

    # Única puerta con posibilidad de ganar
    3 {
        Write-Output "Has seleccionado la puerta verde."

        # Segundo nivel: lanzamiento de moneda.
        # El usuario elige cara (0) o cruz (1).
        $moneda = Read-Host "Lanza la moneda: selecciona cara (0) o cruz (1)"

        # Comparamos con -eq (equal). Read-Host devuelve siempre cadena,
        # por eso comparamos con "1" como string.
        if ($moneda -eq "1") {
            Write-Output "Has ganado."
        } else {
            Write-Output "Has perdido."
        }
    }

    Default { Write-Output "Puerta incorrecta." }
}
