# puerta.ps1
# Juego de selección de puertas: el usuario elige un número del 1 al 4.

# Mostramos el menú directamente como parte del texto de Read-Host.
# Read-Host muestra el mensaje y espera la entrada del usuario.
# El valor tecleado se guarda como cadena en $codigo.
$codigo = Read-Host "
1 - puerta roja
2 - puerta azul
3 - puerta verde
4 - puerta amarilla

Seleccione una puerta"

# switch evalúa $codigo contra cada caso posible.
# En PowerShell, switch compara cadenas por defecto (sin necesidad de [int]).
# Default se ejecuta si ningún caso coincide (entrada inválida).
switch ($codigo) {
    1       { Write-Output "Has seleccionado la puerta roja."     }
    2       { Write-Output "Has seleccionado la puerta azul."     }
    3       { Write-Output "Has seleccionado la puerta verde."    }
    4       { Write-Output "Has seleccionado la puerta amarilla." }
    Default { Write-Output "Puerta incorrecta."                   }
}
