@echo off
REM Gera morfologia_matematica.exe nesta pasta (src\).
g++ -O2 -std=c++17 "%~dp0morfologia_matematica.cpp" -o "%~dp0morfologia_matematica.exe" -lcomdlg32 -lgdi32
if %ERRORLEVEL% neq 0 (
  echo Falha na compilacao.
  exit /b 1
)
echo OK: src\morfologia_matematica.exe gerado.
