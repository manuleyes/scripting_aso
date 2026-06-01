# disk.ps1
# Muestra el porcentaje de espacio ocupado en la partición C:

# Get-PSDrive obtiene información sobre una unidad lógica del sistema.
# -Name C especifica que queremos la unidad C:.
# El objeto devuelto tiene dos propiedades clave:
#   .Used  → bytes actualmente ocupados
#   .Free  → bytes libres disponibles
$disk = Get-PSDrive -Name C

# Calculamos el porcentaje de uso:
#   Espacio total = Used + Free
#   Porcentaje    = Used / Total * 100
$porcentaje = ($disk.Used / ($disk.Used + $disk.Free)) * 100

# Mostramos el resultado formateado.
# -f es el operador de formato de cadena:
#   {0:N2} → primer argumento ({0}), con 2 decimales (N2 = Numeric 2 decimals)
Write-Output ("C: ocupada al {0:N2}%" -f $porcentaje)
