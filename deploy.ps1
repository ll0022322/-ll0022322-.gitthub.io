# 一键发布到 GitHub Pages
# 用法：右键「使用 PowerShell 运行」，或在终端执行  .\deploy.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

# 关键：本机用户名含中文/全角括号，Git 自带的 MSYS ssh 会读错 HOME 导致 "Permission denied (publickey)"
# 改用 Windows 原生 OpenSSH 即可
$env:GIT_SSH_COMMAND = 'C:/Windows/System32/OpenSSH/ssh.exe'

$hexo = Join-Path $PSScriptRoot 'node_modules\hexo-cli\bin\hexo'

Write-Host '==> 1/4 清理' -ForegroundColor Cyan
node $hexo clean

Write-Host '==> 2/4 生成静态站点' -ForegroundColor Cyan
node $hexo generate

Write-Host '==> 3/4 部署到 GitHub Pages (main 分支)' -ForegroundColor Cyan
node $hexo deploy

Write-Host '==> 4/4 备份源码到 source 分支' -ForegroundColor Cyan
git add -A
git -c user.name="衣繻" -c user.email="3780998808@qq.com" commit -m "update: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" 2>$null
git push origin HEAD:source

Write-Host ''
Write-Host '完成！约 1 分钟后访问 https://ll0022322.github.io/' -ForegroundColor Green
