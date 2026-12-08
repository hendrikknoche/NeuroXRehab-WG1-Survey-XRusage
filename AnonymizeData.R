# AnonymizeData.R
# Removes identifying fields from the raw REDCap export and saves
# SurveyToClaude.csv (raw codes kept, so the data dictionary files still apply).

library(dplyr)
library(readr)

# All data files live in data/ (excluded from git)
data_dir <- "data"
dp <- function(f) file.path(data_dir, f)

raw_file <- dp("data/survey.csv")   # <- change to your export's file name

identifying <- c(
  "email_int",                 # 4.1 e-mail for interview contact
  "studies",                   # 4.2 name, institution, e-mail for trial sites
  "redcap_survey_identifier"   # REDCap participant identifier, if present
)

survey <- read_csv(raw_file, col_types = cols(.default = col_character()))

survey %>%
  select(-any_of(identifying)) %>%
  write_csv(dp("data/SurveyAnon.csv"), na = "")

# Quick check: none of the identifying columns are left
stopifnot(!any(identifying %in% names(read_csv(dp("data/SurveyAnon.csv"),
                                               n_max = 0, show_col_types = FALSE))))
message("SurveyAnon.csv: ", nrow(survey), " records, ",
        ncol(survey) - sum(identifying %in% names(survey)), " columns")
