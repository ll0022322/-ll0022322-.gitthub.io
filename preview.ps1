# 本地预览
# 用法：右键「使用 PowerShell 运行」，或终端执行  .\preview.ps1
# 然后浏览器打开 http://localhost:4000
Set-Location $PSScriptRoot
node .\node_modules\hexo-cli\bin\hexo server --port 4000
