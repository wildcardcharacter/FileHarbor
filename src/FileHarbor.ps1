# FileHarbor v1.6
# Robocopy wird ueber einen WinForms-Timer abgefragt.
# Dadurch werden keine PowerShell-Scriptblocks in einem fremden Thread ausgefuehrt.
# Robocopy-Codes 0-7 = Erfolg, ab 8 = Fehler.
# Keine automatische Loeschung: /MIR und /PURGE sind nicht enthalten.

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

# Default source folders are resolved for the current Windows user.
# Replace the destination placeholders with your own NAS or external-drive paths.
$documentsFolder = [Environment]::GetFolderPath("MyDocuments")
$picturesFolder = [Environment]::GetFolderPath("MyPictures")

$profiles = [ordered]@{
    "Dokumente" = @{
        Source = $documentsFolder
        Destination = "\\NAS\Freigabe\Sicherung\Dokumente"
    }
    "Fotos" = @{
        Source = $picturesFolder
        Destination = "\\NAS\Freigabe\Sicherung\Fotos"
    }
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$logDir = Join-Path $scriptDir "Protokolle"
New-Item -ItemType Directory -Path $logDir -Force | Out-Null

$form = New-Object System.Windows.Forms.Form
$form.Text = "FileHarbor"
$form.StartPosition = "CenterScreen"
$form.ClientSize = New-Object System.Drawing.Size(1080, 820)
$form.MinimumSize = New-Object System.Drawing.Size(900, 700)
$form.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::Dpi
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$form.BackColor = [System.Drawing.Color]::FromArgb(245,247,250)

$root = New-Object System.Windows.Forms.TableLayoutPanel
$root.Dock = "Fill"
$root.Padding = New-Object System.Windows.Forms.Padding(22,16,22,14)
$root.ColumnCount = 1
$root.RowCount = 9
$root.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100)))
$heights = @(62,62,74,74,58,34,28)
foreach ($h in $heights) {
    $root.RowStyles.Add((New-Object System.Windows.Forms.RowStyle([System.Windows.Forms.SizeType]::Absolute,$h)))
}
$root.RowStyles.Add((New-Object System.Windows.Forms.RowStyle([System.Windows.Forms.SizeType]::Percent,100)))
$root.RowStyles.Add((New-Object System.Windows.Forms.RowStyle([System.Windows.Forms.SizeType]::Absolute,42)))
$form.Controls.Add($root)

$header = New-Object System.Windows.Forms.Panel
$header.Dock = "Fill"
$root.Controls.Add($header,0,0)
$title = New-Object System.Windows.Forms.Label
$title.Text = "FileHarbor"
$title.Font = New-Object System.Drawing.Font("Segoe UI",19,[System.Drawing.FontStyle]::Bold)
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(0,0)
$header.Controls.Add($title)
$subtitle = New-Object System.Windows.Forms.Label
$subtitle.Text = "Dokumente und Fotos sicher auf dem FritzNAS speichern"
$subtitle.ForeColor = [System.Drawing.Color]::DimGray
$subtitle.AutoSize = $true
$subtitle.Location = New-Object System.Drawing.Point(2,38)
$header.Controls.Add($subtitle)

$profilePanel = New-Object System.Windows.Forms.TableLayoutPanel
$profilePanel.Dock = "Fill"
$profilePanel.ColumnCount = 2
$profilePanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,150)))
$profilePanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100)))
$root.Controls.Add($profilePanel,0,1)
$profileLabel = New-Object System.Windows.Forms.Label
$profileLabel.Text = "Sicherungsprofil"
$profileLabel.Dock = "Fill"
$profileLabel.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
$profilePanel.Controls.Add($profileLabel,0,0)
$profileBox = New-Object System.Windows.Forms.ComboBox
$profileBox.Dock = "Fill"
$profileBox.DropDownStyle = "DropDownList"
$profileBox.Font = New-Object System.Drawing.Font("Segoe UI",10)
[void]$profileBox.Items.AddRange([string[]]@($profiles.Keys))
$profileBox.SelectedIndex = 0
$profilePanel.Controls.Add($profileBox,1,0)

function New-PathPanel([string]$caption, [string]$buttonText) {
    $panel = New-Object System.Windows.Forms.TableLayoutPanel
    $panel.Dock = "Fill"
    $panel.ColumnCount = 2
    $panel.RowCount = 2
    $panel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100)))
    $panel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,112)))
    $panel.RowStyles.Add((New-Object System.Windows.Forms.RowStyle([System.Windows.Forms.SizeType]::Absolute,24)))
    $panel.RowStyles.Add((New-Object System.Windows.Forms.RowStyle([System.Windows.Forms.SizeType]::Percent,100)))

    $label = New-Object System.Windows.Forms.Label
    $label.Text = $caption
    $label.Dock = "Fill"
    $label.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $label.Font = New-Object System.Drawing.Font("Segoe UI",9,[System.Drawing.FontStyle]::Bold)
    $panel.Controls.Add($label,0,0)
    $panel.SetColumnSpan($label,2)

    $textbox = New-Object System.Windows.Forms.TextBox
    $textbox.Dock = "Fill"
    $textbox.ReadOnly = $false
    $textbox.Font = New-Object System.Drawing.Font("Consolas",9)
    $textbox.Margin = New-Object System.Windows.Forms.Padding(0,2,8,4)
    $panel.Controls.Add($textbox,0,1)

    $browseButton = New-Object System.Windows.Forms.Button
    $browseButton.Text = $buttonText
    $browseButton.Dock = "Fill"
    $browseButton.Margin = New-Object System.Windows.Forms.Padding(0,1,0,3)
    $panel.Controls.Add($browseButton,1,1)

    return @{Panel=$panel;TextBox=$textbox;BrowseButton=$browseButton}
}

$sourceUi = New-PathPanel "Quellordner" "Durchsuchen..."
$root.Controls.Add($sourceUi.Panel,0,2)
$destUi = New-PathPanel "Zielordner" "Durchsuchen..."
$root.Controls.Add($destUi.Panel,0,3)

function Select-Folder([System.Windows.Forms.TextBox]$targetBox, [string]$description) {
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $dialog.Description = $description
    $dialog.ShowNewFolderButton = $true
    if ($targetBox.Text -and (Test-Path -LiteralPath $targetBox.Text -PathType Container)) {
        $dialog.SelectedPath = $targetBox.Text
    }
    if ($dialog.ShowDialog($form) -eq [System.Windows.Forms.DialogResult]::OK) {
        $targetBox.Text = $dialog.SelectedPath
    }
    $dialog.Dispose()
}

$sourceUi.BrowseButton.Add_Click({
    Select-Folder $sourceUi.TextBox "Bitte den Quellordner auswählen."
})
$destUi.BrowseButton.Add_Click({
    Select-Folder $destUi.TextBox "Bitte den Zielordner auswählen. Auch Netzwerkordner (UNC) sind möglich."
})

$actionPanel = New-Object System.Windows.Forms.TableLayoutPanel
$actionPanel.Dock = "Fill"
$actionPanel.ColumnCount = 2
$actionPanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,205)))
$actionPanel.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100)))
$root.Controls.Add($actionPanel,0,4)
$startButton = New-Object System.Windows.Forms.Button
$startButton.Text = "Sicherung starten"
$startButton.Dock = "Fill"
$startButton.Margin = New-Object System.Windows.Forms.Padding(0,4,12,4)
$startButton.BackColor = [System.Drawing.Color]::FromArgb(35,115,190)
$startButton.ForeColor = [System.Drawing.Color]::White
$startButton.FlatStyle = "Flat"
$startButton.FlatAppearance.BorderSize = 0
$startButton.Font = New-Object System.Drawing.Font("Segoe UI",10,[System.Drawing.FontStyle]::Bold)
$actionPanel.Controls.Add($startButton,0,0)
$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "Bereit"
$statusLabel.Dock = "Fill"
$statusLabel.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
$actionPanel.Controls.Add($statusLabel,1,0)

$progress = New-Object System.Windows.Forms.ProgressBar
$progress.Dock = "Fill"
$progress.Style = "Marquee"
$progress.MarqueeAnimationSpeed = 0
$root.Controls.Add($progress,0,5)
$logTitle = New-Object System.Windows.Forms.Label
$logTitle.Text = "Dateiaktivität: neu kopiert 0 | aktualisiert 0"
$logTitle.Dock = "Fill"
$logTitle.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
$logTitle.Font = New-Object System.Drawing.Font("Segoe UI",9,[System.Drawing.FontStyle]::Bold)
$root.Controls.Add($logTitle,0,6)

$activitySplit = New-Object System.Windows.Forms.SplitContainer
$activitySplit.Dock = "Fill"
$activitySplit.Orientation = [System.Windows.Forms.Orientation]::Horizontal
$activitySplit.SplitterDistance = 250
$activitySplit.Panel1MinSize = 100
$activitySplit.Panel2MinSize = 100
$activitySplit.Margin = New-Object System.Windows.Forms.Padding(0,2,0,8)
$root.Controls.Add($activitySplit,0,7)

$fileList = New-Object System.Windows.Forms.ListView
$fileList.Dock = "Fill"
$fileList.View = [System.Windows.Forms.View]::Details
$fileList.FullRowSelect = $true
$fileList.GridLines = $true
$fileList.HideSelection = $false
$fileList.Font = New-Object System.Drawing.Font("Segoe UI",9)
[void]$fileList.Columns.Add("Aktion",160)
[void]$fileList.Columns.Add("Datei / Pfad",800)
$activitySplit.Panel1.Controls.Add($fileList)

$logBox = New-Object System.Windows.Forms.TextBox
$logBox.Dock = "Fill"
$logBox.Multiline = $true
$logBox.ReadOnly = $true
$logBox.WordWrap = $false
$logBox.ScrollBars = "Both"
$logBox.Font = New-Object System.Drawing.Font("Consolas",9)
$logBox.BackColor = [System.Drawing.Color]::White
$activitySplit.Panel2.Controls.Add($logBox)

$footer = New-Object System.Windows.Forms.TableLayoutPanel
$footer.Dock = "Fill"
$footer.ColumnCount = 3
$footer.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,195)))
$footer.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Absolute,150)))
$footer.ColumnStyles.Add((New-Object System.Windows.Forms.ColumnStyle([System.Windows.Forms.SizeType]::Percent,100)))
$root.Controls.Add($footer,0,8)
$openLogsButton = New-Object System.Windows.Forms.Button
$openLogsButton.Text = "Protokollordner öffnen"
$openLogsButton.Dock = "Fill"
$openLogsButton.Margin = New-Object System.Windows.Forms.Padding(0,3,10,0)
$footer.Controls.Add($openLogsButton,0,0)
$closeButton = New-Object System.Windows.Forms.Button
$closeButton.Text = "Programm schließen"
$closeButton.Dock = "Fill"
$closeButton.Margin = New-Object System.Windows.Forms.Padding(0,3,12,0)
$footer.Controls.Add($closeButton,1,0)
$hint = New-Object System.Windows.Forms.Label
$hint.Text = "Hinweis: Im Ziel werden keine Dateien automatisch gelöscht."
$hint.Dock = "Fill"
$hint.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
$hint.ForeColor = [System.Drawing.Color]::DimGray
$footer.Controls.Add($hint,2,0)

function Update-ProfileFields {
    $selected = [string]$profileBox.SelectedItem
    if ($selected -and $profiles.Contains($selected)) {
        $sourceUi.TextBox.Text = $profiles[$selected].Source
        $destUi.TextBox.Text = $profiles[$selected].Destination
    }
}
$profileBox.Add_SelectedIndexChanged({ Update-ProfileFields })
Update-ProfileFields
$openLogsButton.Add_Click({ Start-Process explorer.exe -ArgumentList "`"$logDir`"" })

# Prozessstatus wird durch einen WinForms-Timer im GUI-Thread abgefragt.
# So vermeidet diese Version das Runspace-Problem aus Version 1.2.
$script:backupProcess = $null
$script:currentLogFile = $null
$script:currentProfile = $null
$script:copiedCount = 0
$script:changedCount = 0
$script:seenFileEvents = @{}

function Add-RobocopyFileEvent([string]$line) {
    if ([string]::IsNullOrWhiteSpace($line)) { return }

    # Robocopy-Ausgabe enthält zwischen Status und Dateiname häufig eine Größenangabe.
    # /FP sorgt dafür, dass der vollständige Pfad in der Ausgabe steht.
    $status = $null
    $kind = $null
    $filePath = $null

    $patterns = @(
        @{ Regex='^\s*(?:New File|Neue Datei)\s+(?:[\d.,]+\s*)?(?<path>.+?)\s*$'; Status='Neu kopiert'; Kind='copied' },
        @{ Regex='^\s*(?:Newer|Changed|Tweaked|Newer File|Neuer|Geändert|Geaendert|Optimiert)\s+(?:[\d.,]+\s*)?(?<path>.+?)\s*$'; Status='Geändert / aktualisiert'; Kind='changed' }
    )

    foreach ($p in $patterns) {
        if ($line -match $p.Regex) {
            $status = $p.Status
            $kind = $p.Kind
            $filePath = $Matches['path'].Trim()
            break
        }
    }

    if (-not $filePath) { return }

    $key = ($kind + '|' + $filePath).ToLowerInvariant()
    if ($script:seenFileEvents.ContainsKey($key)) { return }
    $script:seenFileEvents[$key] = $true

    if ($kind -eq 'copied') { $script:copiedCount++ }
    if ($kind -eq 'changed') { $script:changedCount++ }

    $item = New-Object System.Windows.Forms.ListViewItem($status)
    [void]$item.SubItems.Add($filePath)
    if ($kind -eq 'copied') {
        $item.ForeColor = [System.Drawing.Color]::ForestGreen
    } else {
        $item.ForeColor = [System.Drawing.Color]::RoyalBlue
    }
    [void]$fileList.Items.Add($item)
    $fileList.EnsureVisible($fileList.Items.Count - 1)
    $logTitle.Text = "Dateiaktivität: neu kopiert $($script:copiedCount) | aktualisiert $($script:changedCount)"
}

$uiTimer = New-Object System.Windows.Forms.Timer
$uiTimer.Interval = 150

function Finish-Backup([int]$exitCode) {
    $uiTimer.Stop()
    $startButton.Enabled = $true
    $profileBox.Enabled = $true
    $progress.MarqueeAnimationSpeed = 0
    $progress.Style = "Blocks"

    if ($null -ne $script:backupProcess) {
        try {
            while ($script:backupProcess.StandardOutput.Peek() -ge 0) {
                $line = $script:backupProcess.StandardOutput.ReadLine()
                if ($line) { $logBox.AppendText($line + [Environment]::NewLine); Add-RobocopyFileEvent $line }
            }
        } catch {}
        $script:backupProcess.Dispose()
        $script:backupProcess = $null
    }

    if ($exitCode -lt 8) {
        $progress.Value = 100
        $statusLabel.Text = "Abgeschlossen. Robocopy-Code: $exitCode"
        $logBox.AppendText("`r`nSicherung erfolgreich abgeschlossen. Robocopy-Code: $exitCode`r`n")
        [void][System.Windows.Forms.MessageBox]::Show(
            "Die Sicherung '$($script:currentProfile)' wurde abgeschlossen.`r`nRobocopy-Code: $exitCode`r`n`r`nProtokoll:`r`n$($script:currentLogFile)",
            "Sicherung abgeschlossen","OK","Information")
    } else {
        $progress.Value = 0
        $statusLabel.Text = "Fehler! Robocopy-Code: $exitCode"
        $logBox.AppendText("`r`nFEHLER! Robocopy-Code: $exitCode`r`n")
        [void][System.Windows.Forms.MessageBox]::Show(
            "Bei der Sicherung ist ein Fehler aufgetreten.`r`nRobocopy-Code: $exitCode`r`n`r`nProtokoll:`r`n$($script:currentLogFile)",
            "Backup-Fehler","OK","Warning")
    }
}

$uiTimer.Add_Tick({
    if ($null -eq $script:backupProcess) {
        $uiTimer.Stop()
        return
    }

    try {
        while ($script:backupProcess.StandardOutput.Peek() -ge 0) {
            $line = $script:backupProcess.StandardOutput.ReadLine()
            if ($line) {
                $logBox.AppendText($line + [Environment]::NewLine)
                Add-RobocopyFileEvent $line
                $logBox.SelectionStart = $logBox.TextLength
                $logBox.ScrollToCaret()
            }
        }
        if ($script:backupProcess.HasExited) {
            Finish-Backup $script:backupProcess.ExitCode
        }
    } catch {
        $logBox.AppendText("Fehler beim Lesen der Robocopy-Ausgabe: $($_.Exception.Message)`r`n")
        if ($script:backupProcess -and $script:backupProcess.HasExited) {
            Finish-Backup $script:backupProcess.ExitCode
        }
    }
})

$startButton.Add_Click({
    $selected = [string]$profileBox.SelectedItem
    if (-not $selected) { $selected = "Eigene Auswahl" }

    # Die Pfade koennen direkt eingetippt oder ueber "Durchsuchen" gewaehlt werden.
    $source = $sourceUi.TextBox.Text.Trim().TrimEnd([char]'\')
    $destination = $destUi.TextBox.Text.Trim().TrimEnd([char]'\')

    if ([string]::IsNullOrWhiteSpace($source) -or [string]::IsNullOrWhiteSpace($destination)) {
        [void][System.Windows.Forms.MessageBox]::Show(
            "Bitte sowohl einen Quellordner als auch einen Zielordner angeben.",
            "Pfadangaben fehlen","OK","Warning")
        return
    }

    if (-not (Test-Path -LiteralPath $source -PathType Container)) {
        [void][System.Windows.Forms.MessageBox]::Show(
            "Der Quellordner wurde nicht gefunden oder ist nicht erreichbar:`r`n$source",
            "Quellordner fehlt","OK","Warning")
        return
    }

    # Zielordner darf noch nicht existieren. Sein uebergeordneter Ordner muss erreichbar sein.
    if (-not (Test-Path -LiteralPath $destination -PathType Container)) {
        $destinationParent = Split-Path -Path $destination -Parent
        if ([string]::IsNullOrWhiteSpace($destinationParent) -or
            -not (Test-Path -LiteralPath $destinationParent -PathType Container)) {
            [void][System.Windows.Forms.MessageBox]::Show(
                "Der Zielordner und/oder sein übergeordneter Ordner ist nicht erreichbar:`r`n$destination`r`n`r`nBitte Pfad und Netzwerkverbindung prüfen.",
                "Zielordner nicht erreichbar","OK","Warning")
            return
        }
    }

    $sourceFull = [System.IO.Path]::GetFullPath($source).TrimEnd([char]'\')
    $destinationFull = [System.IO.Path]::GetFullPath($destination).TrimEnd([char]'\')
    if ($sourceFull -ieq $destinationFull) {
        [void][System.Windows.Forms.MessageBox]::Show(
            "Quelle und Ziel dürfen nicht identisch sein.",
            "Ungültige Pfadangaben","OK","Warning")
        return
    }

    $stamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $script:currentLogFile = Join-Path $logDir ("FileHarbor_{0}_{1}.log" -f $selected,$stamp)
    $script:currentProfile = $selected

    $logBox.Clear()
    $fileList.Items.Clear()
    $script:copiedCount = 0
    $script:changedCount = 0
    $script:seenFileEvents = @{}
    $logTitle.Text = "Dateiaktivität: neu kopiert 0 | aktualisiert 0"
    $logBox.AppendText("FileHarbor: Sicherung gestartet: $selected`r`nQuelle: $source`r`nZiel: $destination`r`nProtokoll: $($script:currentLogFile)`r`n`r`n")
    $progress.Style = "Marquee"
    $progress.MarqueeAnimationSpeed = 25
    $statusLabel.Text = "Sicherung läuft: $selected ..."
    $startButton.Enabled = $false
    $profileBox.Enabled = $false

    $robocopyArgs = @(
        "`"$source`"", "`"$destination`"",
        "/E","/Z","/FFT","/COPY:DAT","/DCOPY:DAT",
        "/XJ","/MT:8","/R:2","/W:3","/ETA","/TEE","/FP",
        "/LOG+:`"$($script:currentLogFile)`""
    ) -join " "

    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "robocopy.exe"
    $psi.Arguments = $robocopyArgs
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $false

    try {
        $script:backupProcess = New-Object System.Diagnostics.Process
        $script:backupProcess.StartInfo = $psi
        [void]$script:backupProcess.Start()
        $uiTimer.Start()
    } catch {
        if ($script:backupProcess) {
            $script:backupProcess.Dispose()
            $script:backupProcess = $null
        }
        $startButton.Enabled = $true
        $profileBox.Enabled = $true
        $progress.MarqueeAnimationSpeed = 0
        $progress.Style = "Blocks"
        $statusLabel.Text = "Programmstart fehlgeschlagen."
        [void][System.Windows.Forms.MessageBox]::Show(
            "Robocopy konnte nicht gestartet werden:`r`n$($_.Exception.Message)",
            "Startfehler","OK","Error")
    }
})

# Der Schließen-Button nutzt denselben sicheren Schließmechanismus wie das X oben rechts.
$closeButton.Add_Click({
    $form.Close()
})

$form.Add_FormClosing({
    if ($script:backupProcess -and -not $script:backupProcess.HasExited) {
        $answer = [System.Windows.Forms.MessageBox]::Show(
            "Die Sicherung läuft noch. Möchtest du das Programm wirklich schließen und die laufende Sicherung abbrechen? Bereits kopierte Dateien bleiben erhalten.",
            "Sicherung läuft","YesNo","Warning")
        if ($answer -ne [System.Windows.Forms.DialogResult]::Yes) {
            $_.Cancel = $true
        } else {
            $uiTimer.Stop()
            try {
                $script:backupProcess.Kill()
                [void]$script:backupProcess.WaitForExit(3000)
            } catch {}
            try { $script:backupProcess.Dispose() } catch {}
            $script:backupProcess = $null
        }
    }
})

[void]$form.ShowDialog()
