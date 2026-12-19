@echo off
setlocal EnableExtensions
rem HoD custom weapons: applies the patches in this folder to your own game files. Nothing from the game is in this download.
rem Usage: install.bat            (asks for your RPCS3 folder)
rem        install.bat "E:\Games\RPCS3"
title HoD custom weapons - install
set "RPCS3=%~1"
if defined RPCS3 goto gotpath
echo Enter the folder where RPCS3 is installed (the one that contains dev_hdd0), for example  E:\Games\RPCS3
set /p "RPCS3=RPCS3 folder: "
:gotpath
if not defined RPCS3 goto nopath
set "RPCS3=%RPCS3:"=%"
if "%RPCS3:~-1%"=="\" set "RPCS3=%RPCS3:~0,-1%"
set "USRDIR=%RPCS3%\dev_hdd0\game\NPUB30505\USRDIR"
set "HERE=%~dp0"
set "LOG=%HERE%patch_log.txt"
set "FLIPS="
if exist "%HERE%flips.exe" set "FLIPS=%HERE%flips.exe"
if not defined FLIPS where flips >nul 2>nul && set "FLIPS=flips"
if not defined FLIPS goto noflips
if not exist "%USRDIR%\dlc\dlc16_player_fuma\data\item" goto nofuma
echo Patching %USRDIR%
echo Close RPCS3 first. Press any key to continue, or close this window to cancel.
pause >nul
echo HoD custom weapons install > "%LOG%"
set /a OK=0
set /a FAIL=0
set /a SKIP=0
call :p "dlc\dlc16_player_fuma\data\item\weaponset_dlc16.dat" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_en.txrc" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_de.txrc" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_es.txrc" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_fr.txrc" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_it.txrc" ""
call :p "dlc\dlc16_player_fuma\data\text\textres16_ja.txrc" ""
call :p "data\gimmick\icon\icon00_weapon.dds" ""
call :p "data\player\player_default.def" ""
call :p "dlc\dlc11_player_julius\data\player\player_julius.def" ""
call :p "dlc\dlc13_player_richter\data\player\player_richter.def" ""
call :p "dlc\dlc14_player_yoko\data\player\player_yoko.def" ""
call :p "dlc\dlc15_player_simon\data\player\player_simon.def" ""
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0c.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0d.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0e.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0f.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0g.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0h.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0i.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0j.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0k.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0l.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_ram0m.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wp4a.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wp4b.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wp4c.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb0.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb1.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb2.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb3.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb4.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb5.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb6.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb7.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb8.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpb9.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpba.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpbb.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpbc.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpbd.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpbe.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpbf.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpc0.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpc1.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpc2.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpc3.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpc4.col" "data\opd\weapon\wp\c_wp74.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpcd.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpce.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpcf.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd0.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd1.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd2.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd3.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd4.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd5.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd6.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd7.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd8.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpd9.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpda.col" "data\opd\weapon\wp\c_wp65.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpdb.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpdc.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpdd.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpde.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpdf.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpe0.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpe1.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpe2.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpe3.col" "data\opd\weapon\wp\c_wpa5.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\c_wpe4.col" "data\opd\weapon\wp\c_wp75.col"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0c.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0d.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0e.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0f.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0g.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0h.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0i.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0j.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0k.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0l.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_ram0m.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wp4a.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wp4b_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wp4b_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wp4b_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wp4c.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb0.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb1_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb1_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb1_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb2.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb3.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb4_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb4_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb4_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb5.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb6.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb7_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb7_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb7_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb8.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpb9.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpba_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpba_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpba_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbb.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbc.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbd_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbd_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbd_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbe.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpbf.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc0_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc0_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc0_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc1.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc2.csr" "data\opd\weapon\wp\f_wp75.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc3_00.csr" "data\opd\weapon\wp\f_wpa9_00.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc3_01.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc3_02.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpc4.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpcd.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpce.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpcf.csr" "data\opd\weapon\wp\f_wpa9_01.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd0.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd1.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd2.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd3.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd4.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd5.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd6.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd7.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd8.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpd9.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpda.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpdb.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpdc.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpdd.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpde.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpdf.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpe0.csr" "data\opd\weapon\wp\f_wp74.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpe1.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpe2.csr" "data\opd\weapon\wp\f_wpa9_02.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpe3.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\f_wpe4.csr" "data\opd\weapon\wp\f_wp65.csr"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4a.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4b.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4c.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4d.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4e.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wp4f.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb0.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb1.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb2.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb3.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb4.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb5.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb6.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb7.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb8.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpb9.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpba.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpbb.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpbc.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpbd.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpbe.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpbf.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc0.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc1.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc2.opd" "data\opd\weapon\wp\p_wp75.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc3.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc4.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc5.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc6.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc7.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc8.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpc9.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpca.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpcb.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpcc.opd" "data\opd\weapon\wp\p_wpa0.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpcd.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpce.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpcf.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd0.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd1.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd2.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd3.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd4.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd5.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd6.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd7.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd8.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpd9.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpda.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpdb.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpdc.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpdd.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpde.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpdf.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe0.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe1.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe2.opd" "data\opd\weapon\wp\p_wpa9.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe3.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe4.opd" "data\opd\weapon\wp\p_wp74.opd"
call :p "dlc\dlc16_player_fuma\data\opd\weapon\wp\p_wpe5.opd" "data\opd\weapon\wp\p_wp74.opd"
echo.
echo Patched %OK% files, %SKIP% skipped (DLC not installed), %FAIL% failed.
if %FAIL% GTR 0 echo Failed files are listed in patch_log.txt. A failure usually means that file is not the original game file.
pause
exit /b 0

:p
set "REL=%~1"
set "SRCREL=%~2"
set "PATCH=%HERE%patches\RPCS3\dev_hdd0\game\NPUB30505\USRDIR\%REL%.bps"
set "DST=%USRDIR%\%REL%"
if "%SRCREL%"=="" goto same
set "SRC=%USRDIR%\%SRCREL%"
if not exist "%SRC%" goto skip
if exist "%DST%" del "%DST%"
goto run
:same
if not exist "%DST%" if not exist "%DST%.hodcw.bak" goto skip
if not exist "%DST%.hodcw.bak" copy /y "%DST%" "%DST%.hodcw.bak" >nul
set "SRC=%DST%.hodcw.bak"
if exist "%DST%" del "%DST%"
:run
echo %REL% >> "%LOG%"
start /wait /b "" "%FLIPS%" --apply "%PATCH%" "%SRC%" "%DST%" >> "%LOG%" 2>&1
if errorlevel 1 goto bad
if not exist "%DST%" goto bad
set /a OK+=1
exit /b 0
:bad
set /a FAIL+=1
echo FAILED: %REL%
echo FAILED >> "%LOG%"
if "%SRCREL%"=="" if exist "%DST%.hodcw.bak" copy /y "%DST%.hodcw.bak" "%DST%" >nul
exit /b 0
:skip
set /a SKIP+=1
exit /b 0

:noflips
echo Floating IPS (flips.exe) was not found.
echo Download it from https://github.com/Alcaro/Flips (Releases) and put flips.exe in this folder, next to install.bat.
pause
exit /b 1
:nofuma
echo The Fuma DLC folder was not found under %USRDIR%
echo Check that you entered the folder that contains dev_hdd0, and that the Fuma DLC is installed.
pause
exit /b 1
:nopath
echo No folder entered.
pause
exit /b 1
