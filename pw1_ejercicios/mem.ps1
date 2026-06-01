# mem.ps1
# Calcula la memoria RAM ocupada y lo registra con marca de tiempo en free.log

# Get-CimInstance consulta información del hardware/sistema operativo mediante WMI.
# Win32_ComputerSystem expone la memoria física total instalada (en bytes).
# Dividimos entre 1MB (= 1048576) para convertir a megabytes.
$totalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1MB

# Win32_OperatingSystem expone FreePhysicalMemory, pero en KILOBYTES (no bytes),
# por eso dividimos entre 1MB equivale a /1024 (KB→MB).
$freeMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB

# La memoria ocupada es la diferencia entre total y libre.
$usedMemory = $totalMemory - $freeMemory

# Get-Date devuelve la fecha y hora actual.
# -Format "yyyy-MM-dd HH:mm:ss" la formatea como texto legible e ISO 8601.
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

# Construimos la línea de log.
# [math]::round(valor, 2) redondea a 2 decimales.
# La subexpresión $(...) evalúa la llamada a ::round dentro de la cadena.
$logEntry = "$timestamp - Memoria ocupada: $([math]::round($usedMemory, 2)) MB"

# Add-Content añade la línea al final de free.log sin borrar el contenido anterior.
# Si el archivo no existe, lo crea automáticamente.
Add-Content -Path "free.log" -Value $logEntry
Write-Output $logEntry
