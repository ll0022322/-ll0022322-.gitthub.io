# 守候仓库改名，就绪后自动发布到 GitHub Pages
$ErrorActionPreference = 'Continue'
Set-Location $PSScriptRoot

# 本机用户名含中文，必须用 Windows 原生 ssh，否则 Git 内置 MSYS ssh 读不到密钥
$env:GIT_SSH_COMMAND = 'C:/Windows/System32/OpenSSH/ssh.exe'

$repo = 'git@github.com:ll0022322/ll0022322.github.io.git'
$log  = Join-Path $PSScriptRoot 'deploy-watch.log'
$hexo = Join-Path $PSScriptRoot 'node_modules\hexo-cli\bin\hexo'

function Log([string]$m) {
  $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $m"
  Add-Content -Path $log -Value $line -Encoding utf8
}

Log 'WATCH_START 等待仓库 ll0022322.github.io 出现'
$deadline = (Get-Date).AddMinutes(45)
$found = $false
while ((Get-Date) -lt $deadline) {
  git ls-remote --heads $repo *> $null
  if ($LASTEXITCODE -eq 0) { $found = $true; break }
  Start-Sleep -Seconds 15
}

if (-not $found) { Log 'TIMEOUT 45 分钟内未检测到仓库，退出'; exit 1 }

Log 'DETECTED 仓库已就绪，开始发布'
git remote remove origin 2>$null
git remote add origin $repo

node $hexo clean   *>> $log
node $hexo generate *>> $log
node $hexo deploy  *>> $log
if ($LASTEXITCODE -ne 0) { Log 'DEPLOY_FAILED 请查看日志'; exit 1 }

git add -A *>> $log
git -c user.name="衣繻" -c user.email="3780998808@qq.com" commit -m "update: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" *>> $log
git push origin HEAD:source *>> $log

Log 'DONE 已发布，等待 GitHub Pages 构建（约 30-90 秒）'
