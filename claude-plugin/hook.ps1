# Leitet einen Claude-Code-Hook an die Desk-Dashboard-PC-App weiter (nur dieser PC). Ohne App: still nichts tun.
param([string]$Path = 'notice')
$ErrorActionPreference = 'Stop'
try {
    $body = [Console]::In.ReadToEnd()
    $token = [Environment]::GetEnvironmentVariable('DESKDASH_HOOK_TOKEN', 'User')
    if (-not $token) { exit 0 }
    $timeout = if ($Path -eq 'permission') { 150 } else { 10 }
    $r = Invoke-WebRequest -UseBasicParsing -Method Post -Uri "http://127.0.0.1:51517/claude/$Path" `
        -Headers @{ Authorization = "Bearer $token" } -ContentType 'application/json; charset=utf-8' `
        -Body ([Text.Encoding]::UTF8.GetBytes($body)) -TimeoutSec $timeout
    if ($r.Content) { [Console]::Out.Write($r.Content) }
} catch { }
exit 0
