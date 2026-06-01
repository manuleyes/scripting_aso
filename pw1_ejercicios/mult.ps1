# mult.ps1
# Muestra la tabla de multiplicar del número indicado por parámetro.
#
# Uso: .\mult.ps1 -number 7

param (
    [Parameter(Mandatory=$true, HelpMessage="Dame un número")]
    [int]$number
)

Write-Host "Tabla de multiplicar de $number"
Write-Host "--------------------------"

# Recorremos los multiplicadores del 1 al 10.
for ($i = 1; $i -le 10; $i++) {

    # Calculamos el resultado y lo mostramos en formato "N x i = R".
    $r = $number * $i
    Write-Host "$number x $i = $r"
}
