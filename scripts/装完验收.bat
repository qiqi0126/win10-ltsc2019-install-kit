@echo off
chcp 936 >nul
:: ================================================================
::  Windows 10 Enterprise LTSC 2019 - 装后验收
::  用法：右键本文件 -> "以管理员身份运行"（部分硬件信息需要管理员）
::  输出：同目录下生成 验收报告.txt
:: ================================================================
title 装完验收

fltmc >nul 2>&1
if errorlevel 1 (
  echo [提示] 当前不是管理员，部分硬件信息可能读取不全。
  echo        建议右键 -> "以管理员身份运行"。
  echo.
)

set "REPORT=%~dp0验收报告.txt"

echo ================================================================ > "%REPORT%"
echo   Windows 10 Enterprise LTSC 2019 装后验收报告 >> "%REPORT%"
echo   生成时间: %date% %time% >> "%REPORT%"
echo   计算机名: %COMPUTERNAME% >> "%REPORT%"
echo ================================================================ >> "%REPORT%"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 1. 系统版本：确认是 1809 / build 17763
:: ----------------------------------------------------------------
echo 【1】系统版本（确认 1809 / 17763（LTSC 2019）） >> "%REPORT%"
wmic os get Caption,Version,BuildNumber /value >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 2. 驱动异常设备：列出 Status 不是 OK 的设备
:: ----------------------------------------------------------------
echo 【2】驱动异常设备（Problem 设备；下表为空=正常） >> "%REPORT%"
powershell -NoProfile -Command "Get-PnpDevice -PresentOnly | Where-Object {$_.Status -ne 'OK'} | Select-Object Status,Class,FriendlyName | Format-Table -AutoSize" >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 3. 显卡驱动：按实际硬件型号查看
:: ----------------------------------------------------------------
echo 【3】显示适配器（按实际硬件型号查看） >> "%REPORT%"
wmic path win32_VideoController get Name,DriverVersion,Status /value >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 4. TRIM 状态：DisableDeleteNotify=0 表示已启用
:: ----------------------------------------------------------------
echo 【4】TRIM 状态（DisableDeleteNotify=0 表示已启用） >> "%REPORT%"
fsutil behavior query DisableDeleteNotify >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 5. 虚拟内存实际值
:: ----------------------------------------------------------------
echo 【5】虚拟内存实际值 >> "%REPORT%"
wmic pagefile list /format:list >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 6. 休眠文件是否已消失
:: ----------------------------------------------------------------
echo 【6】休眠文件检查 >> "%REPORT%"
if exist "C:\hiberfil.sys" (
  echo   [未通过] C:\hiberfil.sys 仍存在，休眠未关闭 >> "%REPORT%"
) else (
  echo   [通过] C:\hiberfil.sys 不存在，休眠已关闭 >> "%REPORT%"
)
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 7. 磁盘型号与接口
:: ----------------------------------------------------------------
echo 【7】磁盘型号与接口 >> "%REPORT%"
wmic diskdrive get Model,InterfaceType,MediaType,Size /value >> "%REPORT%" 2>&1
powershell -NoProfile -Command "Get-PhysicalDisk | Select-Object FriendlyName,MediaType,BusType,Size | Format-Table -AutoSize" >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 8. 网络连通性
:: ----------------------------------------------------------------
echo 【8】网络连通性 >> "%REPORT%"
echo --- ping 外网 --- >> "%REPORT%"
ping -n 2 www.baidu.com >> "%REPORT%" 2>&1
echo --- ipconfig 摘要 --- >> "%REPORT%"
ipconfig | findstr /C:"IPv4" /C:"默认网关" /C:"子网掩码" >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 9. 激活状态（原文记录，不做判断）
:: ----------------------------------------------------------------
echo 【9】激活状态（原文记录，不做判断） >> "%REPORT%"
cscript //nologo %SystemRoot%\System32\slmgr.vbs /xpr >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

echo ================================================================ >> "%REPORT%"
echo   报告结束 >> "%REPORT%"
echo ================================================================ >> "%REPORT%"

echo.
echo ================================================================
echo   验收完成，报告已生成：
echo   %REPORT%
echo ================================================================
echo   验收报告仅保存在本机，请自行留存。
pause
