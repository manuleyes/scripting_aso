# tres_numeros.ps1
# Recibe tres números por parámetro y muestra su suma con 2 decimales.
#
# Uso: .\tres_numeros.ps1 -x 1.5 -y 2.3 -z 4.0

# param() declara los parámetros del script de forma tipada.
# [Double] acepta números con decimales.
# Mandatory=$true obliga a que el usuario proporcione cada parámetro;
# si no lo hace, PowerShell lo solicita de forma interactiva mostrando HelpMessage.
param (
    [Parameter(Mandatory=$true, HelpMessage="Dame un número")]
    [Double]$x,

    [Parameter(Mandatory=$true, HelpMessage="Dame un número")]
    [Double]$y,

    [Parameter(Mandatory=$true, HelpMessage="Dame un número")]
    [Double]$z
)

# Sumamos los tres valores. Al ser [Double], el resultado conserva decimales.
$suma = $x + $y + $z

# Mostramos la suma con exactamente 2 decimales.
# {0:F2} → primer argumento con formato Fixed de 2 decimales.
# echo es alias de Write-Output.
echo ("{0:F2}" -f $suma)
