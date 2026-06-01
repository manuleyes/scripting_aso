# cpu.ps1
# Muestra el nombre del procesador instalado en el sistema

# Get-CimInstance consulta la clase WMI Win32_Processor.
# Puede haber más de un procesador físico, de ahí que se use Select-Object.
# -ExpandProperty Name devuelve directamente el valor de la propiedad Name
# como cadena de texto, no como objeto con la propiedad Name.
$cpuName = Get-CimInstance -ClassName Win32_Processor | Select-Object -ExpandProperty Name

# Mostramos el nombre por pantalla.
Write-Host "CPU: $cpuName"
