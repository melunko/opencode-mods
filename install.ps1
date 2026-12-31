# Installs or updates Reip's mods for the OpenCode desktop app, and what they need. Nothing happens before you press Enter.
#   irm https://raw.githubusercontent.com/melunko/opencode-mods/main/install.ps1 | iex
& {
    $ErrorActionPreference = 'Continue'
    $polish = (Get-UICulture).TwoLetterISOLanguageName -eq 'pl'
    function Text($en, $pl) { if ($polish) { $pl } else { $en } }
    # The app brings this program along and uses it for its own server.
    $program = Join-Path $env:LOCALAPPDATA 'Programs\ai.opencode.desktop\opencode-cli.exe'
    function Find-Git {
        # A program installed a moment ago is only in the registry's PATH, not yet in this window's.
        $env:Path = ((@($env:Path) + ('Machine', 'User' | ForEach-Object { [Environment]::GetEnvironmentVariable('Path', $_) })) -join ';' -split ';' | Where-Object { $_ } | Select-Object -Unique) -join ';'
        [bool](Get-Command git.exe -CommandType Application -ErrorAction SilentlyContinue)
    }
    $programs = @(
        @{ Name = 'Git'; About = (Text 'needed to download the mods' 'potrzebny do pobrania modów'); Id = 'Git.Git'; Link = 'https://git-scm.com/download/win'; Here = { Find-Git } }
        @{ Name = 'OpenCode'; About = (Text 'the desktop app' 'aplikacja desktopowa'); Id = 'Anomaly.OpenCode.Desktop'; Link = 'https://opencode.ai/download'; Here = { Test-Path -LiteralPath $program } }
    )
    $mods = @(
        @{ Name = 'Reip Quality'; About = (Text 'Work and GitHub tabs, Ask mode, plans, a safety net' 'zakładki Praca i GitHub, tryb Ask, plany, ochrona'); Repo = 'quality-opencode' }
        @{ Name = 'Reip Looks'; About = (Text '16 animated themes' '16 ruchomych motywów'); Repo = 'opencode-looks' }
        @{ Name = 'Reip Voice'; About = (Text 'dictation' 'dyktowanie głosem'); Repo = 'opencode-voice-mod' }
        @{ Name = 'Reip Routing'; About = (Text 'when to summarise, helpers on your models' 'kiedy streszczać rozmowę, pomocnicy na Twoich modelach'); Repo = 'opencode-routing' }
    )
    $missing = @($programs | Where-Object { -not (& $_.Here) })
    $winget = [bool](Get-Command winget.exe -ErrorAction SilentlyContinue)
    $asks = -not [Console]::IsInputRedirected -and -not [Console]::IsOutputRedirected

    Write-Host ''
    Write-Host (Text "Reip's mods for OpenCode" 'Mody Reip do OpenCode') -ForegroundColor Magenta
    foreach ($item in $programs) { if ($missing -notcontains $item) { Write-Host "  OK  $($item.Name)" -ForegroundColor Green } }
    if ($missing -and -not $winget) {
        Write-Host (Text 'Install this first, then run the command again:' 'Najpierw zainstaluj to, a potem uruchom komendę jeszcze raz:') -ForegroundColor Yellow
        foreach ($item in $missing) { Write-Host "  $($item.Name): $($item.Link)" }
        return
    }

    # Whoever has some of the mods gets only those updated, unless they turn on more.
    $folder = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } elseif ($env:XDG_CONFIG_HOME) { Join-Path $env:XDG_CONFIG_HOME 'opencode' } else { Join-Path $env:USERPROFILE '.config\opencode' }
    $config = 'opencode.json', 'opencode.jsonc' | ForEach-Object { Get-Content -Raw -LiteralPath (Join-Path $folder $_) -ErrorAction SilentlyContinue } | Out-String
    foreach ($mod in $mods) { $mod.Had = $config -match "melunko/$($mod.Repo)\b" }
    $had = [bool]($mods | Where-Object { $_.Had })
    $list = @($missing) + $mods
    # Programs are only installed when somebody saw the list and left them on.
    foreach ($item in $list) { $item.On = if ($item.Repo) { $item.Had -or -not $had } else { $asks } }
    if ($asks) {
        Write-Host (Text 'Up and Down: move   Space: on or off   Enter: start   Esc: cancel' 'Strzałki: wybór   Spacja: włącz lub wyłącz   Enter: zacznij   Esc: anuluj') -ForegroundColor DarkGray
        $at = 0
        $drawn = $false
        while ($true) {
            if ($drawn) { [Console]::SetCursorPosition(0, [Math]::Max(0, [Console]::CursorTop - $list.Count)) }
            for ($i = 0; $i -lt $list.Count; $i++) {
                $item = $list[$i]
                $note = if ($item.Id) { "$($item.About) - $(Text 'missing, turn off to skip' 'brakuje, wyłącz, żeby pominąć')" } elseif ($item.Had) { "$($item.About) - $(Text 'installed, will be updated' 'masz, zostanie zaktualizowany')" } else { $item.About }
                $line = " $(if ($i -eq $at) { '>' } else { ' ' }) [$(if ($item.On) { 'x' } else { ' ' })] $($item.Name.PadRight(13)) $note"
                $width = [Math]::Max(20, [Console]::WindowWidth - 1) # a wrapped line would break the drawing
                Write-Host $line.PadRight($width).Substring(0, $width) -ForegroundColor $(if ($i -eq $at) { 'White' } else { 'Gray' })
            }
            $drawn = $true
            $key = [Console]::ReadKey($true).Key
            if ($key -eq 'UpArrow') { $at = ($at + $list.Count - 1) % $list.Count }
            elseif ($key -eq 'DownArrow') { $at = ($at + 1) % $list.Count }
            elseif ($key -eq 'Spacebar') { $list[$at].On = -not $list[$at].On }
            elseif ($key -eq 'Escape') { Write-Host (Text 'Cancelled, nothing was changed.' 'Anulowano, nic nie zostało zmienione.'); return }
            elseif ($key -eq 'Enter') { break }
        }
    }

    foreach ($item in $missing | Where-Object { $_.On }) {
        Write-Host "`n$($item.Name)" -ForegroundColor Magenta
        & winget.exe install --id $item.Id --exact --source winget --accept-source-agreements --accept-package-agreements | Out-Host
    }
    $chosen = @($mods | Where-Object { $_.On })
    if (-not $chosen) { Write-Host (Text 'Done.' 'Gotowe.'); return }
    $still = @($programs | Where-Object { -not (& $_.Here) })
    if ($still) {
        Write-Host (Text "`nThe mods were not installed, because this is missing:" "`nMody nie zostały zainstalowane, bo brakuje:") -ForegroundColor Yellow
        foreach ($item in $still) { Write-Host "  $($item.Name): $($item.Link)" }
        Write-Host (Text 'Install it and run the command again.' 'Zainstaluj to i uruchom komendę jeszcze raz.')
        return
    }

    # OpenCode cannot add a mod to a file that is empty or starts with the invisible mark some Windows editors put there.
    foreach ($name in 'opencode.json', 'opencode.jsonc') {
        $file = Join-Path $folder $name
        if (-not (Test-Path -LiteralPath $file)) { continue }
        try {
            $text = [IO.File]::ReadAllText($file)
            $start = [BitConverter]::ToString([IO.File]::ReadAllBytes($file), 0, [Math]::Min(3, (Get-Item -LiteralPath $file -Force).Length))
            if (-not $text.Trim()) { [IO.File]::WriteAllText($file, "{}`n") }
            elseif ($start -match '^(EF-BB-BF|FF-FE|FE-FF)') { [IO.File]::WriteAllText($file, $text) }
        } catch { } # then OpenCode itself says what is wrong
    }

    Write-Host ''
    $failed = $false
    $broken = $false
    $tries = 4
    foreach ($mod in $chosen) {
        Write-Host "  $($mod.Name): " -NoNewline
        # "#main" tells OpenCode to follow the branch: it looks for a new version at every start and once a day.
        $target = "github:melunko/$($mod.Repo)#main"
        & $program plugin remove "github:melunko/$($mod.Repo)" 2>&1 | Out-Null # an older entry, which would stay on its version
        $said = (& $program plugin add $target 2>&1 | ForEach-Object { "$_" } | Out-String)
        if ($LASTEXITCODE -ne 0) {
            $failed = $true
            Write-Host (Text 'failed' 'nie udało się') -ForegroundColor Red
            if ($said -match 'Invalid (global|plugins) configuration: (.+)') {
                $broken = $true
                Write-Host (Text "`nOpenCode cannot read its settings file, so no mod can be added:" "`nOpenCode nie może odczytać swojego pliku ustawień, więc nie da się dodać żadnego moda:") -ForegroundColor Yellow
                Write-Host "  $($Matches[2].Trim())"
                Write-Host (Text 'There is a mistake in it, often a missing comma or a single \ in a path. Correct it and run the command again.' 'Jest w nim błąd, często brak przecinka albo pojedynczy \ w ścieżce. Popraw go i uruchom komendę jeszcze raz.')
                break
            }
            Write-Host $said.Trim()
        } elseif ($said -match 'already configured') {
            # Needs the app's server, which may be busy reloading after the last mod. Without it the next start does the same.
            for ($try = 1; $try -le $tries; $try++) {
                & $program plugin update $target 2>&1 | Out-Null
                if ($LASTEXITCODE -eq 0) { break }
                if ($try -lt $tries) { Start-Sleep -Seconds 3 } else { $tries = 1 }
            }
            Write-Host $(if ($LASTEXITCODE -eq 0) { Text 'up to date' 'aktualny' } else { Text 'updates at the next start of OpenCode' 'zaktualizuje się przy starcie OpenCode' }) -ForegroundColor Green
        } else { Write-Host (Text 'installed' 'zainstalowany') -ForegroundColor Green }
    }
    if ($broken) { return }
    if ($failed) { Write-Host (Text "`nSomething failed. Check the connection and run the command again." "`nCoś się nie udało. Sprawdź połączenie i uruchom komendę jeszcze raz.") -ForegroundColor Yellow }

    $byHand = Text 'Restart OpenCode and allow the mods when it asks. Later they update themselves.' 'Uruchom OpenCode ponownie i zezwól na mody, gdy zapyta. Potem aktualizują się same.'
    $apps = @(Get-Process -Name opencode-desktop -ErrorAction SilentlyContinue | Where-Object { $_.SessionId -eq (Get-Process -Id $PID).SessionId })
    # In OpenCode's own terminal a restart would end this script half way.
    $inside = $false
    for ($id = $PID; $asks -and $apps -and $id; $id = $parent.ParentProcessId) {
        $parent = Get-CimInstance Win32_Process -Filter "ProcessId=$id" -ErrorAction SilentlyContinue
        if ($parent.Name -like 'opencode*') { $inside = $true; break }
    }
    if (-not $asks -or -not $apps -or $inside) { Write-Host "`n$byHand"; return }

    Write-Host (Text "`nRestart every open OpenCode now, to finish? An agent that is working will be stopped." "`nUruchomić teraz ponownie wszystkie otwarte OpenCode, żeby dokończyć? Agent, który właśnie pracuje, zostanie przerwany.") -ForegroundColor Magenta
    Write-Host (Text '  Y: yes   N: not now ' '  T: tak   N: nie teraz ') -NoNewline
    do { $key = [Console]::ReadKey($true).Key } until ($key -in 'Y', 'T', 'N', 'Escape')
    Write-Host ''
    if ($key -in 'N', 'Escape') { Write-Host $byHand; return }
    foreach ($app in $apps) { $app | Add-Member -NotePropertyName From -NotePropertyValue $app.Path } # unknown once it has ended
    # Asked to end the way Windows does it before an update, never killed: OpenCode saves what it has. The X may only hide it.
    try {
        Add-Type -Namespace ReipMods -Name RestartManager -MemberDefinition @'
[StructLayout(LayoutKind.Sequential)] public struct App { public int Id; public long Started; }
[DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] public static extern int RmStartSession(out uint session, int flags, System.Text.StringBuilder key);
[DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] public static extern int RmRegisterResources(uint session, uint files, string[] names, uint apps, App[] app, uint services, string[] service);
[DllImport("rstrtmgr.dll")] public static extern int RmShutdown(uint session, uint flags, IntPtr progress);
[DllImport("rstrtmgr.dll")] public static extern int RmEndSession(uint session);
'@
        $open = [ReipMods.RestartManager+App[]]@($apps | ForEach-Object { $one = New-Object ReipMods.RestartManager+App; $one.Id = $_.Id; $one.Started = $_.StartTime.ToFileTimeUtc(); $one })
        $session = [uint32]0
        [void][ReipMods.RestartManager]::RmStartSession([ref]$session, 0, (New-Object Text.StringBuilder 64))
        [void][ReipMods.RestartManager]::RmRegisterResources($session, 0, $null, $open.Count, $open, 0, $null)
        [void][ReipMods.RestartManager]::RmShutdown($session, 0, [IntPtr]::Zero)
        [void][ReipMods.RestartManager]::RmEndSession($session)
        $apps | Wait-Process -Timeout 15 -ErrorAction SilentlyContinue
    } catch { } # some companies forbid this in PowerShell
    $closed = @($apps | Where-Object { $_.HasExited })
    if ($closed.Count -lt $apps.Count) { Write-Host (Text 'An OpenCode did not close. Quit it yourself and start it again.' 'Jeden z OpenCode się nie zamknął. Zakończ go i uruchom ponownie.') -ForegroundColor Yellow }
    if (-not $closed) { return }
    & $program service restart 2>&1 | Out-Null # its server goes on without the windows
    # Through Explorer: started from here the app would belong to this window and end with it.
    $closed | ForEach-Object { $_.From } | Select-Object -Unique | ForEach-Object { & (Join-Path $env:SystemRoot 'explorer.exe') "`"$_`"" }
    Write-Host (Text 'OpenCode is starting. Allow the mods when it asks. Later they update themselves.' 'OpenCode się uruchamia. Zezwól na mody, gdy zapyta. Potem aktualizują się same.') -ForegroundColor Green
}
