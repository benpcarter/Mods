# Fix-BnC-Saves: moves Stardew saves and settings over to the renamed BnC- mods.
# The BnC mods (made by Ben and Claude) were renamed from "benpc.<Name>" IDs to "BnC-<Name>". Saves remember those IDs
# (Four Corners Farm, Aurora wine, Robin's helper items, planted trees, ...), so this swaps the old IDs for the new
# ones. Safe to run more than once: anything already fixed is left alone.
#
# What it does, with the game closed:
#  1. Checks the renamed mods are in your Mods folder (pull branch 1.16.15 in GitHub Desktop first).
#  2. Moves your own settings files out of the old mod folders into the renamed ones, then removes the old folders.
#  3. Swaps old IDs in other mods' settings and data files in the Mods folder (e.g. Data Layers, Better Crafting).
#  4. For every save that mentions an old ID: backs it up to Saves-backup-BnC, swaps the IDs, and checks the result.

param([switch]$NoPause)
$ErrorActionPreference = 'Stop'

# Old -> new, most specific first (the same list the mods were renamed with).
$Pairs = @(
    @('benpc.ImmersiveMultiFarm.Code', 'BnC-ImmersiveMultiFarmCode'),
    @('benpc_MultiFarmWestCave', 'BnC-ImmersiveMultiFarm_WestCaveQuestion'),
    @('benpc_MultiFarmCave', 'BnC-ImmersiveMultiFarm_Cave'),
    @('benpc.BeachCart', 'BnC-IntegratedMinecartsCompanion_Beach'),
    @('benpc.DynamicReflectionsMultiplayerFix', 'BnC-DynamicReflectionsCompanion'),
    @('benpc.SprinklerActivationLimit', 'BnC-ActivateSprinklersCompanion'),
    @('benpc.DestroyablePaintedBushes', 'BnC-DestroyableBushesCompanion'),
    @('benpc.ForageFantasyAutomateFix', 'BnC-ForageFantasyCompanion'),
    @('benpc.IF2RGreenhouseEverywhere', 'BnC-ImmersiveFarm2RCompanion'),
    @('benpc.StardewFixesCompanion', 'BnC-StardewFixes'),
    @('benpc.StardewTimeCompanion', 'BnC-ItsStardewTimeCompanion'),
    @('benpc.LineSprinklersRevert', 'BnC-LineSprinklersReduxCompanion'),
    @('benpc.UIInfoSuiteCompanion', 'BnC-UIInfoSuiteCompanion'),
    @('benpc.ElleHorsesCompanion', 'BnC-EllesCuterHorsesCompanion'),
    @('benpc.RobinsLittleHelpers', 'BnC-RobinsLittleHelpers'),
    @('benpc.SwordHayFromScythe', 'BnC-HarvestWithScytheCompanion'),
    @('benpc.ImmersiveMultiFarm', 'BnC-ImmersiveMultiFarm'),
    @('benpc.AutomateCompanion', 'BnC-AutomateCompanion'),
    @('benpc.MultiFarmTestKit', 'BnC-MultiFarmTestKit'),
    @('benpc.CabinMailboxFix', 'BnC-CabinMailboxIconFix'),
    @('benpc.BrighterPiglets', 'BnC-EllesCuterBarnAnimalsCompanion'),
    @('benpc.PrismaticOneHit', 'BnC-PrismaticToolsCCompanion'),
    @('benpc.ToolSwingHelper', 'BnC-ToolSwingHelper'),
    @('benpc.MoreDataLayers', 'BnC-DataLayersCompanion'),
    @('benpc.TestingToggler', 'BnC-TestingToggler'),
    @('benpc.DeadCropFiber', 'BnC-DeadCropFiber'),
    @('benpc.ExtraFarmland', 'BnC-ExtraFarmland'),
    @('benpc.SVERealTrees', 'BnC-RealTrees'),
    @('benpc.AuroraWine', 'BnC-AuroraWine'),
    @('benpc.BaitSaver', 'BnC-BaitSaver'),
    @('benpc.ClearView', 'BnC-ClearView'),
    @('benpc.NoHomo', 'BnC-NoHomo')
)

# Old mod folder -> renamed folder (inside Mods).
$Folders = @(
    @('SprinklerActivationLimit', 'BnC-ActivateSprinklersCompanion'),
    @('AuroraWine', 'BnC-AuroraWine'),
    @('AutomateCompanion', 'BnC-AutomateCompanion'),
    @('BaitSaver', 'BnC-BaitSaver'),
    @('CabinMailboxFix', 'BnC-CabinMailboxIconFix'),
    @('ClearView', 'BnC-ClearView'),
    @('MoreDataLayers', 'BnC-DataLayersCompanion'),
    @('DeadCropFiber', 'BnC-DeadCropFiber'),
    @('DestroyablePaintedBushes', 'BnC-DestroyableBushesCompanion'),
    @('DynamicReflectionsMultiplayerFix', 'BnC-DynamicReflectionsCompanion'),
    @('[CP] Claud''s Brighter Piglets for Elle', 'BnC-EllesCuterBarnAnimalsCompanion'),
    @('ElleHorsesCompanion', 'BnC-EllesCuterHorsesCompanion'),
    @('ExtraFarmland', 'BnC-ExtraFarmland'),
    @('ForageFantasyAutomateFix', 'BnC-ForageFantasyCompanion'),
    @('SwordHayFromScythe', 'BnC-HarvestWithScytheCompanion'),
    @('[CP] IF2R Greenhouse Everywhere', 'BnC-ImmersiveFarm2RCompanion'),
    @('Immersive Multi Farm\[CP] Immersive Multi Farm', 'BnC-ImmersiveMultiFarm\BnC-ImmersiveMultiFarm'),
    @('Immersive Multi Farm\[SMAPI] Immersive Multi Farm', 'BnC-ImmersiveMultiFarm\BnC-ImmersiveMultiFarmCode'),
    @('[CP] Beach Cart', 'BnC-IntegratedMinecartsCompanion'),
    @('StardewTimeCompanion', 'BnC-ItsStardewTimeCompanion'),
    @('[CP] Line Sprinklers Redux Companion', 'BnC-LineSprinklersReduxCompanion'),
    @('MultiFarmTestKit', 'BnC-MultiFarmTestKit'),
    @('NoHomo', 'BnC-NoHomo'),
    @('PrismaticOneHit', 'BnC-PrismaticToolsCCompanion'),
    @('SVERealTrees', 'BnC-RealTrees'),
    @('RobinsLittleHelpers', 'BnC-RobinsLittleHelpers'),
    @('StardewFixesCompanion', 'BnC-StardewFixes'),
    @('TestingToggler', 'BnC-TestingToggler'),
    @('ToolSwingHelper', 'BnC-ToolSwingHelper'),
    @('UIInfoSuiteCompanion', 'BnC-UIInfoSuiteCompanion')
)

function Say($text, $color = 'Gray') { Write-Host $text -ForegroundColor $color }
function Stop-Here($text) { Say ''; Say $text 'Red'; Say ''; if (-not $NoPause) { Read-Host 'Press Enter to close' }; exit 1 }

function Test-HasOldId([string]$text) {
    foreach ($p in $Pairs) { if ($text.Contains($p[0])) { return $true } }
    return $false
}

function Convert-Text([string]$text) {
    foreach ($p in $Pairs) { $text = $text.Replace($p[0], $p[1]) }
    return $text
}

# Read and write keeping the file's encoding (UTF-8, with or without BOM).
function Read-File($path) {
    $bytes = [IO.File]::ReadAllBytes($path)
    $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
    $text = (New-Object Text.UTF8Encoding($false)).GetString($bytes, $(if ($bom) { 3 } else { 0 }), $bytes.Length - $(if ($bom) { 3 } else { 0 }))
    return @{ Text = $text; Bom = $bom }
}
function Write-File($path, $text, $bom) {
    [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding($bom)))
}

Say ''
Say 'BnC save fixer' 'Cyan'
Say 'Moves your saves and settings over to the renamed BnC mods.'
Say ''

# ---- 1. game closed, mods updated ----
if (Get-Process -Name 'StardewModdingAPI', 'Stardew Valley', 'StardewValley' -ErrorAction SilentlyContinue) {
    Stop-Here 'Stardew Valley is running. Close the game, then run this again.'
}

$modsCandidates = @(
    (Join-Path $PSScriptRoot '..'),
    'C:\Program Files (x86)\Steam\steamapps\common\Stardew Valley\Mods',
    'C:\Program Files\Steam\steamapps\common\Stardew Valley\Mods',
    'D:\SteamLibrary\steamapps\common\Stardew Valley\Mods',
    'E:\SteamLibrary\steamapps\common\Stardew Valley\Mods'
)
$Mods = $null
foreach ($c in $modsCandidates) {
    if ($c -and (Test-Path (Join-Path $c 'BnC-ExtraFarmland\manifest.json'))) { $Mods = (Resolve-Path $c).Path; break }
}
if (-not $Mods) {
    Stop-Here "Couldn't find the renamed BnC mods in your Mods folder. Pull branch 1.16.15 in GitHub Desktop first (with the game closed), then run this again."
}
Say "Mods folder: $Mods"

foreach ($f in $Folders) {
    $old = Join-Path $Mods $f[0]
    if (Test-Path (Join-Path $old 'manifest.json')) {
        Stop-Here "The old mod folder '$($f[0])' is still there with its mod in it, so the latest mods aren't pulled yet. Pull branch 1.16.15 in GitHub Desktop first, then run this again."
    }
}

# ---- 2. settings left behind in old mod folders ----
$moved = 0; $removed = 0
foreach ($f in $Folders) {
    $old = Join-Path $Mods $f[0]
    $new = Join-Path $Mods $f[1]
    if (-not (Test-Path $old)) { continue }
    foreach ($file in Get-ChildItem $old -Recurse -File) {
        $rel = $file.FullName.Substring($old.Length).TrimStart('\')
        $dest = Join-Path $new $rel
        if (-not (Test-Path $dest)) {
            New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
            Move-Item -LiteralPath $file.FullName -Destination $dest
            Say "  kept your $rel for $($f[1])"
            $moved++
        }
    }
    Remove-Item -LiteralPath $old -Recurse -Force
    $removed++
}
$oldParent = Join-Path $Mods 'Immersive Multi Farm'
if ((Test-Path $oldParent) -and -not (Get-ChildItem $oldParent -Recurse -File)) { Remove-Item -LiteralPath $oldParent -Recurse -Force; $removed++ }
Say "Old mod folders tidied: $removed removed, $moved settings files kept." 'Green'

# ---- 3. other mods' settings and data in the Mods folder ----
$fixedFiles = 0
foreach ($file in Get-ChildItem $Mods -Recurse -File -Include *.json, *.txt -ErrorAction SilentlyContinue) {
    if ($file.FullName -match '\\\.git\\') { continue }
    $f = Read-File $file.FullName
    if (Test-HasOldId $f.Text) {
        Write-File $file.FullName (Convert-Text $f.Text) $f.Bom
        Say "  updated $($file.FullName.Substring($Mods.Length + 1))"
        $fixedFiles++
    }
}
Say "Other mods' files updated: $fixedFiles." 'Green'

# ---- 4. saves ----
$savesRoot = Join-Path $env:APPDATA 'StardewValley\Saves'
$backupRoot = Join-Path $env:APPDATA 'StardewValley\Saves-backup-BnC'
if (-not (Test-Path $savesRoot)) { Stop-Here "Couldn't find your saves at $savesRoot." }

$stamp = Get-Date -Format 'yyyy-MM-dd_HHmmss'
$problems = 0; $fixedSaves = 0
foreach ($save in Get-ChildItem $savesRoot -Directory) {
    $files = Get-ChildItem $save.FullName -Recurse -File
    $needs = $files | Where-Object { Test-HasOldId (Read-File $_.FullName).Text }
    if (-not $needs) { Say "  $($save.Name): nothing to change"; continue }

    $backup = Join-Path $backupRoot "$($save.Name)_$stamp"
    New-Item -ItemType Directory -Force $backupRoot | Out-Null
    Copy-Item -LiteralPath $save.FullName -Destination $backup -Recurse
    Say "  $($save.Name): backed up to $backup"

    foreach ($file in $needs) {
        $f = Read-File $file.FullName
        $newText = Convert-Text $f.Text
        Write-File $file.FullName $newText $f.Bom
        # check: no old IDs left, and the XML save still reads as a whole save
        $check = (Read-File $file.FullName).Text
        $ok = -not (Test-HasOldId $check)
        if ($ok -and $check.TrimStart().StartsWith('<?xml')) {
            try { [void]([xml]$check) } catch { $ok = $false }
        }
        if ($ok) { Say "     fixed $($file.Name)" 'Green' }
        else {
            Say "     problem with $($file.Name); putting the backup back" 'Red'
            Copy-Item -LiteralPath (Join-Path $backup $file.FullName.Substring($save.FullName.Length + 1)) -Destination $file.FullName -Force
            $problems++
        }
    }
    $fixedSaves++
}

Say ''
if ($problems) {
    Say "Done, but $problems file(s) couldn't be fixed and were put back as they were. Send Ben a screenshot of this window." 'Yellow'
} else {
    Say "All done. $fixedSaves save(s) fixed. Backups are in $backupRoot (you can delete them once the game loads fine)." 'Green'
}
Say ''
if (-not $NoPause) { Read-Host 'Press Enter to close' }
