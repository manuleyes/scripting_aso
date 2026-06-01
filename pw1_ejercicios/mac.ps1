# mac.ps1
# Lista la dirección MAC de todos los adaptadores de red activos

# Get-NetAdapter obtiene todos los adaptadores de red del sistema.
# Where-Object filtra solo los que tienen Status igual a 'Up' (activos/conectados).
# Los adaptadores desconectados o deshabilitados tienen Status 'Disconnected' o 'Disabled'.
$networkAdapters = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' }

# Recorremos cada adaptador activo con foreach.
foreach ($adapter in $networkAdapters) {

    # Extraemos las propiedades de interés del objeto adaptador.
    $macAddress  = $adapter.MacAddress  # Dirección MAC (ej: AA-BB-CC-DD-EE-FF)
    $adapterName = $adapter.Name        # Nombre del adaptador (ej: Ethernet, Wi-Fi)

    Write-Host "Adaptador: $adapterName"
    Write-Host "MAC: $macAddress"
    Write-Host "---------------------------"
}
