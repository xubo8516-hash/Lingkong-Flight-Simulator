param(
 [string]$Target = ""
)

$ErrorActionPreference = "Stop"
trap {
 Write-Host ""
 Write-Host "补丁出错：$($_.Exception.Message)" -ForegroundColor Red
 Pause-Exit 1
}

$Version = "__VERSION__"
$NewSha = "__NEW_SHA256__"
$ExeName = "LingkongFlightSimulator.exe"
$Repo = "xubo8516-hash/Lingkong-Flight-Simulator"
$Url = "https://github.com/$Repo/releases/download/$Version/$ExeName"

function Pause-Exit([int]$Code) {
 Write-Host ""
 [void](Read-Host "按回车键退出")
 exit $Code
}

function Resolve-TargetPath {
 $pathArg = $Target.Trim().Trim('"').Trim("'")
 if ($pathArg -ne "") {
  if (Test-Path -LiteralPath $pathArg -PathType Leaf) { return (Resolve-Path -LiteralPath $pathArg).Path }
  Write-Host "拖入的路径不存在：$pathArg" -ForegroundColor Yellow
 }
 $candidates = New-Object System.Collections.Generic.List[string]
 $local = Join-Path $PSScriptRoot $ExeName
 if (Test-Path -LiteralPath $local -PathType Leaf) { $candidates.Add((Resolve-Path -LiteralPath $local).Path) }
 $dirs = @(
  [Environment]::GetFolderPath("Desktop"),
  (Join-Path $env:USERPROFILE "Downloads"),
  [Environment]::GetFolderPath("MyDocuments")
 )
 foreach ($dir in $dirs) {
  if ([string]::IsNullOrWhiteSpace($dir) -or -not (Test-Path -LiteralPath $dir)) { continue }
  $hits = @(Get-ChildItem -LiteralPath $dir -Filter $ExeName -File -Recurse -Depth 2 -ErrorAction SilentlyContinue)
  foreach ($hit in $hits) { if (-not $candidates.Contains($hit.FullName)) { $candidates.Add($hit.FullName) } }
 }
 if ($candidates.Count -eq 1) { return $candidates[0] }
 if ($candidates.Count -gt 1) {
  Write-Host "找到多个 $ExeName，请选择要打补丁的旧版本：" -ForegroundColor Cyan
  for ($i = 0; $i -lt $candidates.Count; $i++) { Write-Host ("  [{0}] {1}" -f ($i + 1), $candidates[$i]) }
  $sel = Read-Host "请输入序号（直接回车退出）"
  $n = 0
  if ([int]::TryParse($sel, [ref]$n) -and $n -ge 1 -and $n -le $candidates.Count) { return $candidates[$n - 1] }
  return $null
 }
 Write-Host "没有自动找到旧版 $ExeName。" -ForegroundColor Yellow
 Write-Host "请把旧版 $ExeName 从文件夹拖到本窗口后按回车，或直接输入完整路径："
 $manual = Read-Host "旧版路径"
 $manual = $manual.Trim().Trim('"').Trim("'")
 if ($manual -ne "" -and (Test-Path -LiteralPath $manual -PathType Leaf)) { return (Resolve-Path -LiteralPath $manual).Path }
 return $null
}

function Remove-Download([string]$Path) {
 if ($Path -and (Test-Path -LiteralPath $Path)) { Remove-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue }
}

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host " 凌空 · 飞行模拟器  $Version  SM600 遥控器适配补丁"
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

$target = Resolve-TargetPath
if ($null -eq $target) { Write-Host "未选择旧版程序，已取消。" -ForegroundColor Red; Pause-Exit 1 }
Write-Host "目标文件：$target"

$curHash = (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash.ToLowerInvariant()
if ($curHash -eq $NewSha.ToLowerInvariant()) {
 Write-Host "这个文件已经是 $Version，无需重复打补丁。" -ForegroundColor Green
 Pause-Exit 0
}

$running = @(Get-Process -Name "LingkongFlightSimulator" -ErrorAction SilentlyContinue)
if ($running.Count -gt 0) {
 Write-Host "检测到模拟器正在运行，正在关闭……" -ForegroundColor Yellow
 foreach ($p in $running) { try { [void]$p.CloseMainWindow() } catch {} }
 Start-Sleep -Milliseconds 1500
 $running = @(Get-Process -Name "LingkongFlightSimulator" -ErrorAction SilentlyContinue)
 foreach ($p in $running) { try { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue } catch {} }
 Start-Sleep -Milliseconds 800
}

$tmp = Join-Path $env:TEMP ("LingkongFlightSimulator_" + $Version + ".exe")
Remove-Download $tmp
Write-Host ""
Write-Host "正在从 GitHub 下载 $Version 成品（约 280 MB），请耐心等待……" -ForegroundColor Cyan
$downloaded = $false
$curl = Get-Command "curl.exe" -ErrorAction SilentlyContinue
if ($curl) {
 try {
  & $curl.Source -L --fail --retry 3 --connect-timeout 20 -o $tmp $Url
  if ($LASTEXITCODE -eq 0 -and (Test-Path -LiteralPath $tmp)) { $downloaded = $true }
 } catch { }
}
if (-not $downloaded) {
 Write-Host "改用 PowerShell 下载……"
 try {
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  Invoke-WebRequest -Uri $Url -OutFile $tmp -UseBasicParsing
  if (Test-Path -LiteralPath $tmp) { $downloaded = $true }
 } catch {
  Write-Host "下载失败：$($_.Exception.Message)" -ForegroundColor Red
  Write-Host "请检查网络，或直接打开 Release 页面手动下载：https://github.com/$Repo/releases"
  Pause-Exit 1
 }
}
if (-not $downloaded) {
 Write-Host "下载失败，未获得更新文件。" -ForegroundColor Red
 Pause-Exit 1
}

$hash = (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash.ToLowerInvariant()
if ($hash -ne $NewSha.ToLowerInvariant()) {
 Write-Host "下载文件 SHA256 校验失败，补丁未应用。" -ForegroundColor Red
 Write-Host "期望：$NewSha"
 Write-Host "实际：$hash"
 Remove-Download $tmp
 Pause-Exit 1
}
Write-Host "下载完成，SHA256 校验通过。" -ForegroundColor Green

$dir = Split-Path -Parent $target
$backup = Join-Path $dir ("LingkongFlightSimulator_backup_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".exe")
try {
 Copy-Item -LiteralPath $target -Destination $backup -Force
 Write-Host "已备份旧版到：$backup"
} catch {
 Write-Host "无法备份旧版文件（可能被占用或没有写入权限）：$($_.Exception.Message)" -ForegroundColor Red
 Remove-Download $tmp
 Pause-Exit 1
}

try {
 Copy-Item -LiteralPath $tmp -Destination $target -Force
} catch {
 Write-Host "替换旧版失败（可能仍被占用或没有写入权限）：$($_.Exception.Message)" -ForegroundColor Red
 Write-Host "旧版备份仍在：$backup"
 Remove-Download $tmp
 Pause-Exit 1
}

$check = (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash.ToLowerInvariant()
if ($check -ne $NewSha.ToLowerInvariant()) {
 Write-Host "替换后校验失败，正在恢复旧版……" -ForegroundColor Red
 try { Copy-Item -LiteralPath $backup -Destination $target -Force } catch {}
 Remove-Download $tmp
 Pause-Exit 1
}
Remove-Download $tmp

Write-Host ""
Write-Host "补丁完成！已更新为 $Version。" -ForegroundColor Green
Write-Host "旧版备份：$backup"
Write-Host ""
$go = Read-Host "按回车立即启动新版模拟器（输入 N 跳过）"
if ($go -notmatch '^[Nn]') {
 try { Start-Process -FilePath $target } catch { Write-Host "自动启动失败，请手动双击 $target" -ForegroundColor Yellow }
}
exit 0
