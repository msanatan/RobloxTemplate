$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$env:PATH = "$env:USERPROFILE\.rokit\bin;$env:PATH"
if (-not (Get-Command rokit -ErrorAction SilentlyContinue)) {
	Invoke-RestMethod https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.ps1 | Invoke-Expression
}

rokit install
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

lute run setup @args
exit $LASTEXITCODE
