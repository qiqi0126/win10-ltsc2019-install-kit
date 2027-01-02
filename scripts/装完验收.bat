@echo off
chcp 936 >nul
:: ================================================================
::  Windows 10 Enterprise LTSC 2019 - 装后验收
::  用法：右键本文件 -> "以管理员身份运行"（部分硬件信息需要管理员）
::  输出：同目录下生成 验收报告.txt（ANSI/GBK 编码，含固件模式与磁盘分区样式）
:: ================================================================
title 装完验收

fltmc >nul 2>&1
if errorlevel 1 (
  echo [提示] 当前不是管理员，部分硬件信息可能读取不全。
  echo        建议右键选择"以管理员身份运行"。
  echo.
)

set "REPORT=%~dp0验收报告.txt"

echo 初始化验收报告... > "%REPORT%" 2>nul
if errorlevel 1 (
  echo [错误] 无法写入报告文件：
  echo   %REPORT%
  echo 请将 scripts 文件夹复制到可写目录（如桌面）后重试。
  pause
  exit /b 1
)

echo ================================================================ > "%REPORT%"
echo   Windows 10 Enterprise LTSC 2019 装后验收报告 >> "%REPORT%"
echo   生成时间: %date% %time% >> "%REPORT%"
echo   计算机名: %COMPUTERNAME% >> "%REPORT%"
echo   报告编码: ANSI/GBK（代码页 936，用记事本打开） >> "%REPORT%"
echo ================================================================ >> "%REPORT%"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 1. 系统版本：确认是 1809 / build 17763
:: ----------------------------------------------------------------
echo 【1】系统版本（确认 1809 / 17763（LTSC 2019）） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,BuildNumber | Format-List } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 1.5 硬件摘要与启动模式：CPU / 内存 / UEFI 或 Legacy / GPT 或 MBR
:: ----------------------------------------------------------------
echo 【1.5】硬件摘要与启动模式（CPU / 内存 / 固件模式 / 磁盘分区样式） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { $cs = Get-CimInstance Win32_ComputerSystem; Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors | Format-List; 'TotalPhysicalMemoryGB = ' + [math]::Round($cs.TotalPhysicalMemory / 1GB, 1); $fw = $env:firmware_type; if ([string]::IsNullOrWhiteSpace($fw)) { $fw = '未知' }; 'firmware_type = ' + $fw; Get-Disk | Select-Object Number,FriendlyName,PartitionStyle,BusType,Size | Format-Table -AutoSize } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 2. 驱动异常设备：列出 Status 不是 OK 的设备
:: ----------------------------------------------------------------
echo 【2】驱动异常设备（状态不是 OK 的设备；下表为空=正常） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { Get-PnpDevice -PresentOnly | Where-Object { $_.Status -ne 'OK' } | Select-Object Status,Class,FriendlyName | Format-Table -AutoSize } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 3. 显卡驱动：按实际硬件型号查看
:: ----------------------------------------------------------------
echo 【3】显示适配器（按实际硬件型号查看） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion,Status | Format-List } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 4. TRIM 状态：DisableDeleteNotify=0 表示已启用
:: ----------------------------------------------------------------
echo 【4】TRIM 状态（DisableDeleteNotify=0 表示已启用） >> "%REPORT%"
fsutil behavior query DisableDeleteNotify >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 5. 虚拟内存实际值（自动管理开关 + 设置值 + 当前使用量）
:: ----------------------------------------------------------------
echo 【5】虚拟内存（自动管理开关 / 设置值 / 当前使用量） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { $cs = Get-CimInstance Win32_ComputerSystem; 'AutomaticManagedPagefile = ' + $cs.AutomaticManagedPagefile; Get-CimInstance Win32_PageFileSetting | Select-Object Name,InitialSize,MaximumSize | Format-List; Get-CimInstance Win32_PageFileUsage | Select-Object Name,AllocatedBaseSize,CurrentUsage,PeakUsage | Format-List } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 6. 休眠文件是否已消失
:: ----------------------------------------------------------------
echo 【6】休眠文件检查 >> "%REPORT%"
if exist "%SystemDrive%\hiberfil.sys" (
  echo   [未通过] %SystemDrive%\hiberfil.sys 仍存在，休眠未关闭 >> "%REPORT%"
) else (
  echo   [通过] %SystemDrive%\hiberfil.sys 不存在，休眠已关闭 >> "%REPORT%"
)
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 7. 磁盘型号与接口
:: ----------------------------------------------------------------
echo 【7】磁盘型号与接口 >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { Get-CimInstance Win32_DiskDrive | Select-Object Model,InterfaceType,MediaType,Size | Format-List; Get-PhysicalDisk | Select-Object FriendlyName,MediaType,BusType,Size | Format-Table -AutoSize } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 7.5 磁盘分区与卷：单盘多分区 / 保留数据模式核对（只读）
:: ----------------------------------------------------------------
echo 【7.5】磁盘分区与卷（保留数据模式请核对 D/E 等非系统分区仍在） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { Get-Partition | Sort-Object DiskNumber,PartitionNumber | Select-Object DiskNumber,PartitionNumber,DriveLetter,Type,Size | Format-Table -AutoSize; Get-Volume | Where-Object { $_.DriveLetter } | Select-Object DriveLetter,FileSystemLabel,FileSystem,DriveType,Size,SizeRemaining | Format-Table -AutoSize } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 8. 网络连通性
:: ----------------------------------------------------------------
echo 【8】网络连通性 >> "%REPORT%"
echo --- ping 外网（www.baidu.com） --- >> "%REPORT%"
ping -n 2 www.baidu.com >> "%REPORT%" 2>&1
echo --- ipconfig 摘要 --- >> "%REPORT%"
ipconfig | findstr /C:"IPv4" /C:"默认网关" /C:"子网掩码" >> "%REPORT%" 2>&1
echo. >> "%REPORT%"

:: ----------------------------------------------------------------
:: 9. 激活状态（原始 LicenseStatus，不做判断）
:: ----------------------------------------------------------------
echo 【9】激活状态（LicenseStatus：1=已激活，其余=未激活/宽限期/通知等，按原文记录） >> "%REPORT%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { try { $p = Get-CimInstance SoftwareLicensingProduct | Where-Object { $_.PartialProductKey -and $_.ApplicationId -eq '55c92734-d682-4d71-983e-d6ec3f16059f' }; if ($p) { $p | Select-Object Name,Description,LicenseStatus | Format-List } else { '未找到 Windows 许可证记录，请手动运行 slmgr /xpr 查看。' } } catch { '[读取失败] ' + $_.Exception.Message } } | Out-String -Width 200 | Out-File -FilePath $env:REPORT -Append -Encoding Default"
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
