# ext.ps1
# Renombra todos los archivos .dat del directorio actual cambiándoles la extensión a .txt.
#
# Uso: .\ext.ps1   (se ejecuta en el directorio que contenga los .dat)

# Get-ChildItem -Filter *.dat lista solo los archivos con extensión .dat.
# foreach recorre cada objeto FileInfo devuelto.
foreach ($i in Get-ChildItem -Filter *.dat) {

    # -replace aplica una expresión regular sobre el nombre del archivo.
    # '\.dat$' → busca literalmente ".dat" al final del nombre ($).
    #            La barra invertida escapa el punto (en regex "." significa cualquier carácter).
    # '.txt'   → cadena de reemplazo.
    $newName = $i.Name -replace '\.dat$', '.txt'

    # Rename-Item renombra el archivo. Usamos $i.Name (nombre actual) como origen.
    Rename-Item $i.Name $newName

    Write-Host "Renombrado: $($i.Name) -> $newName"
}
