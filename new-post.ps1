# 新建文章（由 new-post.cmd 调用）
# 用 PowerShell 读取标题，避免 cmd 的 set /p 在中文/UTF-8 下的编码问题
$ErrorActionPreference = 'Continue'
Set-Location $PSScriptRoot

Write-Host ''
Write-Host '============================================'
Write-Host '  新建文章'
Write-Host '============================================'
Write-Host ''

$title = Read-Host '请输入文章标题（不要带英文双引号）'

if ([string]::IsNullOrWhiteSpace($title)) {
    Write-Host ''
    Write-Host '[取消] 标题为空，未创建。'
    Read-Host '按回车退出'
    exit
}

& node ".\node_modules\hexo-cli\bin\hexo" new $title

if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '[失败] 创建出错，请看上面的提示。'
    Read-Host '按回车退出'
    exit 1
}

# 取最新生成的文章文件
$file = Get-ChildItem (Join-Path $PSScriptRoot 'source\_posts\*.md') |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

Write-Host ''
Write-Host "已创建：$($file.FullName)"
Write-Host ''
Write-Host '接下来会用记事本打开它。编辑完保存，然后：'
Write-Host '  1) 双击 preview.cmd 本地预览'
Write-Host '  2) 双击 deploy.cmd  发布上线'
Write-Host ''

Start-Process notepad.exe -ArgumentList "`"$($file.FullName)`""
