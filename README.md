# Predicting the Emotional Category of Songs

CSCI 3052U (Machine Learning I) course project.

Authors and Contributions: See [CONTRIBUTIONS.md](CONTRIBUTIONS.md).

AI usage: See [AI_USE.md](AI_USE.md).

## 1. Project Summary

We predict a song's emotion (6 balanced classes) from its genre and 7 numeric audio features (tempo, energy, danceability, loudness, acousticness, instrumentalness, valence) using 5,000 tracks. We compared a majority-class baseline, stratified random guessing, Logistic Regression, Linear SVM, RBF SVM, Random Forest, Extra Trees and HistGradientBoosting, with the top three models by validation Macro-F1 scored on a held-out test set. Every model stayed close to random guessing: the best test Macro-F1 was 0.1765 (Random Forest) against a random floor of 0.167 and a success target of 0.40.

## 2. Environment Setup

- **Python:** 3.13.9 (varied from run to run).
- **OS/hardware tested:** Windows 11 (hardware not recorded). The Random Forest test score was also reproduced exactly on Ubuntu 24.04 with Python 3.12.3 on a single CPU.
- **Install** (run from the repository root):

```bash
python -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements
```

`requirements` pins numpy 2.4.4, pandas 3.0.0 and scikit-learn 1.7.2, the versions recorded in `reports/phase_results/run_metadata.json`.

## 3. Data Setup

- **Source:** Kaggle, [Multimodal Music Genre and Emotion Dataset](https://www.kaggle.com/datasets/colabsss/multimodal-music-genre-and-emotion-dataset).
    - **License:** CC0 (Public Domain). More detail in [data/README.md](data/README.md).
- **No download is needed.** The 5,000-row CSV is already in the repository at `data/raw_dataset.csv`.
- **Preparation** happens inside the notebooks: `Track_ID` is dropped, duplicates and missing labels are removed (none were found), and the split is 64/16/20 stratified by emotion (3,200, 800, 1,000 tracks).

## 4. Main Result Regeneration

```bash
bash reproduce.sh        # macOS / Linux / Git Bash
```
 
```bat
reproduce.bat             # Windows (Command Prompt or PowerShell: .\reproduce.bat)
```

This executes `notebooks/2.0-baseline.ipynb` and then `notebooks/3.0-experiments.ipynb`. Executed copies are saved in `reports/executed/`, so the committed notebooks are not modified.
 
- **Fixed random seeds:** data split `random_state=42`, 5-fold shuffled CV seed 42, `RandomizedSearchCV` seed 42 (30 configurations per model), model seeds 42. The seed-stability check uses seeds 42, 123, 456, 789 and 2026.
- **Expected runtime:** `2.0-baseline.ipynb` takes about 10 seconds. `3.0-experiments.ipynb` takes several minutes, because the tuning, robustness, ablation and permutation-importance cells run many model fits. The logged model fits alone total about 1 minute on the authors' machine (`reports/phase_results/experiment_log.csv`), and the full notebook took over 5 minutes on a single-CPU Linux machine.
- **Output paths:**
  - Main table: `reports/phase_results/main_results_table.csv` (also `final_test_results.csv` and `bootstrap_confidence_intervals.csv`)
  - Main figure: `reports/phase_results/figures/main_results.png`
  - Test predictions: `reports/phase_results/final_test_predictions.csv`
  - Confusion matrices: `reports/phase_results/figures/confusion_matrices.png`
  - Baseline test scores: `reports/test_table.csv`
 
## 5. Expected Output
 
Test Macro-F1 on the 1,000 held-out tracks, with 95% bootstrap confidence intervals (`main_results_table.csv`):
 
| Model | Validation Macro-F1 | Test Macro-F1 | 95% CI |
|---|---|---|---|
| Random Forest | 0.1733 | 0.1765 | 0.153 to 0.200 |
| RBF SVM | 0.1774 | 0.1748 | 0.151 to 0.198 |
| HistGradientBoosting | 0.1766 | 0.1708 | 0.148 to 0.195 |
 
Baselines (`reports/test_table.csv`): majority class 0.0492, stratified random 0.1652, Logistic Regression 0.1742.
 
A successful run shows all three finalists between 0.17 and 0.18, every confidence interval including the random floor of 0.1667, and none reaching the 0.40 target.