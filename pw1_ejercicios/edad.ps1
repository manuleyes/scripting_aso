# edad.ps1
# Calcula y muestra la edad de una persona a partir de su año de nacimiento

# Read-Host muestra un mensaje al usuario y espera que escriba un valor.
# El valor introducido se guarda como cadena de texto en $añoNacimiento.
$añoNacimiento = Read-Host "Ingrese el año en que naciste"

# (Get-Date).Year devuelve solo el año de la fecha y hora actuales (número entero).
$añoActual = (Get-Date).Year

# Calculamos la edad como diferencia de años.
# PowerShell convierte automáticamente $añoNacimiento a número para la resta.
$edad = $añoActual - $añoNacimiento

Write-Output "Tienes $edad años."
