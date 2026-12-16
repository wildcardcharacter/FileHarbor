Add-Type -AssemblyName System.Windows.Forms

$projectRoot = Split-Path -Parent $PSScriptRoot
$launcherPath = Join-Path $PSScriptRoot "FileHarbor starten.bat"
$iconPath = Join-Path $projectRoot "assets\FileHarbor.ico"
$desktopPath = [Environment]::GetFolderPath("DesktopDirectory")

if (-not (Test-Path -LiteralPath $launcherPath -PathType Leaf)) {
    [void][System.Windows.Forms.MessageBox]::Show(
        "Der FileHarbor-Starter wurde nicht gefunden:`r`n$launcherPath",
        "FileHarbor-Verknüpfung","OK","Error")
    exit 1
}
if (-not (Test-Path -LiteralPath $iconPath -PathType Leaf)) {
    [void][System.Windows.Forms.MessageBox]::Show(
        "Das FileHarbor-Icon wurde nicht gefunden:`r`n$iconPath",
        "FileHarbor-Verknüpfung","OK","Error")
    exit 1
}

try {
    $shell = New-Object -ComObject WScript.Shell
    $shortcutPath = Join-Path $desktopPath "FileHarbor.lnk"
    $index = 2

    # Reuse an existing FileHarbor shortcut; avoid replacing an unrelated desktop item.
    while (Test-Path -LiteralPath $shortcutPath -PathType Leaf) {
        $existingShortcut = $shell.CreateShortcut($shortcutPath)
        $existingTarget = [string]$existingShortcut.TargetPath
        [void][Runtime.InteropServices.Marshal]::ReleaseComObject($existingShortcut)
        if ($existingTarget -ieq $launcherPath) { break }
        $shortcutPath = Join-Path $desktopPath ("FileHarbor ({0}).lnk" -f $index)
        $index++
    }

    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = $launcherPath
    $shortcut.WorkingDirectory = $projectRoot
    $shortcut.IconLocation = "$iconPath,0"
    $shortcut.Description = "FileHarbor – Simple. Safe. Reliable."
    $shortcut.WindowStyle = 7
    $shortcut.Save()
    [void][Runtime.InteropServices.Marshal]::ReleaseComObject($shortcut)
    [void][Runtime.InteropServices.Marshal]::ReleaseComObject($shell)

    [void][System.Windows.Forms.MessageBox]::Show(
        "Die FileHarbor-Verknüpfung mit Icon wurde auf dem Desktop erstellt:`r`n$shortcutPath",
        "FileHarbor-Verknüpfung erstellt","OK","Information")
} catch {
    [void][System.Windows.Forms.MessageBox]::Show(
        "Die Verknüpfung konnte nicht erstellt werden:`r`n$($_.Exception.Message)",
        "FileHarbor-Verknüpfung","OK","Error")
    exit 1
}
