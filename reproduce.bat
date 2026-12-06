@echo off
setlocal

cd /d "%~dp0notebooks"
if not exist "..\reports\executed" mkdir "..\reports\executed"

REM 1) Baselines -> reports\test_table.csv
python -m jupyter nbconvert --to notebook --execute "2.0-baseline.ipynb" ^
  --output-dir "..\reports\executed" ^
  --ExecutePreprocessor.timeout=-1 ^
  --ExecutePreprocessor.kernel_name=python3
if errorlevel 1 (
    echo FAILED: 2.0-baseline.ipynb
    pause
    exit /b 1
)

REM 2) Tuning, validation, final test evaluation, bootstrap CIs, diagnostics
python -m jupyter nbconvert --to notebook --execute "3.0-experiments.ipynb" ^
  --output-dir "..\reports\executed" ^
  --ExecutePreprocessor.timeout=-1 ^
  --ExecutePreprocessor.kernel_name=python3
if errorlevel 1 (
    echo FAILED: 3.0-experiments.ipynb
    pause
    exit /b 1
)

echo Done. Main table: reports\phase_results\main_results_table.csv
echo       Main figure: reports\phase_results\figures\main_results.png
pause