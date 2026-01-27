# Weapon Classification in Forensic Medical Examination Records

## Overview

This project implements a gold-standard NLP pipeline for classifying free-text weapon descriptions from forensic medical examination records of sexual assault cases into standardized FBI NIBRS categories.

## Project Structure

```
weapon/
├── codebook/                 # Classification codebook and definitions
│   ├── weapon_classification_codebook.md
│   ├── weapon_classification_codebook.docx
│   └── weapon_classification_codebook.pdf
├── data/                     # Data inputs (NOT included - see data/README_data.md)
│   ├── raw/                  # Original data files
│   └── processed/            # Cleaned data ready for analysis
├── lexicon/                  # Weapon classification lexicon
│   ├── weapon_lexicon.csv
│   ├── lexicon_methodology.md
│   ├── lexicon_methodology.docx
│   └── lexicon_methodology.pdf
├── models/                   # Pre-trained NLP models
│   ├── english-ewt-ud-2.5-191206.udpipe
│   └── README.md
├── output/                   # Analysis outputs (tables, validation files)
├── proposal/                 # Technical documentation
│   ├── technical_report.md
│   ├── technical_report.docx
│   ├── technical_report.pdf
│   ├── supplementary_methods.md
│   ├── supplementary_methods.docx
│   └── supplementary_methods.pdf
├── script/                   # Analysis scripts
│   ├── 01_data_preparation.Rmd
│   ├── 02_classification.Rmd      # Gold-standard classification pipeline
│   ├── 02a_build_lexicon.Rmd
│   ├── 02b_classification.Rmd
│   ├── 02c_lexicon_expansion.Rmd
│   ├── 02d_enhanced_classification.Rmd
│   ├── generate_codebook.R
│   ├── generate_lexicon.R
│   ├── generate_technical_report.R
│   └── generate_supplementary_methods.R
├── .gitignore
├── .here                     # Project root marker for here() package
└── README.md                 # This file
```

## Classification Framework

Weapon descriptions are classified into five mutually exclusive categories aligned with FBI NIBRS Data Element 13:

| Category | NIBRS Codes | Description |
|----------|-------------|-------------|
| Firearm | 11-15 | Guns, pistols, rifles, shotguns |
| Knife/Sharp | 20 | Knives, cutting instruments, sharp objects |
| Blunt Object | 30 | Clubs, hammers, blunt instruments |
| Other/Personal Force | 35, 40, 50, 60, 65, 70 | Personal weapons, poison, drugs, asphyxiation |
| Unknown/Not Recorded | 90 | Unknown, missing, or cross-reference responses |

## Methodology

The classification pipeline implements gold-standard NLP practices:

1. **Lemmatization:** UDPipe with English Web Treebank model (Straka & Straková, 2017)
   - Context-aware lemmatization using Universal Dependencies framework

2. **Multi-Stage Matching:**
   - Stage 1: Exact match on preprocessed text (87% of classifications)
   - Stage 2: Exact match on lemmatized text (1.6%)
   - Stage 3: Jaro-Winkler similarity ≥ 0.85 (7.6%)
   - Stage 4: Levenshtein distance ≤ 2 (1.7%)

3. **Lexicon Construction:** Systematic extraction from Princeton WordNet 3.1

## Data Privacy

**IMPORTANT:** Raw forensic medical examination data is NOT included due to confidentiality requirements. See `data/README_data.md` for data access information.

## Requirements

- R >= 4.0.0
- Required packages: tidyverse, udpipe, stringdist, here, officer, flextable, irr, readxl

## Usage

```r
# Run the main classification pipeline
rmarkdown::render("script/02_classification.Rmd")

# Generate documentation outputs
source("script/generate_codebook.R")
source("script/generate_lexicon.R")
source("script/generate_technical_report.R")
source("script/generate_supplementary_methods.R")
```

## Key References

- FBI CJIS. (2021). NIBRS User Manual. U.S. Department of Justice.
- Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *CoNLL 2017 Shared Task*, 88-99.
- Miller, G.A. (1995). WordNet: A lexical database for English. *Communications of the ACM*, 38(11), 39-41.
- Cohen, W.W., et al. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop*.

## License

This project is licensed under the MIT License.
