@echo off
setlocal
set "HERE=%~dp0"
if "%~1"=="" (
  echo Keo tha THU MUC vao file SPLIT-FOLDER.bat nay.
  echo Ket qua: ten-thu-muc.7z.001, .002... moi part 1.5 GB, nam canh thu muc goc.
  pause
  exit /b 1
)
if not exist "%HERE%7z.exe" (
  echo Thieu 7z.exe - hay giai nen day du file zip roi chay lai.
  pause
  exit /b 1
)
set "SRC=%~1"
for %%I in ("%SRC%") do set "NAME=%%~nxI"
for %%I in ("%SRC%") do set "PARENT=%%~dpI"
set "OUT=%PARENT%%NAME%.7z"
"%HERE%7z.exe" a -t7z -mx=1 -mmt=on -v1500m "%OUT%" "%SRC%"
if errorlevel 1 (
  echo LOI khi nen. Kiem tra dung luong dia roi chay lai.
  pause
  exit /b 1
)
echo.
echo Xong. Cac part nam o %PARENT%
echo   %NAME%.7z.001 , %NAME%.7z.002 ...
echo Keo het cac part vao panel Files cua Colab, notebook tu ghep va giai nen.
pause
