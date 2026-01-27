# Analysis Scripts

## Overview

This folder contains R scripts for the weapon classification pipeline. Scripts are numbered to indicate execution order.

## Analysis Pipeline

### Phase 1: Data Preparation

| Script | Description |
|--------|-------------|
| `01_data_preparation.Rmd` | Load raw Excel data, clean, and export to CSV |

### Phase 2: Classification

| Script | Description |
|--------|-------------|
| `02_classification.Rmd` | **Primary script** - Gold-standard classification with UDPipe and hybrid fuzzy matching |
| `02a_build_lexicon.Rmd` | Build initial lexicon from WordNet and NIBRS |
| `02b_classification.Rmd` | Base classification with initial lexicon |
| `02c_lexicon_expansion.Rmd` | Expand lexicon with improvised weapons |
| `02d_enhanced_classification.Rmd` | Add context extraction and unknown decomposition |

**Note:** `02_classification.Rmd` is the comprehensive gold-standard pipeline that supersedes `02a`-`02d` for final results.

### Document Generation

| Script | Input | Output |
|--------|-------|--------|
| `generate_codebook.R` | `codebook/weapon_classification_codebook.md` | `.docx`, `.pdf` |
| `generate_lexicon.R` | `lexicon/lexicon_methodology.md` | `.docx`, `.pdf` |
| `generate_technical_report.R` | `proposal/technical_report.md` | `.docx`, `.pdf` |
| `generate_supplementary_methods.R` | `proposal/supplementary_methods.md` | `.docx`, `.pdf` |

## Recommended Execution Order

```r
# 1. Prepare data
rmarkdown::render("script/01_data_preparation.Rmd")

# 2. Run gold-standard classification
rmarkdown::render("script/02_classification.Rmd")

# 3. Generate documentation (optional)
source("script/generate_codebook.R")
source("script/generate_lexicon.R")
source("script/generate_technical_report.R")
source("script/generate_supplementary_methods.R")
```

## Key Dependencies

All scripts use `here::here()` for portable paths. Required packages:

- **tidyverse**: Data manipulation
- **udpipe**: Context-aware lemmatization (Universal Dependencies)
- **stringdist**: Jaro-Winkler and Levenshtein fuzzy matching
- **here**: Cross-platform path management
- **officer**: Word document generation
- **flextable**: Table formatting
- **irr**: Inter-rater reliability metrics
- **readxl**: Excel file import

## Output Location

All analysis outputs are saved to `output/`:

- `weapon_classification_results.csv` - Main results
- `weapon_classification_results.docx` - Formatted Word document
- `validation_sample.csv` - Sample for inter-rater reliability

## Notes

- Scripts automatically download the UDPipe model on first run (saved to `models/`)
- All paths use `here()` for GitHub portability
- Raw data files are not committed; see `data/README_data.md`
