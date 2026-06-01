# =============================================================================
# ejercicio_examen_powershell_2.ps1 — Gestión de capacidad de usuarios (cap.csv)
#
# Uso:
#   .\ejercicio_examen_powershell_2.ps1 -help
#   .\ejercicio_examen_powershell_2.ps1 -usuario [usuario] -capacidad [capacidad]
#   .\ejercicio_examen_powershell_2.ps1 -usuario [usuario]          # capacidad aleatoria
#   .\ejercicio_examen_powershell_2.ps1 -list
#   .\ejercicio_examen_powershell_2.ps1 -listuser [usuario]
#   .\ejercicio_examen_powershell_2.ps1 -delete [usuario]
# =============================================================================

$CSV = "cap.csv"

# --- Parseo manual de argumentos (permite cualquier orden) -------------------
$accion    = $null
$usuario   = $null
$capacidad = $null

for ($i = 0; $i -lt $args.Count; $i++) {
    switch ($args[$i]) {
        "-help"      { $accion = "help" }
        "-list"      { $accion = "list" }
        "-usuario"   { $accion = "usuario";  $i++; $usuario   = $args[$i] }
        "-capacidad" {                        $i++; $capacidad = $args[$i] }
        "-listuser"  { $accion = "listuser"; $i++; $usuario   = $args[$i] }
        "-delete"    { $accion = "delete";   $i++; $usuario   = $args[$i] }
    }
}

# Sin argumentos → ayuda
if ($null -eq $accion) {
    $accion = "help"
}

# --- Función de ayuda --------------------------------------------------------
function Mostrar-Ayuda {
    Write-Host "-help"
    Write-Host "-usuario [usuario] -capacidad [capacidad]"
    Write-Host "-list"
    Write-Host "-listuser [usuario]"
    Write-Host "-delete [usuario]"
}

# =============================================================================
switch ($accion) {

    # -------------------------------------------------------------------------
    "help" { Mostrar-Ayuda }

    # -------------------------------------------------------------------------
    "usuario" {
        # Si no se proporciona capacidad → número aleatorio 1-100
        if ($null -eq $capacidad) {
            $capacidad = Get-Random -Minimum 1 -Maximum 101
        }

        if (-not (Test-Path $CSV)) {
            # El archivo NO existe → crearlo con cabecera y añadir entrada
            "user,size"            | Set-Content  $CSV
            "$usuario,$capacidad"  | Add-Content  $CSV
            Write-Host "Se crea el archivo cap.csv"
            Write-Host "Se añade la entrada para el usuario $usuario"
        }
        else {
            # El archivo existe → comprobar si el usuario ya está
            $contenido = Import-Csv $CSV
            $existe    = $contenido | Where-Object { $_.user -eq $usuario }

            if ($existe) {
                Write-Host "EL $usuario no se añade ya que existe"
            }
            else {
                "$usuario,$capacidad" | Add-Content $CSV
                Write-Host "Se añade la entrada para el usuario $usuario"
            }
        }
    }

    # -------------------------------------------------------------------------
    "list" {
        if (-not (Test-Path $CSV)) {
            Write-Host "archivo no encontrado"
        }
        else {
            Import-Csv $CSV | Format-Table -AutoSize
        }
    }

    # -------------------------------------------------------------------------
    "listuser" {
        if (-not (Test-Path $CSV)) {
            Write-Host "archivo no encontrado"
        }
        else {
            $entrada = Import-Csv $CSV | Where-Object { $_.user -eq $usuario }
            if ($entrada) {
                $entrada | Format-Table -AutoSize
            }
            else {
                Write-Host "El usuario $usuario no existe"
            }
        }
    }

    # -------------------------------------------------------------------------
    "delete" {
        if (-not (Test-Path $CSV)) {
            Write-Host "archivo no encontrado"
        }
        else {
            $contenido = Import-Csv $CSV
            $entrada   = $contenido | Where-Object { $_.user -eq $usuario }

            if ($entrada) {
                $restantes = $contenido | Where-Object { $_.user -ne $usuario }
                if ($restantes) {
                    # Export-Csv con -UseQuotes Never para evitar comillas en el CSV
                    $restantes | Export-Csv $CSV -NoTypeInformation -UseQuotes Never
                }
                else {
                    # Sin usuarios → dejar solo la cabecera
                    "user,size" | Set-Content $CSV
                }
                Write-Host "El usuario $usuario ha sido borrado"
            }
            else {
                Write-Host "El  $usuario no existe, no se puede borrar"
            }
        }
    }
}

<# 

.\ejercicio_examen_powershell_2.ps1 -usuario mario33 -capacidad 30
.\ejercicio_examen_powershell_2.ps1 -usuario nerea22 -capacidad 30
.\ejercicio_examen_powershell_2.ps1 -usuario sarah55 -capacidad 115
\ejercicio_examen_powershell_2.ps1 -usuario mario33 -capacidad 50
.\ejercicio_examen_powershell_2.ps1 -usuario nerea22 -capacidad 45
.\ejercicio_examen_powershell_2.ps1 -usuario sarah55 -capacidad 115
.\ejercicio_examen_powershell_2.ps1 -usuario pedro11 -capacidad 80
.\ejercicio_examen_powershell_2.ps1 -usuario lucia77 -capacidad 60
.\ejercicio_examen_powershell_2.ps1 -usuario carlos99 -capacidad 200
.\ejercicio_examen_powershell_2.ps1 -usuario ana44 -capacidad 55
.\ejercicio_examen_powershell_2.ps1 -usuario jorge22 -capacidad 90
.\ejercicio_examen_powershell_2.ps1 -usuario marta66 -capacidad 35
.\ejercicio_examen_powershell_2.ps1 -usuario luis88 -capacidad 150
.\ejercicio_examen_powershell_2.ps1 -usuario sofia33 -capacidad 70
.\ejercicio_examen_powershell_2.ps1 -usuario david55 -capacidad 40
.\ejercicio_examen_powershell_2.ps1 -usuario elena11 -capacidad 95
.\ejercicio_examen_powershell_2.ps1 -usuario pablo44 -capacidad 120
.\ejercicio_examen_powershell_2.ps1 -usuario irene77 -capacidad 25
.\ejercicio_examen_powershell_2.ps1 -usuario miguel99 -capacidad 180
.\ejercicio_examen_powershell_2.ps1 -usuario laura22 -capacidad 65
.\ejercicio_examen_powershell_2.ps1 -usuario raul66 -capacidad 50
.\ejercicio_examen_powershell_2.ps1 -usuario beatriz55 -capacidad 75
.\ejercicio_examen_powershell_2.ps1 -usuario oscar88 -capacidad 100
.\ejercicio_examen_powershell_2.ps1 -help
.\ejercicio_examen_powershell_2.ps1 -usuario ana44
.\ejercicio_examen_powershell_2.ps1 -usuario mario33 -capacidad 50
.\ejercicio_examen_powershell_2.ps1 -list
.\ejercicio_examen_powershell_2.ps1 -listuser mario33
.\ejercicio_examen_powershell_2.ps1 -delete mario33
.\ejercicio_examen_powershell_2.ps1 -delete usuarioInexistente
.\ejercicio_examen_powershell_2.ps1 -list

#>