# Supplementary Methods: Weapon Classification in Sexual Assault Cases

---

## S1. Overview

This supplement describes the methodology for classifying free-text weapon descriptions from forensic medical examination records into standardized categories aligned with FBI NIBRS Data Element 13.

---

## S2. Classification Framework

Weapon descriptions were classified into five mutually exclusive categories:

| Category | NIBRS Codes | Examples |
|----------|-------------|----------|
| Firearm | 11-15 | Gun, pistol, rifle, shotgun, handgun |
| Knife/Sharp | 20 | Knife, blade, scissors, razor, broken bottle |
| Blunt Object | 30 | Bat, hammer, brick, pipe, club |
| Other/Personal Force | 40, 50, 65, 70 | Hands, fists, strangulation, drugs |
| Unknown/Not Recorded | 90 | Unknown, refused, see history, missing |

---

## S3. Lexicon Construction

A weapon classification lexicon was constructed from authoritative sources to ensure generalizability and reproducibility.

### S3.1 Sources

1. FBI NIBRS Data Element 13 (category definitions)
2. Princeton WordNet 3.1 (systematic lexical expansion)
3. NHANES response codes (missing data patterns)
4. Clinical documentation standards (cross-reference patterns)

### S3.2 WordNet Extraction

For each category, root synsets were identified and complete hyponym trees extracted:

- Firearm: gun.n.01, handgun.n.01, rifle.n.01, shotgun.n.01
- Knife/Sharp: knife.n.01, blade.n.01, sword.n.01
- Blunt Object: club.n.05, bludgeon.n.01, bat.n.05

### S3.3 Lexicon Size

The final lexicon contains 429 base terms plus 47 expansion terms for improvised weapons (total: 476 terms).

---

## S4. Classification Algorithm

### S4.1 Text Preprocessing

1. Convert to lowercase
2. Remove quotation marks (all types)
3. Remove special characters
4. Collapse whitespace

### S4.2 Lemmatization

Morphological normalization was performed using UDPipe with the English Web Treebank (EWT) model (Straka & Straková, 2017). This context-aware approach uses part-of-speech tagging to disambiguate polysemous terms, representing the gold standard for lemmatization in the Universal Dependencies framework (Nivre et al., 2020).

### S4.3 Multi-Stage Matching Procedure

Classification proceeded through four stages:

| Stage | Method | Threshold | Captured |
|-------|--------|-----------|----------|
| 1 | Exact match (preprocessed) | — | 87.0% |
| 2 | Exact match (lemmatized) | — | 1.6% |
| 3 | Jaro-Winkler similarity | ≥ 0.85 | 7.6% |
| 4 | Levenshtein distance | ≤ 2 | 1.7% |

The Jaro-Winkler threshold (0.85) was selected based on empirical validation in clinical record linkage (Grannis et al., 2004). The Levenshtein threshold (≤2) captures common clinical misspellings (Cohen et al., 2003).

### S4.4 Precedence

When multiple categories match: Firearm > Knife/Sharp > Blunt Object > Other/Personal Force > Unknown

---

## S5. Enhanced Classification

### S5.1 Weapon Use Context

Four context categories were extracted via pattern matching:

| Context | Definition | Example Patterns |
|---------|------------|------------------|
| Used | Weapon caused harm | "shot me," "stabbed," "cut me" |
| Threatened | Weapon shown or verbally threatened | "pointed," "threatened," "aimed" |
| Present | Weapon present but not used | "had one," "on the bed," "didn't use" |
| Implicit | Context not specified | Default when no patterns match |

### S5.2 Unknown Decomposition

The Unknown category was decomposed into subcategories:

| Subcategory | Definition | Example Patterns |
|-------------|------------|------------------|
| True Unknown | Patient does not know | "don't know," "can't remember" |
| None/Denied | Patient denies weapon | "none," "no weapon," "denied" |
| Documentation Artifact | Cross-reference | "see history," "see note" |
| Potential Weapon | Weapon suggested but unclassifiable | "something metal," "the thing" |

---

## S6. Validation

### S6.1 Inter-Rater Reliability

A stratified random sample of 100 descriptions (20 per category) was created for independent classification. Cohen's Kappa will be calculated upon completion.

### S6.2 Sensitivity Analysis

Prevalence bounds were calculated:

- Conservative (known weapons only): 56.7%
- Liberal (including Potential Weapon): 58.6%
- Uncertainty: 1.9 percentage points

---

## S7. Software and Reproducibility

All analyses were conducted in R (version 4.x) using:

- tidyverse (data manipulation)
- udpipe (context-aware lemmatization with Universal Dependencies)
- stringdist (Jaro-Winkler and Levenshtein fuzzy matching)
- here (portable cross-platform path management)
- readxl (Excel import)
- irr (inter-rater reliability metrics)

The UDPipe English-EWT model is stored in the `models/` subfolder to ensure identical lemmatization across systems and time points.

Scripts are available as R Markdown files for full reproducibility.

---

## S8. References

- Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration on the Web*, 73-78.

- FBI CJIS. (2021). NIBRS User Manual. U.S. Department of Justice.

- Fellbaum, C. (1998). WordNet: An electronic lexical database. MIT Press.

- Grannis, S.J., Overhage, J.M., & McDonald, C.J. (2004). Real world performance of approximate string comparators for use in patient matching. *Studies in Health Technology and Informatics*, 107(Pt 1), 43-47.

- Miller, G. A. (1995). WordNet: A lexical database for English. Communications of the ACM, 38(11), 39-41.

- Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*, 4034-4043.

- Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99.


