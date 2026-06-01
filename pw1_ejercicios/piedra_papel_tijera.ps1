# piedra_papel_tijera.ps1
# Juego de piedra, papel o tijeras contra la CPU.
# El usuario pasa su elección como parámetro; si omite el parámetro
# se usa "tijeras" como valor predeterminado.
#
# Uso: .\piedra_papel_tijera.ps1 -Opcion_usuario piedra

param (
    # Mandatory no está activo (comentado en el original):
    # si el usuario no especifica nada, se usa el valor por defecto.
    [string]$Opcion_usuario = "tijeras"
)

# La CPU elige aleatoriamente entre las tres opciones.
# | Get-Random aplicado a un array devuelve un elemento aleatorio del array.
$Opcion_CPU = "piedra", "papel", "tijeras" | Get-Random

# Normalizamos la elección del usuario a minúsculas para que
# "Piedra", "PIEDRA" o "piedra" funcionen igual.
$Opcion_usuario = $Opcion_usuario.ToLower()

Write-Output "CPU:     $Opcion_CPU"
Write-Output "Usuario: $Opcion_usuario"
Write-Output "--------------------------"

# Evaluamos todas las combinaciones posibles.
# No hay else porque ninguna combinación puede cumplir dos condiciones a la vez.
# -And requiere que AMBAS condiciones sean verdaderas.

# Victoria del usuario
if ($Opcion_usuario -eq "piedra"  -and $Opcion_CPU -eq "tijeras") { Write-Host "Gana usuario" }
if ($Opcion_usuario -eq "papel"   -and $Opcion_CPU -eq "piedra" ) { Write-Host "Gana usuario" }
if ($Opcion_usuario -eq "tijeras" -and $Opcion_CPU -eq "papel"  ) { Write-Host "Gana usuario" }

# Victoria de la CPU
if ($Opcion_usuario -eq "piedra"  -and $Opcion_CPU -eq "papel"  ) { Write-Host "Gana CPU" }
if ($Opcion_usuario -eq "papel"   -and $Opcion_CPU -eq "tijeras") { Write-Host "Gana CPU" }
if ($Opcion_usuario -eq "tijeras" -and $Opcion_CPU -eq "piedra" ) { Write-Host "Gana CPU" }

# Empate
if ($Opcion_usuario -eq "piedra"  -and $Opcion_CPU -eq "piedra" ) { Write-Host "Empate" }
if ($Opcion_usuario -eq "papel"   -and $Opcion_CPU -eq "papel"  ) { Write-Host "Empate" }
if ($Opcion_usuario -eq "tijeras" -and $Opcion_CPU -eq "tijeras") { Write-Host "Empate" }
