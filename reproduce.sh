#!/usr/bin/env bash
# Regenerates the main results table and figures.
# Usage (from the repository root):  bash reproduce.sh
set -euo pipefail

cd "$(dirname "$0")/notebooks"
OUT="../reports/executed"
mkdir -p "$OUT"

# Pick a Python interpreter (python3 on Linux/macOS, python on some setups)
PY="$(command -v python3 || command -v python)"

run_notebook() {
    local nb="$1"
    if ! "$PY" -m jupyter nbconvert --to notebook --execute "$nb" \
            --output-dir "$OUT" \
            --ExecutePreprocessor.timeout=-1 \
            --ExecutePreprocessor.kernel_name=python3; then
        echo "FAILED: $nb" >&2
        exit 1
    fi
}

# 1) Baselines (majority class, stratified random, Logistic Regression, Linear SVM) -> reports/test_table.csv
run_notebook "2.0-baseline.ipynb"

# 2) Tuning, validation, final test evaluation, bootstrap CIs, diagnostics -> reports/phase_results/
run_notebook "3.0-experiments.ipynb"

echo "Done. Main table: reports/phase_results/main_results_table.csv"
echo "      Main figure: reports/phase_results/figures/main_results.png"