@echo off
chcp 936 >nul
:: ================================================================
::  Windows 10 Enterprise LTSC 2019 - 装后一键优化
::  适用：Windows 10 Enterprise LTSC 2019 x64 通用环境
::  前提：必须先装好 .NET Framework 3.5（离线 DISM），再运行本脚本。
::        若先停用相关服务再装 .NET 3.5，DISM 可能失败/死锁。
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

echo ================================================================
echo   Windows 10 LTSC 2019 一键优化
echo   将执行：关休眠 / 固定虚拟内存 / 关搜索索引 / 关遥测
echo            关 OneDrive 自启 / 高性能电源 / 兜底关快速启动
echo ================================================================
echo.

:: ----------------------------------------------------------------
:: 1. 关闭休眠（powercfg -h off）
::    作用：删除 C:\hiberfil.sys，释放约等于内存 75%~100% 的空间（取决于物理内存大小）
::    为什么：台式机一般无需休眠，可释放系统盘空间
::    注意：关休眠后"快速启动"自动失效（快速启动依赖休眠文件）
:: ----------------------------------------------------------------
echo [1/7] 关闭休眠并删除 hiberfil.sys ...
powercfg -h off
echo     完成。

:: ----------------------------------------------------------------
:: 2. 虚拟内存设为固定值：C 盘 初始 1024MB / 最大 2048MB
::    作用：先关闭"自动管理"，再对 C 盘 pagefile 设固定大小
::    为什么：自动调整可能导致页面文件频繁变化；
::            内存较小时必须保留虚拟内存，不能完全关闭
:: ----------------------------------------------------------------
echo [2/7] 设置虚拟内存为固定 1024 / 2048 MB ...
wmic computersystem set AutomaticManagedPagefile=False >nul 2>&1
wmic pagefileset where "name='C:\\pagefile.sys'" set InitialSize=1024,MaximumSize=2048 >nul 2>&1
echo     完成（重启后生效）。

:: ----------------------------------------------------------------
:: 3. 关闭 Windows Search 索引服务
::    作用：sc config 设为禁用 + net stop 立即停止
::    为什么：索引服务会持续产生后台磁盘读写；
::            关掉能明显减少后台磁盘占用
:: ----------------------------------------------------------------
echo [3/7] 关闭 Windows Search 索引服务 ...
sc config WSearch start= disabled >nul 2>&1
net stop WSearch >nul 2>&1
echo     完成。

:: ----------------------------------------------------------------
:: 4. 关闭遥测（DiagTrack 服务 + 相关计划任务）
::    作用：禁用 DiagTrack，并禁用会偷偷上传数据的计划任务
::    为什么：DiagTrack 持续上传使用数据，占带宽和 CPU
::    注意：计划任务若不存在会报错，用 >nul 2>&1 忽略，不影响后续
:: ----------------------------------------------------------------
echo [4/7] 关闭遥测服务 DiagTrack 及相关计划任务 ...
sc config DiagTrack start= disabled >nul 2>&1
net stop DiagTrack >nul 2>&1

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
echo     完成。

:: ----------------------------------------------------------------
:: 5. 关闭 OneDrive 开机自启（不卸载）
::    作用：删除 HKCU Run 里的 OneDrive 启动项，并结束当前进程
::    为什么：OneDrive 常驻后台占网络/资源；只禁自启，需要时还能手动打开
::    注意：不卸载 OneDrive，不动它的文件
:: ----------------------------------------------------------------
echo [5/7] 关闭 OneDrive 开机自启（不卸载）...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v OneDrive /f >nul 2>&1
taskkill /f /im OneDrive.exe >nul 2>&1
echo     完成。

:: ----------------------------------------------------------------
:: 6. 电源计划切换为"高性能"
::    作用：powercfg -setactive 高性能 GUID
::    为什么：可避免 CPU 降频导致的卡顿
:: ----------------------------------------------------------------
echo [6/7] 切换电源计划为高性能 ...
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
echo     完成。

:: ----------------------------------------------------------------
:: 7. 关闭"快速启动"（兜底）
::    作用：把 HiberbootEnabled 写 0
::    说明：第 1 条 powercfg -h off 后快速启动通常已自动失效，
::          这里再显式写注册表，确保不会有人再打开
:: ----------------------------------------------------------------
echo [7/7] 关闭快速启动（休眠已关则已失效，此处兜底）...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1
echo     完成。

echo.
echo ================================================================
echo   全部完成。
echo   请重启一次，让虚拟内存和电源计划完全生效。
echo   重启后再运行"装完验收.bat"生成报告。
echo ================================================================
pause
