param([string]$Base, [string]$RemoteUrl, [string]$Name, [string]$Mail)
$ErrorActionPreference = 'Continue'
$git = 'C:\Program Files\Git\cmd\git.exe'
$env:GIT_MERGE_AUTOEDIT = 'no'
$env:GIT_PAGER = 'cat'
$env:GIT_EDITOR = 'true'
$utf8 = New-Object System.Text.UTF8Encoding($false)

if (Test-Path $Base) { Remove-Item -Recurse -Force $Base }
New-Item -ItemType Directory -Force "$Base\evidencias" | Out-Null
$script:log = $null

function Set-Log($name) { $script:log = "$Base\evidencias\$name"; [IO.File]::WriteAllText($script:log, '', $utf8) }
function Add-Log($text) { [IO.File]::AppendAllText($script:log, $text + "`n", $utf8) }
function Write-Note($text) { Add-Log ""; Add-Log "# ---- $text ----" }
function Invoke-G {
    $a = $args
    $shown = $a | ForEach-Object { if ("$_" -match ' ') { '"' + $_ + '"' } else { $_ } }
    Add-Log ("$ (" + (Split-Path -Leaf (Get-Location)) + ") git " + ($shown -join ' '))
    $out = & $git @a 2>&1 | ForEach-Object { "$_" }
    if ($out) { Add-Log (($out -join "`n")) }
}
function Save-File($path, $text) {
    $dir = Split-Path -Parent $path
    if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }
    $full = Join-Path (Get-Location) $path
    $t = $text.Replace("`r`n", "`n"); if (-not $t.EndsWith("`n")) { $t += "`n" }
    [IO.File]::WriteAllText($full, $t, $utf8)
    Add-Log "$ (editor) guardar $path"
}
function Add-ToFile($path, $text) {
    $full = Join-Path (Get-Location) $path
    $t = $text.Replace("`r`n", "`n"); if (-not $t.EndsWith("`n")) { $t += "`n" }
    [IO.File]::AppendAllText($full, $t, $utf8)
    Add-Log "$ (editor) anadir contenido a $path"
}
function Show-File($path) {
    Add-Log "$ cat $path"
    Add-Log ([IO.File]::ReadAllText((Join-Path (Get-Location) $path), $utf8).TrimEnd())
}
function Set-Ident($name, $mail) {
    & $git config user.name $name; & $git config user.email $mail; & $git config core.autocrlf false
}

# =====================================================================
# PARTE 1 - EL MULTIVERSO INDIVIDUAL
# =====================================================================
Set-Location $Base
Set-Log 'parte1_multiverso_individual.txt'

Write-Note 'MISION 0 - La linea temporal original'
New-Item -ItemType Directory marvel-multiverso | Out-Null
Add-Log '$ mkdir marvel-multiverso; cd marvel-multiverso'
Set-Location marvel-multiverso
Invoke-G init -b main
Set-Ident $Name $Mail
Save-File 'README.md' @"
# MARVEL: EL MULTIVERSO

## Tierra-616

Linea temporal principal.
Thanos amenaza con eliminar la mitad de la vida del universo.
Los Vengadores deben reunirse.

## Estado

Las Gemas del Infinito estan dispersas.
"@
Save-File 'personajes/vengadores.txt' @"
VENGADORES ORIGINALES

- Iron Man
- Capitan America
- Thor
- Hulk
- Viuda Negra
- Ojo de Halcon
"@
Invoke-G add .
Invoke-G commit -m 'Inicio de la linea temporal Tierra-616'
Invoke-G status
Invoke-G log --oneline
Invoke-G branch

Write-Note 'MISION 1 - El universo de Iron Man'
Invoke-G switch -c universo-ironman
Invoke-G branch
Add-ToFile 'personajes/vengadores.txt' @"

UNIVERSO IRON MAN

Tony Stark ha creado la armadura Mark 85.
Nuevo reactor con nanotecnologia avanzada.
Nueva arma experimental contra Thanos.
"@
Invoke-G add .
Invoke-G commit -m 'Iron Man desarrolla Mark 85'
Invoke-G switch main
Write-Note 'Investigacion 1a: contenido de vengadores.txt en main'
Show-File 'personajes/vengadores.txt'
Invoke-G switch universo-ironman
Write-Note 'Investigacion 1b: contenido de vengadores.txt en universo-ironman'
Show-File 'personajes/vengadores.txt'

Write-Note 'MISION 2 - El universo del Capitan America'
Invoke-G switch main
Invoke-G switch -c universo-capitan
Save-File 'personajes/capitan.txt' @"
CAPITAN AMERICA

Nombre: Steve Rogers
Arma: Escudo de vibranium
Mision: Reunir a los Vengadores

Steve Rogers organiza la resistencia contra Thanos.
"@
Invoke-G add .
Invoke-G commit -m 'Capitan America organiza la resistencia'
Invoke-G branch
Invoke-G log --oneline --all --graph --decorate

Write-Note 'MISION 3 - El universo de Thor'
Invoke-G switch main
Invoke-G switch -c universo-thor
Save-File 'personajes/thor.txt' @"
THOR

Nombre: Thor Odinson
Origen: Asgard
Arma: Stormbreaker, el nuevo martillo-hacha forjado en Nidavellir.
"@
Invoke-G add personajes/thor.txt
Invoke-G commit -m 'Thor llega con Stormbreaker'
Add-ToFile 'personajes/thor.txt' @"

NUEVA HABILIDAD CONTRA THANOS
Stormbreaker le permite invocar el Bifrost y canalizar rayos
con la fuerza suficiente para atravesar el guantelete de Thanos.
"@
Invoke-G add personajes/thor.txt
Invoke-G commit -m 'Thor obtiene una nueva habilidad contra Thanos'
Invoke-G branch
Invoke-G log --oneline --all --graph --decorate

Write-Note 'MISION 4 - Doctor Strange reune las realidades'
Invoke-G switch main
Invoke-G merge universo-capitan
Invoke-G merge universo-thor
Invoke-G merge universo-ironman
Add-Log '$ ls personajes'
Add-Log ((Get-ChildItem personajes -Name) -join "`n")
Show-File 'personajes/vengadores.txt'
Invoke-G log --oneline --all --graph --decorate
Invoke-G status
Invoke-G branch

# =====================================================================
# PARTE 2 - LA BATALLA FINAL DE ENDGAME (simulacion de 2 alumnos)
# =====================================================================
$eq = "$Base\equipo"
New-Item -ItemType Directory -Force "$eq\alumnoA", "$eq\alumnoB" | Out-Null
$remote = $RemoteUrl
$A = "$eq\alumnoA\avengers-endgame-equipo"

Set-Log 'parte2_endgame_equipo.txt'
Write-Note 'MISION 5 - El cuartel general (ALUMNO A)'
Add-Log "# Repositorio remoto en GitHub: $remote"
New-Item -ItemType Directory $A | Out-Null
Set-Location $A
Invoke-G init -b main
Set-Ident $Name $Mail
Save-File 'README.md' @"
# AVENGERS ENDGAME

## Operacion: Salvar el universo

Thanos ya tiene las Gemas del Infinito y ha eliminado a la mitad de la vida del universo.
Los Vengadores supervivientes deben revertir el chasquido.

## Misiones

- Preparar el cuartel general
- Reclutar refuerzos
- Recuperar las gemas
- Derrotar a Thanos
"@
Invoke-G add .
Invoke-G commit -m 'Creacion del cuartel de los Vengadores'
Invoke-G remote add origin $remote
Invoke-G remote -v
Invoke-G push -u origin main

Write-Note 'MISION 6 - Doctor Strange abre un portal (ALUMNO B)'
Set-Location "$eq\alumnoB"
Invoke-G clone -c core.autocrlf=false $remote
Set-Location "$eq\alumnoB\avengers-endgame-equipo"
$B = Get-Location
Set-Ident 'Alumno B (Thor)' 'alumnoB@ejemplo.local'
Invoke-G branch
Invoke-G status
Invoke-G switch -c portal-strange
Save-File 'misiones/portales.txt' @"
MISION: ABRIR LOS PORTALES

Responsable: Doctor Strange

Portales abiertos desde:
- Wakanda
- Asgard
- Titan
- Nueva York

Los ejercitos aliados se preparan para la batalla.

Estado: Refuerzos preparados
"@
Invoke-G add .
Invoke-G commit -m 'Doctor Strange abre portales'
Invoke-G push -u origin portal-strange
Write-Note 'Checkpoint 3: ramas en el remoto'
Invoke-G ls-remote --heads origin

Write-Note 'MISION 7 - Tony Stark recibe los refuerzos (ALUMNO A)'
Set-Location $A
Invoke-G fetch origin
Invoke-G branch -a
Invoke-G log --oneline --all --graph
Invoke-G switch main
Invoke-G merge origin/portal-strange
Add-Log '$ ls misiones'
Add-Log ((Get-ChildItem misiones -Name) -join "`n")
Invoke-G push origin main
Write-Note 'MISION 7 - Sincronizacion (ALUMNO B)'
Set-Location $B
Invoke-G switch main
Invoke-G pull origin main
Show-File 'misiones/portales.txt'

Write-Note 'MISION 8 - Dos heroes, dos misiones simultaneas'
Write-Note 'ALUMNO A: rama armadura-final'
Set-Location $A
Invoke-G switch -c armadura-final
Save-File 'misiones/armadura.txt' @"
MISION: ARMADURA FINAL

Responsable: Iron Man (Tony Stark)

Funcionamiento de la Mark 85:
- Nanotecnologia: la armadura se despliega desde el reactor del pecho.
- Reactor Arc de nueva generacion: energia casi ilimitada.
- Armas adaptativas: canones, escudos y cuchillas de energia formados al instante.
- Guantelete propio capaz de soportar la energia de las Gemas del Infinito.

Estado: Armadura lista para la batalla
"@
Invoke-G add .
Invoke-G commit -m 'Iron Man prepara la armadura final Mark 85'
Invoke-G push -u origin armadura-final
Write-Note 'ALUMNO B: rama stormbreaker'
Set-Location $B
Invoke-G switch -c stormbreaker
Save-File 'misiones/stormbreaker.txt' @"
MISION: STORMBREAKER

Responsable: Thor

Uso de Stormbreaker en la batalla:
- Invocar el Bifrost para traer refuerzos desde Asgard y Wakanda.
- Canalizar rayos contra la armada de Thanos.
- Combatir cuerpo a cuerpo junto al Capitan America (que tambien puede empunar el Mjolnir).

Estado: Dios del Trueno preparado
"@
Invoke-G add .
Invoke-G commit -m 'Thor prepara Stormbreaker para la batalla'
Invoke-G push -u origin stormbreaker
Write-Note 'ALUMNO A: integra ambas ramas en main y publica'
Set-Location $A
Invoke-G fetch origin
Invoke-G branch -a
Invoke-G switch main
Invoke-G merge armadura-final
Invoke-G merge origin/stormbreaker
Invoke-G push origin main
Write-Note 'ALUMNO B: descarga el main actualizado'
Set-Location $B
Invoke-G switch main
Invoke-G pull origin main
Add-Log '$ ls misiones'
Add-Log ((Get-ChildItem misiones -Name) -join "`n")
Invoke-G log --oneline --all --graph --decorate

# =====================================================================
# PARTE 3 - CONFLICTO
# =====================================================================
Set-Log 'parte3_conflicto.txt'
Write-Note 'PREPARACION (ALUMNO A)'
Set-Location $A
Invoke-G switch main
Save-File 'final.txt' @"
FINAL DE ENDGAME

Villano: Thanos
Resultado: Batalla pendiente
Destino de Iron Man: Desconocido
Destino del universo: Incierto
"@
Invoke-G add final.txt
Invoke-G commit -m 'Se prepara el final de Endgame'
Invoke-G push origin main
Write-Note 'PREPARACION (ALUMNO B)'
Set-Location $B
Invoke-G pull origin main

Write-Note 'MISION 9 - ALUMNO A: final-ironman'
Set-Location $A
Invoke-G switch -c final-ironman
$t = [IO.File]::ReadAllText("$A\final.txt", $utf8).Replace('Resultado: Batalla pendiente', 'Resultado: Iron Man derrota a Thanos')
Save-File 'final.txt' $t
Invoke-G add final.txt
Invoke-G commit -m 'Iron Man define el final'

Write-Note 'MISION 9 - ALUMNO B: final-capitan'
Set-Location $B
Invoke-G switch -c final-capitan
$t = [IO.File]::ReadAllText("$B\final.txt", $utf8).Replace('Resultado: Batalla pendiente', 'Resultado: Capitan America derrota a Thanos')
Save-File 'final.txt' $t
Invoke-G add final.txt
Invoke-G commit -m 'Capitan America define el final'
Invoke-G push -u origin final-capitan

Write-Note 'MISION 9 - ALUMNO A: integra ambos finales'
Set-Location $A
Invoke-G switch main
Invoke-G merge final-ironman
Invoke-G fetch origin
Invoke-G merge origin/final-capitan
Invoke-G status
Write-Note 'Archivo con marcadores de conflicto'
Show-File 'final.txt'

Write-Note 'RESOLUCION DEL CONFLICTO'
Save-File 'final.txt' @"
FINAL DE ENDGAME

Villano: Thanos
Resultado: Los Vengadores derrotan juntos a Thanos
Destino de Iron Man: Desconocido
Destino del universo: Incierto
"@
Show-File 'final.txt'
Invoke-G add final.txt
Invoke-G commit -m 'Resolucion del conflicto del multiverso'
Invoke-G push origin main
Write-Note 'ALUMNO B sincroniza'
Set-Location $B
Invoke-G switch main
Invoke-G pull origin main
Show-File 'final.txt'
Write-Note 'CHECKPOINT 4 - historial final (ALUMNO A)'
Set-Location $A
Add-Log '$ ls -R'
Add-Log ((Get-ChildItem -Recurse -File -Name | Where-Object { $_ -notlike '.git*' }) -join "`n")
Invoke-G log --oneline --all --graph --decorate
Invoke-G status
Set-Location $Base
'OK'
