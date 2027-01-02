@echo off
chcp 936 >nul
:: ================================================================
::  Windows 10 Enterprise LTSC 2019 - 装后一键优化
::  适用：Windows 10 Enterprise LTSC 2019 x64 通用环境
::  前提：建议先装好 .NET Framework 3.5（离线 DISM），再运行本脚本。
::        本脚本会先检查 .NET 3.5；未启用时询问是否继续。
::  提示：脚本会修改休眠、虚拟内存、服务/计划任务自启与电源计划（支持时）；
::        运行前请先阅读内容并备份重要数据。恢复方法见仓库 docs/FAQ.md。
::  用法：右键本文件 -> "以管理员身份运行"
:: ================================================================
title Windows 10 LTSC 2019 一键优化

:: 检查管理员权限：fltmc 需要管理员，失败则提示退出
fltmc >nul 2>&1
if errorlevel 1 (
  echo [错误] 需要管理员权限。
  echo 请右键本文件，选择"以管理员身份运行"。
  pause
  exit /b 1
)

set "WARN=0"
set "PF_INIT="
set "PF_MAX="

:: 检查 .NET Framework 3.5 是否已启用（注册表 Install=1）
set "NET35_OK=0"
for /f "tokens=3" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v3.5" /v Install 2^>nul ^| findstr /I "Install"') do (
  if /I "%%A"=="0x1" set "NET35_OK=1"
)
if not "%NET35_OK%"=="0" goto :NET35_DONE

echo ================================================================
echo [提示] 未检测到已启用的 .NET Framework 3.5。
echo        建议先按 docs\驱动下载清单.md 第 6 节用 DISM 离线启用，
echo        再重新运行本脚本。
echo ================================================================
set "CONTINUE="
set /p "CONTINUE=仍要继续执行其余优化吗? 输入 Y 后回车继续，直接回车退出: "
if /I not "%CONTINUE%"=="Y" (
  echo 已取消，未修改任何系统设置。
  pause
  exit /b 2
)
set "WARN=1"
echo [警告] .NET Framework 3.5 尚未启用，本次不安装，稍后请按文档用 DISM 手动启用。

:NET35_DONE

echo ================================================================
echo   Windows 10 LTSC 2019 一键优化
echo   将执行：关休眠 / 按物理内存设置虚拟内存 / 关搜索索引 / 关遥测
echo            关 OneDrive 自启 / 高性能电源（支持时） / 兜底关快速启动
echo ================================================================
echo.
echo 即将修改系统设置：按任意键继续；按 Ctrl+C 取消。
pause >nul

:: ----------------------------------------------------------------
:: 1. 关闭休眠（powercfg -h off）
::    作用：删除 hiberfil.sys，释放磁盘空间
::    注意：关休眠后"快速启动"自动失效（快速启动依赖休眠文件）
:: ----------------------------------------------------------------
echo [1/7] 关闭休眠并删除 hiberfil.sys ...
powercfg -h off
if errorlevel 1 (
  echo     [警告] 关闭休眠失败，请检查电源设置或权限。
  set /a WARN+=1
) else (
  echo     完成。
)

:: ----------------------------------------------------------------
:: 2. 按物理内存设置虚拟内存（保留合理下限，避免固定 1-2 GB 过小）
::    规则：初始 = 物理内存/2，限制在 2048-8192 MB；
::          最大 = 物理内存*1.5，限制在 4096-16384 MB。
::    说明：需要重启生效；如系统盘空间紧张，请在系统属性中改用"自动管理"。
:: ----------------------------------------------------------------
echo [2/7] 按物理内存计算并设置虚拟内存 ...
set "PF_TMP=%TEMP%\win10kit_pf_%RANDOM%.tmp"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $m=[int]((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1MB); if ($m -le 0) { exit 1 }; $i=[math]::Min([math]::Max([int]($m/2),2048),8192); $x=[math]::Min([math]::Max([int]($m*1.5),4096),16384); Write-Output ($i.ToString() + ' ' + $x.ToString())" > "%PF_TMP%" 2>nul
for /f "usebackq tokens=1,2" %%A in ("%PF_TMP%") do (
  set "PF_INIT=%%A"
  set "PF_MAX=%%B"
)
del "%PF_TMP%" >nul 2>&1
if not defined PF_INIT (
  echo     [警告] 无法读取物理内存，已跳过虚拟内存设置。
  set /a WARN+=1
  goto :PF_DONE
)
if not defined PF_MAX (
  echo     [警告] 虚拟内存参数计算失败，已跳过虚拟内存设置。
  set /a WARN+=1
  goto :PF_DONE
)
wmic computersystem set AutomaticManagedPagefile=False >nul 2>&1
if errorlevel 1 (
  echo     [警告] 关闭"自动管理分页文件"失败，虚拟内存未修改。
  set /a WARN+=1
  goto :PF_DONE
)
wmic pagefileset where "name='%SystemDrive%\\pagefile.sys'" set InitialSize=%PF_INIT%,MaximumSize=%PF_MAX% >nul 2>&1
if errorlevel 1 (
  echo     [警告] 设置分页文件大小失败，请在系统属性中手动设置。
  set /a WARN+=1
) else (
  echo     已设置：初始 %PF_INIT% MB / 最大 %PF_MAX% MB（重启后生效）。
)
:PF_DONE

:: ----------------------------------------------------------------
:: 3. 关闭 Windows Search 索引服务
::    作用：sc config 设为禁用 + net stop 立即停止
:: ----------------------------------------------------------------
echo [3/7] 关闭 Windows Search 索引服务 ...
sc config WSearch start= disabled >nul 2>&1
if errorlevel 1 (
  echo     [警告] 配置 Windows Search 失败（服务可能已被移除）。
  set /a WARN+=1
) else (
  net stop WSearch >nul 2>&1
  echo     已设为禁用，并尝试立即停止（重启后确定生效）。
)

:: ----------------------------------------------------------------
:: 4. 关闭遥测（DiagTrack 服务 + 相关计划任务）
::    注意：计划任务若不存在会报错，用 >nul 2>&1 忽略，不影响后续
:: ----------------------------------------------------------------
echo [4/7] 关闭遥测服务 DiagTrack 及相关计划任务 ...
sc config DiagTrack start= disabled >nul 2>&1
if errorlevel 1 (
  echo     [警告] 配置 DiagTrack 失败（服务可能已被移除）。
  set /a WARN+=1
) else (
  net stop DiagTrack >nul 2>&1
  echo     已设为禁用，并尝试立即停止（重启后确定生效）。
)

schtasks /Change /TN "Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Application Experience\PcaPatchDbTask" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Autochk\Proxy" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Feedback\Siuf\DmClient" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
echo     完成（不存在的计划任务已跳过）。

:: ----------------------------------------------------------------
:: 5. 关闭 OneDrive 开机自启（不卸载）
::    作用：删除 HKCU Run 里的 OneDrive 启动项，并结束当前进程
:: ----------------------------------------------------------------
echo [5/7] 关闭 OneDrive 开机自启（不卸载）...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v OneDrive /f >nul 2>&1
taskkill /f /im OneDrive.exe >nul 2>&1
echo     完成（若原本没有自启项则无变化）。

:: ----------------------------------------------------------------
:: 6. 电源计划切换为"高性能"
:: ----------------------------------------------------------------
echo [6/7] 切换电源计划为高性能（若机型支持）...
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
if errorlevel 1 (
  echo     [提示] 该机型未提供高性能电源计划，已保持当前电源计划（不影响其他优化）。
) else (
  echo     完成。
)

:: ----------------------------------------------------------------
:: 7. 关闭"快速启动"（兜底）
:: ----------------------------------------------------------------
echo [7/7] 关闭快速启动（休眠已关则已失效，此处兜底）...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1
if errorlevel 1 (
  echo     [警告] 写入 HiberbootEnabled 失败。
  set /a WARN+=1
) else (
  echo     完成。
)

echo.
echo ================================================================
if %WARN% GTR 0 (
  echo   执行结束，但有 %WARN% 项提示/警告，请查看上方 [警告]。
) else (
  echo   全部完成。
)
echo   请重启一次，让虚拟内存和电源计划完全生效。
echo   重启后再运行"装完验收.bat"生成报告。
echo ================================================================
pause
