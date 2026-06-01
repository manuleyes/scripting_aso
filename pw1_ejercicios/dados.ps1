# dados.ps1
# Simula tiradas de dos dados y guarda los resultados en tiradas.csv.
# Admite tres modos de uso:
#   .\dados.ps1             → pide el número de tiradas de forma interactiva
#   .\dados.ps1 100         → genera 100 tiradas directamente
#   .\dados.ps1 help        → muestra la ayuda

# ─── Función principal ──────────────────────────────────────────────────────
function Tirar_Dados($Tiradas) {

    # Escribimos la cabecera del CSV (sobreescribe cualquier archivo anterior).
    # > redirige la salida al archivo (crea o sobreescribe).
    "dado1,dado2,suma" > tiradas.csv

    for ($i = 1; $i -le $Tiradas; $i++) {

        # Get-Random -Minimum 1 -Maximum 7 genera enteros de 1 a 6
        # (el máximo 7 queda excluido → rango real 1..6).
        $dado1 = Get-Random -Minimum 1 -Maximum 7
        $dado2 = Get-Random -Minimum 1 -Maximum 7
        $suma  = $dado1 + $dado2

        # >> añade cada línea al final del CSV sin borrar las anteriores.
        "$dado1,$dado2,$suma" >> tiradas.csv
    }

    Write-Output "$Tiradas tiradas generadas y guardadas en tiradas.csv"
}

# ─── Ayuda ──────────────────────────────────────────────────────────────────
function Show-Help {
    Write-Output "Uso del script dados.ps1:"
    Write-Output "  .\dados.ps1 <número_de_tiradas>"
    Write-Output "  .\dados.ps1 100"
    Write-Output "  .\dados.ps1        (modo interactivo)"
    Write-Output "  .\dados.ps1 help   (muestra esta ayuda)"
}

# ─── Lógica principal ────────────────────────────────────────────────────────
# $args.Length es el número de argumentos recibidos.
# Según el valor (o ausencia) del primer argumento, tomamos una rama diferente.

[int]$Tiradas = 0

if ($args.Length -eq 0) {

    # Sin argumentos: preguntamos al usuario cuántas tiradas quiere.
    $Tiradas = Read-Host "¿Cuántas tiradas quieres hacer?"
    Tirar_Dados($Tiradas)

} elseif ($args[0] -eq "help") {

    Show-Help

} else {

    # Si se pasa un número directamente como primer argumento lo usamos.
    $Tiradas = [int]$args[0]
    Tirar_Dados($Tiradas)
}
