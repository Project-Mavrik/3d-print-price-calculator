@echo off
setlocal
title Print price calculator setup
set "SCRIPT=%~dp0price.pyw"
set "LINKDIR=%LOCALAPPDATA%\Microsoft\WindowsApps"
set "PYW="

if not exist "%SCRIPT%" goto noscript

rem Find a Python that has tkinter (the window toolkit)
for /f "delims=" %%P in ('py -3 -c "import tkinter,sys,os;print(os.path.join(os.path.dirname(sys.executable),'pythonw.exe'))" 2^>nul') do set "PYW=%%P"
if defined PYW if exist "%PYW%" goto found
set "PYW="
for /f "delims=" %%P in ('python -c "import tkinter,sys,os;print(os.path.join(os.path.dirname(sys.executable),'pythonw.exe'))" 2^>nul') do set "PYW=%%P"
if defined PYW if exist "%PYW%" goto found
goto nopython

:found
rem Put a shortcut named "price" in a folder that Win+R searches
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:LINKDIR+'\price.lnk'); $s.TargetPath=$env:PYW; $s.Arguments=[char]34+$env:SCRIPT+[char]34; $s.WorkingDirectory=$env:USERPROFILE; $s.Save()"
if errorlevel 1 goto failed
where price.lnk >nul 2>nul
if errorlevel 1 goto notonpath
echo Done. Press Win+R, type  price  and press Enter.
echo Keep this folder where it is. If you move it, run setup again.
start "" "%LINKDIR%\price.lnk"
goto end

:noscript
echo price.pyw must be in the same folder as this setup file.
goto end
:nopython
echo Python was not found. Install it from https://www.python.org/downloads/ and run setup again.
goto end
:failed
echo The shortcut could not be created. The error is above.
goto end
:notonpath
echo The shortcut was made, but Windows does not search this folder:
echo %LINKDIR%
echo So Win+R will not find "price". Double-click price.pyw to open the calculator instead.
:end
echo.
pause
