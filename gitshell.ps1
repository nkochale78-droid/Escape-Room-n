<#
Simple interactive PowerShell wrapper for common git tasks.
Usage: Run in the project folder: `powershell -ExecutionPolicy Bypass -File .\gitshell.ps1`
#>

function Test-GitInstalled {
    try {
        git --version > $null 2>&1
        return $true
    } catch {
        return $false
    }
}

if (-not (Test-GitInstalled)) {
    Write-Host "Git is not installed or not on PATH. Install Git first." -ForegroundColor Red
    exit 1
}

function Show-Menu {
    Clear-Host
    Write-Host "gitshell — interactive git helper" -ForegroundColor Cyan
    Write-Host "Commands: init | status | add <path> | commit | push | pull | branch | checkout <name> | log | run <git args> | help | exit"
}

function Run-Git([string[]]$args) {
    if ($args.Length -eq 0) { return }
    & git @args
}

Show-Menu
while ($true) {
    $input = Read-Host -Prompt 'gitshell>'
    if ([string]::IsNullOrWhiteSpace($input)) { continue }

    $parts = $input -split ' ' | Where-Object { $_ -ne '' }
    $cmd = $parts[0].ToLower()
    $args = if ($parts.Length -gt 1) { $parts[1..($parts.Length-1)] } else { @() }

    switch ($cmd) {
        'help' { Show-Menu }
        'init' { Run-Git @('init') }
        'status' { Run-Git @('status') }
        'add' {
            if ($args.Length -eq 0) { Write-Host "Usage: add <path>" -ForegroundColor Yellow } else { Run-Git @('add') + $args }
        }
        'commit' {
            $msg = Read-Host -Prompt 'Commit message'
            if (-not [string]::IsNullOrWhiteSpace($msg)) { Run-Git @('commit','-m',$msg) } else { Write-Host 'Empty message — aborting' -ForegroundColor Yellow }
        }
        'push' { Run-Git @('push') }
        'pull' { Run-Git @('pull') }
        'branch' { Run-Git @('branch') }
        'checkout' {
            if ($args.Length -eq 0) { Write-Host "Usage: checkout <branch>" -ForegroundColor Yellow } else { Run-Git @('checkout') + $args }
        }
        'log' { Run-Git @('log','--oneline','-n','20') }
        'run' {
            if ($args.Length -eq 0) { Write-Host "Usage: run <git args>" -ForegroundColor Yellow } else { Run-Git $args }
        }
        'exit' { break }
        default {
            Write-Host "Unknown command: $cmd. Type 'help' for options." -ForegroundColor Yellow
        }
    }

    Write-Host "`n(press Enter to continue)" -NoNewline
    Read-Host | Out-Null
    Show-Menu
}

Write-Host "Exiting gitshell." -ForegroundColor Green
