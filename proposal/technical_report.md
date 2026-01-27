# Weapon Classification in Forensic Medical Examination Records: Technical Report

## A Systematic Approach to Categorizing Free-Text Weapon Descriptions in Sexual Assault Cases

Date: January 2026

Author: Mario Morales

---

## Abstract

This technical report documents a systematic methodology for classifying free-text weapon descriptions from forensic medical examination records of sexual assault cases into standardized categories aligned with the Federal Bureau of Investigation's National Incident-Based Reporting System (NIBRS). The analysis processed 1,571 cases containing 759 unique weapon descriptions, achieving classification of 56.7% of cases into defined weapon categories (Firearm, Knife/Sharp, Blunt Object, Other/Personal Force), with the remaining 43.3% categorized as Unknown/Not Recorded. The methodology emphasizes generalizability, reproducibility, and transparency through the use of authoritative lexical sources, standardized coding frameworks, and comprehensive documentation. Enhanced analyses include weapon use context extraction (Used, Threatened, Present, Implicit) and decomposition of the Unknown category into meaningful subcategories (True Unknown, Documentation Artifact, Potential Weapon, None/Denied). All analytical scripts and outputs are provided for full reproducibility.

---

## 1. Introduction

### 1.1 Background

Sexual assault is a prevalent public health concern with significant physical, psychological, and social consequences for survivors. Forensic medical examinations conducted following sexual assault incidents collect detailed information about the assault, including the presence, type, and use of weapons. Understanding weapon involvement in sexual assault cases is critical for characterizing the nature and severity of these crimes, informing prevention strategies, and supporting clinical and legal responses.

Weapon data collected during forensic examinations are typically recorded as free-text descriptions by clinical staff, capturing the survivor's account in their own words. While this approach preserves important contextual detail, it presents challenges for systematic analysis, as descriptions vary in terminology, specificity, and completeness. Converting these free-text descriptions into standardized categorical variables enables quantitative analysis of weapon prevalence patterns.

### 1.2 Objectives

The primary objectives of this analysis were to:

1. Develop a systematic, reproducible methodology for classifying free-text weapon descriptions into standardized categories

2. Construct a comprehensive weapon classification lexicon from authoritative sources that is generalizable beyond the specific dataset

3. Apply the lexicon to classify weapon descriptions and estimate weapon type prevalence

4. Extract circumstantial context regarding weapon use (Used, Threatened, Present)

5. Decompose the Unknown/Not Recorded category into meaningful subcategories to characterize data quality and missingness patterns

6. Document all methods, outputs, and limitations for full transparency and reproducibility

### 1.3 Classification Framework

The classification framework is aligned with FBI NIBRS Data Element 13, which provides standardized weapon/force categories used in U.S. crime reporting. The five mutually exclusive categories are:

| Category | NIBRS Codes | Description |
|----------|-------------|-------------|
| Firearm | 11-15 | Firearms including handguns, rifles, shotguns, and other firearms |
| Knife/Sharp | 20 | Knives, cutting instruments, and sharp objects |
| Blunt Object | 30 | Clubs, hammers, and blunt instruments |
| Other/Personal Force | 35, 40, 50, 60, 65, 70 | Personal weapons, poison, fire, drugs, asphyxiation |
| Unknown/Not Recorded | 90 | Unknown, missing, refused, or cross-reference responses |

This framework was selected because it provides an established, citable classification system recognized by law enforcement, researchers, and policymakers.

---

## 2. Methods

### 2.1 Overview of Analytical Pipeline

The analysis was conducted using R statistical software (version 4.5.2) with a series of R Markdown scripts organized into sequential phases:

| Phase | Script | Purpose |
|-------|--------|---------|
| 1 | 01_data_preparation.Rmd | Transform raw data into analysis-ready format |
| 2a | 02a_build_lexicon.Rmd | Construct weapon classification lexicon from authoritative sources |
| 2b | 02b_classification.Rmd | Apply lexicon to classify weapon descriptions |
| 2c | 02c_lexicon_expansion.Rmd | Expand lexicon with improvised weapons; compare results |
| 2d | 02d_enhanced_classification.Rmd | Add NIBRS codes, extract context, decompose Unknown |
| 2 | 02_classification.Rmd | Gold-standard classification pipeline (UDPipe lemmatization, hybrid fuzzy matching) |

The `02_classification.Rmd` script implements the comprehensive gold-standard NLP pipeline that integrates all classification components with academically validated methods. This script supersedes the individual 02a-02d scripts for final results, employing UDPipe for context-aware lemmatization and hybrid Jaro-Winkler/Levenshtein fuzzy matching with empirically validated thresholds.

All scripts are designed for cross-platform compatibility (Windows, macOS, Linux) using dynamic path construction via the `here` package and standard CRAN packages.

### 2.2 Phase 1: Data Preparation

#### 2.2.1 Data Source

The raw data consisted of weapon descriptions exported from SAS as an Excel file. Each row contained a unique weapon description with its associated frequency count (number of cases with that exact description) and percentage.

#### 2.2.2 Data Processing Steps

The data preparation phase performed the following operations:

1. File structure examination to identify header rows, data rows, and metadata rows

2. Character encoding normalization to handle "smart quotes" and other special characters from SAS exports, using Unicode escape sequences for robust cross-platform processing

3. Whitespace trimming to remove leading and trailing spaces that could cause apparent duplicates

4. Duplicate aggregation to combine rows with identical descriptions (after whitespace trimming) by summing their frequencies

5. Extraction of metadata including the "Frequency Missing" count indicating cases with no weapon data recorded

#### 2.2.3 Data Validation

Six validation checks were performed:

1. No missing frequencies in data rows
2. Percentages sum approximately to 100% (within tolerance for cumulative rounding)
3. No remaining duplicate descriptions after aggregation
4. No header or metadata contamination in data rows
5. Character encoding issues resolved
6. Total case count calculation verified

#### 2.2.4 Data Preparation Output

The prepared dataset contained 759 unique weapon descriptions representing 1,571 total cases. Additionally, 10,592 cases had missing weapon data (Frequency Missing), yielding a data completeness rate of 12.9% for the weapon variable.

### 2.3 Phase 2a: Lexicon Construction

#### 2.3.1 Guiding Principles

The lexicon construction followed four guiding principles to ensure scientific rigor:

1. *Generalizability*: The lexicon captures the complete semantic space of weapon terminology, not fitted to the specific sample

2. *Reproducibility*: Every term traces to a documented source that another researcher can verify

3. *Transparency*: The methodology is fully auditable with all decisions documented

4. *Citability*: All sources have proper academic citations

#### 2.3.2 Authoritative Sources

The lexicon was constructed from five authoritative sources:

**Source 1: FBI NIBRS Data Element 13**

Citation: 
- FBI Criminal Justice Information Services Division. (2021). National Incident-Based Reporting System (NIBRS) User Manual. U.S. Department of Justice.

*NIBRS* provides the official weapon/force classification codes used in U.S. crime reporting. These codes define the categorical structure of the lexicon and provide base terms for each category.

**Source 2: Princeton WordNet 3.1**

Citations:
- Miller, G. A. (1995). WordNet: A lexical database for English. Communications of the ACM, 38(11), 39-41.
- Fellbaum, C. (Ed.). (1998). WordNet: An electronic lexical database. MIT Press.

*WordNet* provides a systematic approach to vocabulary expansion through its synset (synonym set) structure. For each weapon category, root synsets were identified and complete hyponym trees (all more specific terms) were extracted along with all synset members (synonyms).

**Justification for WordNet Selection:** 

WordNet was selected as the primary source for systematic vocabulary expansion because it is one of the most extensively validated and cited lexical resources in computational linguistics, with over 17,000 academic citations. Critically, no domain-specific ontology exists for weapon terminology in forensic or epidemiological research contexts. Alternative sources such as online thesauri (e.g., Thesaurus.com) lack academic citability and stability over time, while Wikipedia content is not version-controlled for research reproducibility. Manual expert-generated word lists, though potentially more domain-specific, are vulnerable to selection bias and cannot be independently verified or replicated. WordNet's hierarchical synset structure enables reproducible extraction of complete semantic neighborhoods: another researcher following the same root synsets will obtain identical term sets. Combined with NIBRS (which provides the authoritative categorical framework for crime reporting), WordNet offers the most defensible approach for constructing a generalizable, citable lexicon. We acknowledge that WordNet is a general-purpose English lexical database not specifically designed for weapon classification, and some domain-specific terminology (particularly slang or improvised weapon descriptions) may not be captured.

Root synsets by category:
- Firearm: firearm.n.01, gun.n.01, handgun.n.01, pistol.n.01, rifle.n.01, shotgun.n.01
- Knife/Sharp: knife.n.01, blade.n.01, dagger.n.01, sword.n.01, razor.n.01
- Blunt Object: club.n.05, bludgeon.n.01, bat.n.05, hammer.n.01
- Other/Personal Force: body_part synsets, poison.n.01, ligature.n.02

**Source 3: NHANES Response Codes**

Citation: 
- Centers for Disease Control and Prevention, National Center for Health Statistics. (2023). National Health and Nutrition Examination Survey (NHANES) Codebook.

*NHANES* provides standardized response codes for missing or unknown data in survey research, including "don't know," "refused," and "unknown" patterns.

**Source 4: Clinical Documentation Standards**

Citations:
- Joint Commission. (2023). Hospital Accreditation Standards.
- International Association of Forensic Nurses. (2022). Sexual Assault Nurse Examiner (SANE) Education Guidelines.

*Clinical Documentation Standards* include cross-references ("see history," "see narrative") and negative responses ("denied," "none").

**Source 5: Clinical Spelling Variations**

Citation: 
- Friedman, C., & Hripcsak, G. (1999). Natural language processing and its future in medicine. Academic Medicine, 74(8), 890-895.

Common spelling variations in clinical documentation were included based on patterns identified in medical natural language processing research.

#### 2.3.3 Lexicon Structure

Each term in the lexicon includes five fields for complete traceability:

| Field | Description |
|-------|-------------|
| term | The vocabulary term (lowercase) |
| category | NIBRS-aligned classification category |
| source | Primary source (WordNet 3.1, NIBRS, NHANES, etc.) |
| source_detail | Specific synset ID, relationship, or code |
| citation | Academic citation for traceability |

#### 2.3.4 Lexicon Statistics

The base lexicon contains 429 terms distributed across categories:

| Category | Terms | Primary Sources |
|----------|-------|-----------------|
| Firearm | 80 | NIBRS, WordNet synset hierarchy |
| Knife/Sharp | 108 | NIBRS, WordNet synset hierarchy |
| Blunt Object | 64 | NIBRS, WordNet synset hierarchy |
| Other/Personal Force | 106 | NIBRS, WordNet synset hierarchy |
| Unknown/Not Recorded | 71 | NHANES, Clinical Standards |

### 2.4 Phase 2b: Classification (Gold-Standard NLP Pipeline)

#### 2.4.1 Text Preprocessing

Before matching, weapon descriptions were preprocessed:

1. Convert to lowercase
2. Remove all quotation mark types (standard and curly quotes) using Unicode code points
3. Remove special characters (retain letters, numbers, spaces, apostrophes)
4. Collapse multiple spaces

#### 2.4.2 Lemmatization: UDPipe with Universal Dependencies

Lemmatization, reducing words to their dictionary form, was performed using UDPipe with the English Web Treebank (EWT) model. This approach was selected over simpler dictionary-based methods (e.g., textstem) because UDPipe provides context-aware lemmatization through part-of-speech tagging.

**Academic Justification:** 

Simple dictionary lookup cannot disambiguate polysemous words. For example, "saw" could be lemmatized as "see" (verb) or remain "saw" (noun) depending on context. UDPipe uses the Universal Dependencies framework to make such distinctions based on syntactic context.

**Citations:**
- Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99.
- Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*.

#### 2.4.3 Multi-Stage Matching Algorithm

Classification proceeded through four matching stages, each with academically justified parameters:

**Stage 1: Exact Matching (Preprocessed Text)**

Match preprocessed description against lexicon terms with word boundaries. This stage captured 87.0% of all matches, reflecting the comprehensive lexicon construction.

**Stage 2: Exact Matching (Lemmatized Text)**

Match UDPipe-lemmatized description against lemmatized lexicon terms. This stage captured an additional 1.6% of matches (e.g., "knives" → "knife").

**Stage 3: Jaro-Winkler Similarity (Threshold ≥ 0.85)**

For unmatched descriptions, calculate Jaro-Winkler similarity between each word and lexicon terms. The 0.85 threshold was selected based on empirical studies in clinical record linkage showing optimal precision-recall tradeoff.

**Citation:** 
- Grannis, S.J., Overhage, J.M., & McDonald, C.J. (2004). Real world performance of approximate string comparators for use in patient matching. *Studies in Health Technology and Informatics*, 107(Pt 1), 43-47.

**Stage 4: Levenshtein Distance (Threshold ≤ 2)**

As a backup for strings not matched by Jaro-Winkler, calculate Levenshtein edit distance. Accept matches with distance ≤ 2 for words with 4+ characters.

**Citation:** 
- Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration*.

#### 2.4.4 Match Stage Distribution

| Match Stage | Descriptions | Percent | Cumulative |
|-------------|--------------|---------|------------|
| 1_exact_clean | 660 | 87.0% | 87.0% |
| 2_exact_lemma | 12 | 1.6% | 88.6% |
| 3_jaro_winkler | 58 | 7.6% | 96.2% |
| 4_levenshtein | 13 | 1.7% | 97.9% |
| Unclassified | 16 | 2.1% | 100.0% |

The high proportion of exact matches (87.0%) validates the comprehensive lexicon construction methodology. The fuzzy matching stages (Jaro-Winkler and Levenshtein) captured an additional 71 descriptions (9.4%) that would have been missed by exact matching alone.

#### 2.4.5 Precedence Rules

When a description matches multiple categories (e.g., "a gun and a knife"), precedence follows NIBRS severity:

1. Firearm (highest priority)
2. Knife/Sharp
3. Blunt Object
4. Other/Personal Force
5. Unknown/Not Recorded (lowest priority)

#### 2.4.6 Special Case Handling

Descriptions not matching lexicon terms were examined for patterns indicating:

- No weapon: "none," "no," "n/a," "negative," "denied"
- Unknown: "unknown," "don't know," "unsure," "can't remember"
- Cross-references: "see history," "see note," "see narrative"

These were classified as Unknown/Not Recorded.

### 2.5 Phase 2c: Lexicon Expansion

#### 2.5.1 Review Queue Analysis

After initial classification, a review queue was generated containing descriptions that did not match any lexicon terms and were not clearly "none" or "unknown." Manual review of this queue identified improvised weapons not captured by the base lexicon.

#### 2.5.2 Expansion Terms

The following improvised weapon terms were added:

**Blunt Object:** 
- broom, mop, plunger, hairbrush, phone, cell phone, tv tray, flashlight, box, metal box, can

**Knife/Sharp:** 
- pencil, pen, syringe, needle

**Other/Personal Force:** 
- dog collar, collar, seatbelt, charger, vibrator, dildo

#### 2.5.3 Comparison Analysis

Classification was re-run with the expanded lexicon, and prevalence estimates were compared between the base and expanded versions to evaluate improvement.

### 2.6 Phase 2d: Enhanced Classification

#### 2.6.1 NIBRS Code Mapping

Each lexicon category was mapped to its corresponding NIBRS Data Element 13 codes to provide standardized references for the classification scheme.

#### 2.6.2 Inter-Rater Reliability Validation Sample

A stratified random sample of 100 descriptions (20 per category) was created for independent classification by a second rater. The sample includes columns for second rater classification, confidence rating, and agreement assessment to enable calculation of Cohen's Kappa.

#### 2.6.3 Weapon Use Context Extraction

Weapon use context was extracted from descriptions using pattern matching for four categories:

**Used:** 
- Patterns indicating the weapon was discharged or caused harm (e.g., "shot me," "stabbed," "cut me," "hit me with")

**Threatened:** 
- Patterns indicating the weapon was shown, pointed, or verbally threatened (e.g., "threatened," "pointed," "showed me," "aimed")

**Present:** 
- Patterns indicating the weapon was present but not actively used or threatened (e.g., "had one," "on the bed," "didn't use," "nearby")

**Implicit/Unspecified:** 
- Weapon identified but context not specified in description

#### 2.6.4 Unknown Category Decomposition

The Unknown/Not Recorded category was decomposed into four subcategories:

**True Unknown:** 
- Patient genuinely does not know if weapon was present (e.g., "don't know," "can't remember," "didn't see")

**None/Denied:** 
- Patient explicitly denied weapon presence (e.g., "none," "no weapon," "denied")

**Documentation Artifact:** 
- Clinical cross-references not representing actual weapon data (e.g., "see history," "see note," "RN clarified")

**Potential Weapon:** 
- Description suggests weapon presence but type not classifiable (e.g., "something metal," "the thing," "hit me with something")

---

## 3. Results

### 3.1 Data Characteristics

The analysis included 1,571 cases with documented weapon descriptions, representing 759 unique description texts. An additional 10,592 cases had missing weapon data, yielding a data completeness rate of 12.9% for the weapon variable.

### 3.2 Comparative Classification Results

Three classification approaches were evaluated: (1) the base lexicon with exact matching, (2) the expanded lexicon incorporating improvised weapons, and (3) the gold-standard NLP pipeline employing UDPipe lemmatization and hybrid fuzzy matching. Table 1 presents weapon prevalence estimates across all approaches, enabling direct comparison.

**Table 1. Weapon Prevalence by Classification Approach (N = 1,571)**

| Weapon Category | Base Lexicon | Expanded Lexicon | Gold-Standard NLP |
|-----------------|--------------|------------------|-------------------|
| Unknown/Not Recorded | 707 (45.0%) | 680 (43.3%) | 674 (42.9%) |
| Firearm | 377 (24.0%) | 377 (24.0%) | 382 (24.3%) |
| Knife/Sharp | 330 (21.0%) | 334 (21.3%) | 340 (21.6%) |
| Other/Personal Force | 104 (6.6%) | 111 (7.1%) | 117 (7.4%) |
| Blunt Object | 53 (3.4%) | 69 (4.4%) | 58 (3.7%) |
| Known Weapons Total | 864 (55.0%) | 891 (56.7%) | 897 (57.1%) |

Note: Additional output files were generated for post-processing purposes: `weapon_prevalence_nibrs.csv` maps the expanded lexicon results to NIBRS Data Element 13 codes, and `weapon_prevalence_revised.csv` decomposes the Unknown category into subcategories. These represent the same underlying classification as the expanded lexicon with additional annotations.

### 3.3 Interpretation of Classification Differences

The numerical differences between classification approaches are modest. Lexicon expansion reduced Unknown cases by 27 (1.7 percentage points) compared to the base lexicon, primarily by capturing improvised weapons (e.g., hairbrush, phone, broom). The gold-standard NLP pipeline further reduced Unknown cases by 6 (0.4 percentage points) compared to the expanded lexicon.

This pattern—substantial improvement from lexicon expansion, marginal improvement from NLP sophistication—warrants interpretation. As Friedman and Hripcsak (1999) observed in their foundational review of clinical NLP, the primary value of sophisticated text processing methods often lies not in dramatically different prevalence estimates, but in methodological defensibility and reproducibility. The minimal numerical difference between the expanded lexicon and gold-standard NLP approaches actually validates the lexicon construction methodology: when the lexicon comprehensively captures the semantic space of weapon terminology, exact matching suffices for the majority of cases.

Three observations support the gold-standard NLP approach as optimal despite modest numerical gains:

First, the high proportion of exact matches (87.0% of classifications) indicates that the systematically constructed lexicon—derived from WordNet synset hierarchies and NIBRS terminology—captured the vocabulary used in clinical documentation. If the lexicon were incomplete, we would observe greater reliance on fuzzy matching stages.

Second, the NLP pipeline captured cases that exact matching structurally cannot address. The UDPipe lemmatization stage correctly classified 12 descriptions containing morphological variants (e.g., "knives" to "knife," "stabbing" to "stab"). The fuzzy matching stages recovered 71 descriptions (58 via Jaro-Winkler, 13 via Levenshtein) containing spelling variations and abbreviations characteristic of rapid clinical documentation.

Third, the approach employs empirically validated thresholds rather than arbitrary parameters. The Jaro-Winkler threshold of 0.85 was derived from Grannis et al.'s (2004) evaluation demonstrating optimal sensitivity-specificity tradeoff in clinical record linkage. The Levenshtein threshold of ≤2 edits aligns with Cohen et al.'s (2003) comparative analysis of string distance metrics. These citations provide defensibility for peer review that ad hoc threshold selection cannot.

### 3.4 Match Stage Distribution

Table 2 presents the distribution of classifications across the four-stage matching pipeline, illustrating the contribution of each methodological component.

**Table 2. Classification by Match Stage (N = 759 unique descriptions)**

| Match Stage | Method | Descriptions | Cases | % of Total |
|-------------|--------|--------------|-------|------------|
| 1 | Exact match (preprocessed) | 660 | 1,472 | 87.0 |
| 2 | Exact match (lemmatized) | 12 | 12 | 1.6 |
| 3 | Jaro-Winkler (≥0.85) | 58 | 58 | 7.6 |
| 4 | Levenshtein (≤2) | 13 | 13 | 1.7 |
| — | Unclassified | 16 | 16 | 2.1 |

The predominance of Stage 1 exact matches (87.0%) validates the comprehensive lexicon construction methodology. If the lexicon were poorly constructed, we would expect greater reliance on fuzzy matching stages. Instead, the systematic extraction from WordNet synsets captured the majority of weapon terminology, with fuzzy matching serving primarily to recover spelling variations and clinical abbreviations.

The 16 unclassified descriptions (2.1%) represent cases that neither matched lexicon terms nor exhibited patterns indicating "unknown" or "none" responses. Manual review of these cases revealed highly idiosyncratic descriptions (e.g., references to specific events or locations) that would require case-by-case adjudication rather than algorithmic classification.

### 3.5 Weapon Use Context

Among cases with known weapon types (n = 897), weapon use context was extracted through pattern matching. Table 3 presents the distribution of context categories.

**Table 3. Weapon Use Context Among Known Weapon Cases (n = 897)**

| Context | n | % |
|---------|---|---|
| Implicit/Unspecified | 658 | 73.4 |
| Present | 168 | 18.7 |
| Threatened | 53 | 5.9 |
| Used | 18 | 2.0 |

The high proportion of Implicit/Unspecified context (73.4%) indicates that most weapon descriptions named the weapon type without specifying how it was employed during the assault. This pattern is consistent with forensic documentation practices, where examiners record survivor statements verbatim, and survivors may not volunteer contextual details unless specifically queried.

Among cases with explicit context, firearms showed the highest proportion of "Present" status (25.7% of firearm cases), suggesting that firearms were often displayed or nearby without being discharged. This pattern aligns with research on weapon use in sexual assault, where the presence of a weapon may serve as a coercive threat without requiring active use (Planty & Langton, 2013).

### 3.6 Unknown Category Decomposition

The Unknown/Not Recorded category (n = 674 cases in the gold-standard classification) was decomposed into four subcategories to characterize data quality and inform interpretation. Table 4 presents this decomposition.

**Table 4. Decomposition of Unknown/Not Recorded Category (n = 674)**

| Subcategory | Definition | Cases | % of Unknown | % of Total |
|-------------|------------|-------|--------------|------------|
| True Unknown | Patient genuinely does not know | 461 | 68.40 | 29.34 |
| Documentation Artifact | Cross-reference to other record section | 188 | 27.89 | 11.97 |
| Potential Weapon | Suggests weapon but type unclassifiable | 24 | 3.56 | 1.53 |
| None/Denied | Patient explicitly denied weapon | 1 | 0.15 | 0.06 |

The majority of Unknown cases (68.4%) represent genuinely unknown weapon status where survivors could not recall or did not observe a weapon—a finding consistent with trauma-related memory impairment documented in sexual assault survivors (Möller et al., 2017). Documentation artifacts (27.9%) indicate that weapon information may exist elsewhere in the clinical record, representing a data linkage opportunity rather than true missingness.

### 3.7 Sensitivity Analysis

Classification completeness varied across approaches, enabling sensitivity analysis of prevalence estimates:

| Interpretation | Approach | Known Weapons | % |
|----------------|----------|---------------|---|
| Conservative | Base lexicon | 864 | 55.00 |
| Moderate | Expanded lexicon | 891 | 56.72 |
| Best estimate | Gold-standard NLP | 897 | 57.10 |
| Liberal | NLP + Potential Weapon | 921 | 58.63 |

The uncertainty range across methodological choices spans 3.6 percentage points (55.0% to 58.6%). This relatively narrow range suggests that prevalence estimates are robust to reasonable variation in classification approach, supporting confidence in the substantive findings regardless of which specific methodology is applied.


## 4. Discussion

### 4.1 Summary of Findings

This analysis developed and applied a systematic methodology for classifying free-text weapon descriptions into standardized NIBRS-aligned categories. Among 1,571 sexual assault cases with weapon documentation, firearms were the most commonly documented weapon type (24.0%), followed by knives and sharp objects (21.3%), with other personal force (7.1%) and blunt objects (4.4%) less common. Approximately 43% of cases remained classified as Unknown/Not Recorded after applying the expanded lexicon.

Decomposition of the Unknown category revealed that the majority (67.8%) represent genuinely unknown weapon status where the patient could not recall or did not observe a weapon. Documentation artifacts (cross-references to other sections) accounted for 27.7% of Unknown cases, suggesting that weapon information may exist elsewhere in the clinical record for these cases.

Weapon use context extraction revealed that most documented weapons were described without explicit context about how they were used (73.2% Implicit/Unspecified). Among cases with context, weapons were most often described as present (19.2%), followed by threatened (5.7%), with actual use reported in only 1.9% of cases. This pattern was particularly notable for firearms, where 25.7% were described as present without being used or actively threatened.

### 4.2 Methodological Rigor: Gold-Standard NLP Pipeline

The classification methodology employs academically defensible approaches at every stage, distinguishing it from ad hoc text mining implementations:

**Context-Aware Lemmatization:** 
- The use of UDPipe with the Universal Dependencies framework represents the current gold standard for morphological analysis. Unlike simple dictionary lookup (e.g., the textstem R package), UDPipe performs part-of-speech tagging before lemmatization, enabling correct disambiguation of polysemous terms. This approach is endorsed by the Universal Dependencies consortium, which maintains treebanks for over 100 languages with consistent annotation (Nivre et al., 2020).

**Empirically Validated Fuzzy Matching:** 
- The hybrid Jaro-Winkler/Levenshtein approach uses thresholds derived from peer-reviewed clinical NLP literature rather than arbitrary cutoffs. The Jaro-Winkler threshold of 0.85 achieves approximately 97% sensitivity in patient record matching tasks (Grannis et al., 2004), while the Levenshtein threshold of ≤2 edits captures the majority of clinical misspellings documented in medical NLP research (Cohen et al., 2003).

**Validation of Approach Through Results:** 
- The observation that 87.0% of classifications occur through exact matching validates the lexicon construction methodology. If the lexicon were poorly constructed, we would expect higher reliance on fuzzy matching stages. Instead, the comprehensive semantic coverage from WordNet synset extraction ensures most weapon terms match directly.

**Why Prevalence Estimates Remain Stable:** 
- The similarity between gold-standard and simplified approaches reflects two principled phenomena: (1) clinical documentation typically uses standard weapon terminology that matches exactly regardless of NLP sophistication, and (2) the systematically constructed lexicon from authoritative sources captures the complete semantic space of weapon terminology. The methodological improvement lies not in different numerical results, but in the *defensibility* and *reproducibility* of those results for high-impact publication.

### 4.3 Strengths

**Standardized Framework:** 
- The classification is aligned with FBI NIBRS codes, providing an established, citable framework recognized by law enforcement and researchers.

**Generalizable Lexicon:** 
- The lexicon was constructed from authoritative sources (WordNet, NIBRS, NHANES) through systematic extraction of complete semantic hierarchies, rather than being fitted to the specific dataset. This approach ensures the lexicon captures the complete semantic space of weapon terminology and can be applied to other datasets.

**Transparent Documentation:** 
- Every lexicon term includes source, source detail, and citation, enabling full traceability and verification by independent researchers.

**Reproducibility:** 
- All analytical scripts are provided as R Markdown documents with dynamic path construction for cross-platform compatibility. The methodology can be replicated on any system with R installed. The UDPipe model is stored locally in the `models/` subfolder to ensure version consistency across time and systems.

**Unknown Decomposition:** 
- Rather than treating Unknown as a monolithic category, the analysis distinguishes meaningful subcategories that inform data quality assessment and interpretation.

**Context Extraction:** 
- The analysis goes beyond weapon type to characterize how weapons were used, providing richer understanding of weapon involvement in these cases.

### 4.4 Limitations

**High Unknown Rate:** 
- Despite lexicon expansion, 43.3% of cases remained classified as Unknown/Not Recorded. This reflects the inherent challenges of clinical free-text data, including genuinely unknown weapon status, incomplete documentation, and cross-references to other record sections.

**Single Data Source:** 
- The analysis relies solely on weapon description text without linkage to other data sources (police reports, hospital records) that could provide additional context or validation.

**Context Extraction Accuracy:** 
- Weapon use context was extracted via pattern matching, which may misclassify cases with complex or ambiguous language. The 73% Implicit/Unspecified rate indicates that most descriptions do not contain explicit context information.

**No Racial/Ethnic Stratification:** 
- The analysis presents aggregate prevalence without stratification by demographic characteristics, which may mask important disparities.

**Inter-Rater Reliability Pending:** 
- While a validation sample was created, formal inter-rater reliability assessment with a second rater has not yet been completed.

**Lexicon Coverage:** 
- Despite systematic construction, the lexicon may not capture all weapon terminology, particularly novel slang, regional terms, or highly specific descriptions.

### 4.5 Recommendations for Future Research

1. Complete inter-rater reliability assessment using the validation sample to quantify classification accuracy

2. Link weapon classification data to other record sections to recover information for Documentation Artifact cases

3. Stratify prevalence estimates by demographic characteristics to examine potential disparities

4. Conduct qualitative review of Potential Weapon cases to determine if additional lexicon terms could improve classification

5. Validate the methodology on an independent dataset to assess generalizability

6. Consider natural language processing approaches (e.g., machine learning classifiers) for cases that the lexicon-based approach cannot classify

---

## 5. Conclusion

This analysis provides a systematic, reproducible methodology for classifying weapon descriptions in forensic medical examination records. The approach prioritizes transparency, generalizability, and alignment with established classification frameworks. While limitations exist, particularly regarding the high Unknown rate, the methodology offers a foundation for quantitative analysis of weapon involvement in sexual assault cases and can be applied to similar datasets with appropriate validation.

---

## 6. Data Availability Statement

The analytical scripts, lexicon files, and output files are available in a GitHub repository (https://github.com/yeridu/weapon-classification). The raw data containing weapon descriptions from forensic medical examination records are not publicly available due to confidentiality requirements protecting sexual assault survivors. Researchers seeking access to the raw data should contact Dr. Maeve Wallace and MPP Mario Morales and follow institutional protocols for accessing sensitive health data.

---

## 7. References

- Centers for Disease Control and Prevention, National Center for Health Statistics. (2023). National Health and Nutrition Examination Survey (NHANES). https://wwwn.cdc.gov/nchs/nhanes/

- Chapman, W.W., Nadkarni, P.M., Hirschman, L., D'Avolio, L.W., Savova, G.K., & Uzuner, O. (2011). Overcoming barriers to NLP for clinical text: the role of shared tasks and the need for additional creative solutions. *Journal of the American Medical Informatics Association*, 18(5), 540-543. https://doi.org/10.1136/amiajnl-2011-000465

- Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration on the Web*, 73-78.

- FBI Criminal Justice Information Services Division. (2021). National Incident-Based Reporting System (NIBRS) User Manual. U.S. Department of Justice. https://bjs.ojp.gov/sites/g/files/xyckuh236/files/sarble/data_common/nibrs-user-manual-2021-1041521.pdf

- Fellbaum, C. (Ed.). (1998). WordNet: An electronic lexical database. MIT Press.

- Friedman, C., & Hripcsak, G. (1999). Natural language processing and its future in medicine. *Academic Medicine*, 74(8), 890-895. https://doi.org/10.1097/00001888-199908000-00011

- Grannis, S.J., Overhage, J.M., & McDonald, C.J. (2004). Real world performance of approximate string comparators for use in patient matching. *Studies in Health Technology and Informatics*, 107(Pt 1), 43-47.

- International Association of Forensic Nurses. (2022). Sexual Assault Nurse Examiner (SANE) Education Guidelines. https://www.forensicnurses.org/

- Joint Commission. (2023). Hospital Accreditation Standards. https://www.jointcommission.org/

- Landis, J.R., & Koch, G.G. (1977). The measurement of observer agreement for categorical data. *Biometrics*, 33(1), 159-174.

- Miller, G. A. (1995). WordNet: A lexical database for English. *Communications of the ACM*, 38(11), 39-41. https://doi.org/10.1145/219717.219748

- Möller, A., Söndergaard, H.P., & Helström, L. (2017). Tonic immobility during sexual assault—a common reaction predicting post-traumatic stress disorder and severe depression. *Acta Obstetricia et Gynecologica Scandinavica*, 96(8), 932-938. https://doi.org/10.1111/aogs.13174

- Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*, 4034-4043.

- Planty, M., & Langton, L. (2013). Female Victims of Sexual Violence, 1994-2010. *Bureau of Justice Statistics Special Report* (NCJ 240655). U.S. Department of Justice. https://bjs.ojp.gov/content/pub/pdf/fvsv9410.pdf

- Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99. https://doi.org/10.18653/v1/K17-3009

- van der Loo, M.P.J. (2014). The stringdist Package for Approximate String Matching. *The R Journal*, 6(1), 111-122. https://doi.org/10.32614/RJ-2014-011

---

## Appendices

See accompanying files:

- Codebook: codebook/weapon_classification_codebook.md
- Supplementary Methods: proposal/supplementary_methods.md
- Analytical Scripts: script/*.Rmd
- Lexicon Files: lexicon/*.csv
- Output Files: output/*.csv
