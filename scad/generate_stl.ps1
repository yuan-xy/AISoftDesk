# PowerShell脚本：批量生成part_开头的模型为STL文件
# 使用方法：在my文件夹中运行此脚本

# 获取当前脚本所在目录
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

# 创建版本文件夹（日期时间格式：YYYYMMDD_HHMMSS）
$versionFolder = Get-Date -Format "yyyyMMdd_HHmmss"
$versionFolder = "stl-" + $versionFolder 
New-Item -ItemType Directory -Path $versionFolder -Force | Out-Null
Write-Host "创建版本文件夹: $versionFolder" -ForegroundColor Green

copy 608zz.3mf $versionFolder 

# 获取所有part_开头的.scad文件
$partFiles = Get-ChildItem -Filter "part_*.scad" -File

if ($partFiles.Count -eq 0) {
    Write-Host "未找到任何part_开头的.scad文件" -ForegroundColor Yellow
    exit
}

Write-Host "找到 $($partFiles.Count) 个part_文件:" -ForegroundColor Cyan

# 查找OpenSCAD可执行文件
$openscadPaths = @(
    "C:\Program Files\OpenSCAD\openscad.exe",
    "C:\Program Files (x86)\OpenSCAD\openscad.exe",
    "${env:PROGRAMFILES}\OpenSCAD\openscad.exe",
    "${env:PROGRAMFILES(X86)}\OpenSCAD\openscad.exe"
)

$openscadExe = $null
foreach ($path in $openscadPaths) {
    if (Test-Path $path) {
        $openscadExe = $path
        break
    }
}

if (-not $openscadExe) {
    Write-Host "错误：找不到OpenSCAD可执行文件" -ForegroundColor Red
    Write-Host "请确保OpenSCAD已安装在以下位置之一：" -ForegroundColor Yellow
    foreach ($path in $openscadPaths) {
        Write-Host "  - $path" -ForegroundColor Yellow
    }
    exit
}

Write-Host "使用OpenSCAD: $openscadExe" -ForegroundColor Green

# 遍历所有part_文件并生成STL
$successCount = 0
$failCount = 0

foreach ($file in $partFiles) {
    Write-Host "`n处理: $($file.Name)" -ForegroundColor Cyan

    # 生成STL文件名（将.scad替换为.stl）
    $stlFileName = $file.Name -replace '\.scad$', '.stl'
    $stlPath = Join-Path $versionFolder $stlFileName

    # 调用OpenSCAD生成STL
    $arguments = @(
        $file.FullName,
        "-o", $stlPath,
        "--render"
    )

    try {
        $process = Start-Process -FilePath $openscadExe `
                               -ArgumentList $arguments `
                               -NoNewWindow `
                               -Wait `
                               -PassThru `
                               -RedirectStandardOutput "$($file.FullName).log" `
                               -RedirectStandardError "$($file.FullName).err"

        if ($process.ExitCode -eq 0) {
            Write-Host "  ✓ 成功生成: $stlFileName" -ForegroundColor Green
            $successCount++

            # 删除临时日志文件
            Remove-Item "$($file.FullName).log" -ErrorAction SilentlyContinue
            Remove-Item "$($file.FullName).err" -ErrorAction SilentlyContinue
        } else {
            Write-Host "  ✗ 失败，退出码: $($process.ExitCode)" -ForegroundColor Red
            Write-Host "  错误信息请查看: $($file.FullName).err" -ForegroundColor Yellow
            $failCount++
        }
    }
    catch {
        Write-Host "  ✗ 异常: $_" -ForegroundColor Red
        $failCount++
    }
}


# 输出总结
Write-Host "`n========== 生成完成 ==========" -ForegroundColor Cyan
Write-Host "总计文件: $($partFiles.Count)" -ForegroundColor White
Write-Host "成功: $successCount" -ForegroundColor Green
if ($failCount -gt 0) {
    Write-Host "失败: $failCount" -ForegroundColor Red
} else {
    Write-Host "失败: $failCount"
}
Write-Host "STL文件保存在: $versionFolder" -ForegroundColor Cyan

# 如果有失败的文件，询问是否打开文件夹
if ($failCount -gt 0) {
    Write-Host "`n有文件生成失败，请检查错误日志" -ForegroundColor Yellow
}

# 询问是否打开生成的文件夹
$openFolder = Read-Host "`n是否打开生成的文件夹？(Y/N)"
if ($openFolder -eq 'Y' -or $openFolder -eq 'y') {
    Start-Process explorer.exe -ArgumentList $versionFolder
}
