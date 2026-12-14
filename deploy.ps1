$ErrorActionPreference = 'Stop'

if (-not (Get-Command firebase -ErrorAction SilentlyContinue)) {
  Write-Error "找不到 Firebase CLI。請先執行：npm install -g firebase-tools"
}

$projectDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectDirectory

Write-Host "部署專案：barpath-lab-copy"
Write-Host "網站目錄：$projectDirectory"
firebase deploy --only hosting --project barpath-lab-copy

Write-Host "部署完成： https://barpath-lab-copy.web.app/"
