Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# 1. Gestione Percorsi e Log
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$logsDir = Join-Path $scriptDir "logs"
$logPath = Join-Path $logsDir "debug_caps.txt"

if (-not (Test-Path $logsDir)) { New-Item -ItemType Directory -Path $logsDir | Out-Null }
"--- Avvio Script con Tray Icon: $(Get-Date) ---" | Out-File $logPath

try {
    # 2. Configurazione Overlay (Form)
    $screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
    $formWidth, $formHeight = 180, 40
    $form = New-Object Windows.Forms.Form -Property @{
        StartPosition = 'Manual'
        Location = New-Object Drawing.Point(($screen.Width - $formWidth - 20), ($screen.Height - $formHeight - 60))
        Size = New-Object Drawing.Size($formWidth, $formHeight)
        TopMost = $true; FormBorderStyle = 'None'; BackColor = 'Black'; Opacity = 0.7; ShowInTaskbar = $false
    }
    $label = New-Object Windows.Forms.Label -Property @{
        Font = New-Object Drawing.Font("Segoe UI", 10, [Drawing.FontStyle]::Bold); Dock = 'Fill'; TextAlign = 'MiddleCenter'
    }
    $form.Controls.Add($label)

    # 3. Creazione System Tray Icon
    $notifyIcon = New-Object Windows.Forms.NotifyIcon
    $notifyIcon.Icon = [System.Drawing.Icon]::ExtractAssociatedIcon((Get-Process -Id $PID).Path)
    $notifyIcon.Text = "Monitor Caps Lock"
    $notifyIcon.Visible = $true

    # Menu contestuale (Tasto destro sull'icona)
    $contextMenu = New-Object Windows.Forms.ContextMenuStrip
    $exitAction = $contextMenu.Items.Add("Chiudi Script")
    $exitAction.add_Click({
        $notifyIcon.Visible = $false
        $form.Close()
        Stop-Process -Id $PID
    })
    $notifyIcon.ContextMenuStrip = $contextMenu

    $lastState = [console]::CapsLock

    # 4. Loop di monitoraggio
    while($true) {
        $currentState = [console]::CapsLock
        
        if ($currentState -ne $lastState) {
            $lastState = $currentState
            if ($lastState) {
                $label.Text = "CAPS LOCK ON"; $label.ForeColor = [Drawing.Color]::OrangeRed
                $form.Show()
            } else {
                $label.Text = "CAPS LOCK OFF"; $label.ForeColor = [Drawing.Color]::LightGreen
                $form.Show(); $form.Refresh()
                Start-Sleep -Seconds 1
                $form.Hide()
            }
            "Log: Caps Lock changed to $lastState" | Out-File $logPath -Append
        }

        if ($lastState) { $form.BringToFront() }
        
        # Gestione eventi della Tray Icon
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 150
    }
}
catch {
    $_.Exception.Message | Out-File $logPath -Append
}