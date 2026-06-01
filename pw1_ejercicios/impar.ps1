# impar.ps1
# Lista todos los números impares desde 1 hasta el número dado por parámetro.
#
# Uso: .\impar.ps1 -number 20

param (
    [Parameter(Mandatory=$true, HelpMessage="Dame un número")]
    [int]$number
)

Write-Host "Números impares hasta el $number" -ForegroundColor Green
Write-Host "---------------------------"       -ForegroundColor Green

# Recorremos todos los enteros de 1 a $number (inclusive).
# $i -le $number → menor o igual (le = Less or Equal).
for ($i = 1; $i -le $number; $i++) {

    # El operador módulo % devuelve el resto de la división.
    # Si $i % 2 es 1 (resto 1 al dividir entre 2) el número es impar.
    if ($i % 2 -eq 1) {
        Write-Host "$i" -ForegroundColor DarkYellow
    }
}
