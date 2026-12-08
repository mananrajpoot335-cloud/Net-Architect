$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot
$cloudflared = (Get-Command cloudflared -ErrorAction Stop).Source
Write-Host "Net Architect tunnel starting..."

& $cloudflared tunnel --url http://localhost:8787 2>&1 | ForEach-Object {
    $line = $_.ToString()
    Write-Host $line

    if ($line -match 'https://[a-z0-9-]+\.trycloudflare\.com') {
        $endpoint = $matches[0] + "/api/messages"
        $cfgPath = Join-Path $PSScriptRoot "backend-config.json"
        $oldEndpoint = ""
        if (Test-Path $cfgPath) {
            try { $oldEndpoint = (Get-Content $cfgPath -Raw | ConvertFrom-Json).endpoint } catch {}
        }

        if ($oldEndpoint -ne $endpoint) {
            @{endpoint=$endpoint} | ConvertTo-Json |
                Set-Content $cfgPath -Encoding UTF8
            Write-Host "New endpoint detected. Publishing config..."
            git add backend-config.json
            git commit -m "Update Net Architect backend endpoint"
            if ($LASTEXITCODE -eq 0) {
                git push origin main
                Write-Host "Backend config published."
            }
        }
    }
}
