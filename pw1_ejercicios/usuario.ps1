# usuario.ps1
# Crea un usuario del sistema si tiene 14 años o más.
# Los argumentos se pasan por posición con etiquetas intermedias:
#   .\usuario.ps1 -nombre Ana -apellido Lopez -usuario alopez -nacimiento 2005
#
# El script accede directamente a las posiciones pares del array $args:
#   $args[0] = "-nombre"      $args[1] = valor
#   $args[2] = "-apellido"    $args[3] = valor
#   $args[4] = "-usuario"     $args[5] = valor
#   $args[6] = "-nacimiento"  $args[7] = valor

# Extraemos los valores en las posiciones impares (los valores reales).
$Nombre    = $args[1]
$Apellido  = $args[3]
$Usuario   = $args[5]
$Nacimiento = [int]$args[7]   # [int] convierte la cadena a entero para operar

# Obtenemos el año actual para calcular la edad aproximada.
$AñoActual = (Get-Date).Year

# La edad es la diferencia de años (aproximada; no considera mes/día exactos).
$Edad = $AñoActual - $Nacimiento

# Verificamos si el usuario cumple el requisito de edad mínima (14 años).
if ($Edad -ge 14) {
    Write-Output "Se ha creado a $Nombre $Apellido el usuario $Usuario"
} else {
    Write-Output "No se puede crear el usuario $Usuario a $Nombre $Apellido por tener menos de 14 años"
}
