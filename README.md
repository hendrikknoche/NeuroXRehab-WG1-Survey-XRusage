# XR survey analysis (REDCap PID 11800)

Scripts for the NeuroXRehab survey "XR technologies use for SN after ABI".

## Folder layout

```
.
├── make_SurveyToClaude.R
├── prepare_xr_survey.R
├── analyse_xr_survey.R
├── comment_themes.py
└── data/                      # excluded from git: all inputs and outputs
    ├── XR_survey_raw_export.csv
    ├── xr_survey_value_labels.csv
    ├── xr_survey_export_columns.csv
    └── xr_survey_data_dictionary.csv
```

Run every script from the repository root. Each one reads from and writes to `data/` (set by `data_dir` at the top of the R scripts and `DATA` in the Python script). Make sure `.gitignore` contains:

```
data/
```

## Order of scripts

**1. `make_SurveyToClaude.R`: remove identifying fields**
- In: `data/XR_survey_raw_export.csv`, the REDCap "CSV / Microsoft Excel (raw data)" export. Change `raw_file` if your export has another name.
- Drops `email_int`, `studies` and `redcap_survey_identifier`.
- Out: `data/SurveyToClaude.csv`.

**2. `prepare_xr_survey.R`: label and clean**
- In: the de-identified file (`raw_file`, currently `data/SurveyAnon.csv`; point it at `data/SurveyToClaude.csv` or rename the file), `xr_survey_value_labels.csv`, `xr_survey_export_columns.csv`.
- Turns codes into labelled factors and checkboxes into TRUE/FALSE, and adds derived variables (`xr_user`, `experience_cat`, `familiarxr_short`) and data-quality flags.
- Out: `data/xr_survey_clean.rds`, `data/xr_survey_checkbox_long.csv`.

**3. `analyse_xr_survey.R`: first run**
- Produces all results except the comment themes, plus `data/xr_survey_free_text.csv`, which step 4 needs.

**4. `comment_themes.py`: code the comments (Python 3)**
- In: `data/xr_survey_free_text.csv`.
- Assigns the substantive comments from 3.2 and 3.7 to eight themes. The coding is listed in the script and can be edited.
- Out: `data/xr_survey_comment_themes.csv`.

**5. `analyse_xr_survey.R`: second run**
- Adds the comment themes.
- Out: `data/xr_survey_results.json` (all tables) and `data/dashboard/*.json` (the summary tables behind the online overview page).

## Requirements

- R with `dplyr`, `tidyr`, `readr`, `purrr`, `tibble`, `jsonlite`, `rlang`.
- Python 3 (standard library only).
- R in a UTF-8 locale. This is the default on macOS. On Linux, set `LANG=C.UTF-8` if the device keywords give a regex error.

## Reference files in `data/`

- `xr_survey_data_dictionary.csv`: the codebook in REDCap data dictionary format.
- `xr_survey_value_labels.csv`: one row per code and label.
- `xr_survey_export_columns.csv`: every column in the raw export, with its question and option text.

