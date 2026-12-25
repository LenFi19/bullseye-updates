@echo off
rem Loads the newest Dartuvo, checks it and starts the installer.
rem Everything after the name of this file goes to the installer: /S installs without a window.
setlocal
if not defined DARTUVO_SOURCE set "DARTUVO_SOURCE=https://raw.githubusercontent.com/LenFi19/bullseye-updates"
rem Filled in by publish_update.py.
set "VERSION=0.15.1"
set "SUM=4f4d86fbb4323244014eb15e2bb0ba9c8192aa4ca5e84356be4b32339720f491"
set "PARTS=5"
set "FOLDER=%TEMP%\Dartuvo-%RANDOM%%RANDOM%"
mkdir "%FOLDER%"
if not exist "%FOLDER%\" goto failed
curl --version >nul 2>&1
if errorlevel 1 goto nocurl

echo Dartuvo %VERSION%
set PART=0
:next
set /a PART+=1
echo %PART%/%PARTS%
set "NUMBER=0%PART%"
set "NUMBER=%NUMBER:~-2%"
curl -fL --retry 3 --progress-bar "%DARTUVO_SOURCE%/v%VERSION%/Bullseye-Setup.exe.%NUMBER%" -o "%FOLDER%\part.%NUMBER%"
if errorlevel 1 goto failed
if not "%PART%"=="%PARTS%" goto next

rem The numbers have two digits, so this takes the parts in the right order.
type nul > "%FOLDER%\Dartuvo-Setup.exe"
for /l %%n in (101,1,199) do call :join %%n
certutil -hashfile "%FOLDER%\Dartuvo-Setup.exe" SHA256 > "%FOLDER%\sum.txt"
findstr /i "%SUM%" "%FOLDER%\sum.txt" >nul
if errorlevel 1 goto damaged

echo Installation / Installing ...
start "" /wait "%FOLDER%\Dartuvo-Setup.exe" %*
if errorlevel 1 goto failed
rmdir /s /q "%FOLDER%"
echo Fertig. / Done.
exit /b 0

:join
set "NUMBER=%1"
set "NUMBER=%NUMBER:~-2%"
if not exist "%FOLDER%\part.%NUMBER%" goto :eof
copy /b /y "%FOLDER%\Dartuvo-Setup.exe"+"%FOLDER%\part.%NUMBER%" "%FOLDER%\Dartuvo-Setup.exe" >nul
del "%FOLDER%\part.%NUMBER%"
goto :eof

:nocurl
echo curl fehlt. Lade Dartuvo im Browser: https://lenfi19.github.io/bullseye-updates/
echo curl is missing. Download Dartuvo in the browser instead.
rmdir /s /q "%FOLDER%"
exit /b 1

:damaged
echo Die Datei ist beschaedigt und wurde nicht gestartet. / The file is damaged and was not started.
rmdir /s /q "%FOLDER%"
exit /b 1

:failed
echo Das hat nicht geklappt. Internet pruefen und noch einmal versuchen.
echo That did not work. Check the internet and try again.
if exist "%FOLDER%\" rmdir /s /q "%FOLDER%"
exit /b 1
