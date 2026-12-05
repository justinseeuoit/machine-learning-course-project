#!/usr/bin/env bash
# Regenerates the main results table and figures.
# Usage (from the repository root):  bash reproduce.sh
set -euo pipefail

cd "$(dirname "$0")/notebooks"
OUT="../reports/executed"
mkdir -p "$OUT"

# 1) Baselines (majority class, stratified random, Logistic Regression, Linear SVM) -> reports/test_table.csv
jupyter nbconvert --to notebook --execute 2.0-baseline.ipynb \
    --output-dir "$OUT" --ExecutePreprocessor.timeout=-1

# 2) Tuning, validation, final test evaluation, bootstrap CIs, diagnostics -> reports/phase_results/
jupyter nbconvert --to notebook --execute 3.0-experiments.ipynb \
    --output-dir "$OUT" --ExecutePreprocessor.timeout=-1

echo "Done. Main table: reports/phase_results/main_results_table.csv"
echo "      Main figure: reports/phase_results/figures/main_results.png"