# Weapon Classification Codebook

## January 2026

## Table of Contents

1. Overview
2. Category Coding Scheme
3. Lexicon Source Framework
4. Weapon Category Details
5. Weapon Use Context Codes
6. Unknown Subcategory Codes
7. Output File Definitions
8. Lexicon File Definitions
9. Missing Values
10. Change Log
11. Code to Generate Word and PDF


## 1. Overview

This codebook documents all variables, coding schemes, and file structures produced by the weapon classification analysis. The analysis classifies free-text weapon descriptions from forensic medical examination records into standardized categories. This document is designed to be self-explanatory; readers should be able to understand all coding decisions, variable definitions, and file structures without additional explanation.

### 1.1 Data Source

Source: Forensic medical examination records of sexual assault cases
Original format: Excel file exported from SAS
Processing: R statistical software (version 4.x)

### 1.2 Units of Analysis

Unique weapon descriptions: 759
Total cases represented (frequencies): 1,571
Cases with missing weapon data: 10,592

### 1.3 Companion Documents

This codebook should be read alongside the following documents:

- **lexicon_methodology.md**: Detailed methodology for lexicon construction
- **technical_report.md**: Full analysis report with results and discussion
- **supplementary_methods.md**: Concise methods summary for journal submission

The codebook and lexicon_methodology.md are designed to mirror each other. Any source or method described in lexicon_methodology.md is referenced in this codebook, and vice versa.


## 2. Category Coding Scheme

### 2.1 Weapon Categories

The primary classification variable assigns each weapon description to one of five mutually exclusive categories. These categories are aligned with the FBI National Incident-Based Reporting System (NIBRS) Data Element 13, which provides standardized weapon/force codes used in U.S. crime reporting.

| Code | Category | Definition |
|------|----------|------------|
| 1 | Firearm | Firearms including handguns, rifles, shotguns, and other firearms |
| 2 | Knife/Sharp | Knives, cutting instruments, and sharp objects capable of cutting or piercing |
| 3 | Blunt Object | Clubs, hammers, bats, and other blunt instruments used to strike |
| 4 | Other/Personal Force | Personal weapons (hands, fists, feet), strangulation, drugs, poison |
| 5 | Unknown/Not Recorded | Unknown, missing, refused, cross-reference, or unclassifiable responses |

### 2.2 Category Labels in Output Files

In CSV output files, categories appear as text labels rather than numeric codes:

- "Firearm"
- "Knife/Sharp"
- "Blunt Object"
- "Other/Personal Force"
- "Unknown/Not Recorded"

### 2.3 Precedence Rules

When a weapon description matches multiple categories (for example, "A gun and a knife"), the classification follows a precedence hierarchy based on NIBRS severity. The category with highest precedence is assigned:

1. Firearm (highest precedence)
2. Knife/Sharp
3. Blunt Object
4. Other/Personal Force
5. Unknown/Not Recorded (lowest precedence)

Example: The description "A gun and a knife" is classified as "Firearm" because Firearm has higher precedence than Knife/Sharp.


## 3. Lexicon Source Framework

The weapon classification lexicon was constructed from five authoritative sources to ensure generalizability, reproducibility, and citability. This section describes each source and its role in the lexicon. For complete methodological details, see lexicon_methodology.md.

### 3.1 Source 1: FBI NIBRS Data Element 13 (Category Framework)

**Purpose:** Provides the categorical structure and base terms for weapon classification.

**Citation:** FBI Criminal Justice Information Services Division. (2021). National Incident-Based Reporting System (NIBRS) User Manual. U.S. Department of Justice. https://bjs.ojp.gov/sites/g/files/xyckuh236/files/sarble/data_common/nibrs-user-manual-2021-1041521.pdf

**How it was used:** NIBRS Data Element 13 defines the five weapon categories and their corresponding codes. The lexicon categories directly map to NIBRS codes as follows:

| Category | NIBRS Code | NIBRS Description |
|----------|------------|-------------------|
| Firearm | 11 | Firearm (type not stated) |
| Firearm | 12 | Handgun |
| Firearm | 13 | Rifle |
| Firearm | 14 | Shotgun |
| Firearm | 15 | Other Firearm |
| Knife/Sharp | 20 | Knife/Cutting Instrument |
| Blunt Object | 30 | Blunt Object |
| Other/Personal Force | 35 | Motor Vehicle |
| Other/Personal Force | 40 | Personal Weapons (hands, fists, feet) |
| Other/Personal Force | 50 | Poison |
| Other/Personal Force | 60 | Explosives |
| Other/Personal Force | 65 | Fire/Incendiary |
| Other/Personal Force | 70 | Drugs/Narcotics/Sleeping Pills |
| Unknown/Not Recorded | 90 | Unknown |

**Terms contributed:** Base weapon terms for each category (e.g., "firearm," "handgun," "rifle," "knife," "club," "hands," "fists").

### 3.2 Source 2: Princeton WordNet 3.1 (Systematic Lexical Expansion)

**Purpose:** Systematically expands the lexicon vocabulary by extracting synonyms and related terms from a comprehensive linguistic database.

**Citations:**
- Miller, G. A. (1995). WordNet: A lexical database for English. Communications of the ACM, 38(11), 39-41.
- Fellbaum, C. (Ed.). (1998). WordNet: An electronic lexical database. MIT Press.

**URL:** https://wordnet.princeton.edu/

**How it was used:** For each NIBRS category, root synsets (synonym sets) were identified in WordNet. The lexicon extraction process then:

1. Identified root synsets corresponding to each weapon category
2. Extracted complete hyponym trees (all more specific terms)
3. Included all synset members (synonyms within each synset)
4. Documented the relationship for each term (synset ID, hyponym of, synonym)

**Root Synsets by Category:**

| Category | Root Synsets |
|----------|--------------|
| Firearm | firearm.n.01, gun.n.01, handgun.n.01, pistol.n.01, rifle.n.01, shotgun.n.01 |
| Knife/Sharp | knife.n.01, edge_tool.n.01, sword.n.01, razor.n.01 |
| Blunt Object | club.n.05, bludgeon.n.01, bat.n.05, hammer.n.01 |
| Other/Personal Force | body_part synsets, poison.n.01, drug.n.01, ligature.n.02 |

**Terms contributed:** The majority of lexicon terms (approximately 350 of 429 base terms) come from WordNet synset extraction, including terms like "pistol," "revolver," "dagger," "machete," "bludgeon," and "strangle."

### 3.3 Source 3: NHANES Response Codes (Missing Data Patterns)

**Purpose:** Provides standardized patterns for missing or unknown data commonly used in health surveys.

**Citation:** Centers for Disease Control and Prevention, National Center for Health Statistics. (2023). National Health and Nutrition Examination Survey (NHANES) Codebook. https://wwwn.cdc.gov/nchs/nhanes/

**How it was used:** NHANES response codes were used to identify standard patterns indicating unknown or missing information:

| NHANES Code | Meaning | Example Terms Added |
|-------------|---------|---------------------|
| 7 | Don't know | "don't know," "dont know," "idk" |
| 9 | Unknown | "unknown," "unk" |
| 77 | Refused | "refused," "declined" |

**Terms contributed:** Approximately 25 terms for the Unknown/Not Recorded category, including variations of "unknown," "don't know," "refused," and "not sure."

### 3.4 Source 4: Clinical Documentation Standards (Cross-Reference Patterns)

**Purpose:** Captures documentation patterns specific to clinical and forensic medical records.

**Citations:**
- Joint Commission. (2023). Hospital Accreditation Standards. https://www.jointcommission.org/
- International Association of Forensic Nurses. (2022). Sexual Assault Nurse Examiner (SANE) Education Guidelines. https://www.forensicnurses.org/

**How it was used:** Clinical documentation standards informed the inclusion of:

1. Cross-reference patterns: Terms indicating information is documented elsewhere in the record
2. Negative response patterns: Terms indicating the patient denied weapon presence
3. Documentation artifacts: Terms that are clinical notations rather than weapon descriptions

**Example Terms:**

| Pattern Type | Example Terms |
|--------------|---------------|
| Cross-reference | "see history," "see note," "see narrative," "see above," "refer to" |
| Negative response | "denied," "denies," "none," "negative," "n/a" |
| Documentation artifact | "per patient," "patient reports," "RN clarified" |

**Terms contributed:** Approximately 30 terms for the Unknown/Not Recorded category.

### 3.5 Source 5: Clinical Spelling Variations

**Purpose:** Accounts for common misspellings and abbreviations found in clinical documentation.

**Citation:** Friedman, C., & Hripcsak, G. (1999). Natural language processing and its future in medicine. Academic Medicine, 74(8), 890-895.

**How it was used:** Common spelling variations were identified based on patterns in medical natural language processing research. These variations ensure the lexicon captures terms even when misspelled by clinical staff during rapid documentation.

**Example Variations:**

| Standard Term | Variations Included |
|---------------|---------------------|
| assault | "assult," "assualt," "assauly" |
| strangulation | "strangalation," "stranglation" |
| knife | "knive," "nife" |

**Terms contributed:** Approximately 15 spelling variation terms across categories.

### 3.6 Lexicon Term Count by Source

| Source | Terms Contributed | Primary Categories |
|--------|-------------------|-------------------|
| NIBRS | ~30 | All categories (base terms) |
| WordNet 3.1 | ~350 | Firearm, Knife/Sharp, Blunt Object, Other/Personal Force |
| NHANES | ~25 | Unknown/Not Recorded |
| Clinical Standards | ~30 | Unknown/Not Recorded |
| Spelling Variations | ~15 | All categories |
| Morphological (plurals) | ~30 | All categories |
| **Total** | **~480** | |


## 4. Weapon Category Details

This section provides detailed information about each weapon category, including the types of weapons included, example terms from the lexicon, and any subcategories or context variables that apply.

### 4.1 Firearm (Code 1)

**Definition:** Firearms including handguns, rifles, shotguns, and other firearms that discharge projectiles.

**NIBRS Codes:** 11 (Firearm, type not stated), 12 (Handgun), 13 (Rifle), 14 (Shotgun), 15 (Other Firearm)

**Lexicon Terms:** 80 terms

**Example Terms:** gun, pistol, revolver, rifle, shotgun, handgun, semiautomatic, automatic, glock, 9mm, .38, .45, machine gun, assault rifle

**Subcategories:** None. Firearms are not further subdivided in this analysis.

**Context Variable:** The weapon_context variable captures how the firearm was used (Used, Threatened, Present, or Implicit/Unspecified). See Section 5 for details.

**Interpretation Note:** Firearms had the highest "Present" context rate (25.7%), indicating that in many cases, firearms were present during the assault but not actively used or explicitly threatened.

### 4.2 Knife/Sharp (Code 2)

**Definition:** Knives, cutting instruments, and sharp objects capable of cutting or piercing.

**NIBRS Code:** 20 (Knife/Cutting Instrument)

**Lexicon Terms:** 108 terms

**Example Terms:** knife, blade, dagger, machete, sword, axe, hatchet, razor, scalpel, scissors, box cutter, broken bottle, ice pick, shank

**Subcategories:** None. Knife/Sharp weapons are not further subdivided in this analysis.

**Context Variable:** The weapon_context variable captures how the knife/sharp object was used. See Section 5 for details.

**Interpretation Note:** Knife/Sharp objects showed the highest "Implicit/Unspecified" context rate (77.2%), meaning descriptions typically named the weapon without specifying how it was used.

### 4.3 Blunt Object (Code 3)

**Definition:** Clubs, hammers, bats, and other blunt instruments used to strike.

**NIBRS Code:** 30 (Blunt Object)

**Lexicon Terms:** 64 terms

**Example Terms:** bat, baseball bat, club, hammer, brick, rock, chain, pipe, brass knuckles, crowbar, baton, stick, 2x4, flashlight, phone

**Subcategories:** None. Blunt objects are not further subdivided in this analysis.

**Context Variable:** The weapon_context variable captures how the blunt object was used. See Section 5 for details.

**Note on Improvised Weapons:** The expanded lexicon includes improvised blunt objects identified during review queue analysis, such as phone, hairbrush, broom, and flashlight.

### 4.4 Other/Personal Force (Code 4)

**Definition:** Personal weapons (body parts), strangulation methods, drugs, poison, fire, and other means of force.

**NIBRS Codes:** 40 (Personal Weapons), 50 (Poison), 60 (Explosives), 65 (Fire/Incendiary), 70 (Drugs/Narcotics)

**Lexicon Terms:** 106 terms

**Example Terms:** hands, fists, feet, teeth, punch, kick, strangle, choke, rope, cord, belt, drugs, roofie, taser, mace, pepper spray

**Subcategories:** None. Other/Personal Force weapons are not further subdivided in this analysis, though they span multiple NIBRS codes.

**Context Variable:** The weapon_context variable captures how personal force was used. See Section 5 for details.

**Note:** This category encompasses diverse methods of force. The NIBRS framework groups these together as non-firearm, non-knife, non-blunt methods.

### 4.5 Unknown/Not Recorded (Code 5)

**Definition:** Cases where the weapon type is unknown, missing, refused, documented elsewhere (cross-reference), or cannot be classified.

**NIBRS Code:** 90 (Unknown)

**Lexicon Terms:** 71 terms

**Example Terms:** unknown, don't know, can't remember, refused, see history, see note, none, denied, unsure, not sure

**Subcategories:** This category IS further subdivided using the unknown_subcategory variable. See Section 6 for details.

**Context Variable:** The weapon_context variable is set to "Not Applicable" for Unknown/Not Recorded cases, since context cannot be determined without knowing the weapon type.

**Interpretation Note:** The Unknown/Not Recorded category represents 43.3% of cases. Decomposition into subcategories (Section 6) reveals that most are genuinely unknown (67.8%) or documentation artifacts (27.7%).


## 5. Weapon Use Context Codes

### 5.1 Purpose of Context Codes

The weapon_context variable captures **how** the weapon was used during the assault, providing richer information beyond simply identifying the weapon type. This variable was created by searching weapon descriptions for specific phrases that indicate context.

### 5.2 Which Categories Have Context Codes

The weapon_context variable applies to the four known weapon categories:

| Category | Context Variable Applies? |
|----------|---------------------------|
| Firearm | Yes |
| Knife/Sharp | Yes |
| Blunt Object | Yes |
| Other/Personal Force | Yes |
| Unknown/Not Recorded | No (set to "Not Applicable") |

For Unknown/Not Recorded cases, context cannot be determined because the weapon type itself is unknown.

### 5.3 Context Categories

| Code | Context | Definition | How Identified |
|------|---------|------------|----------------|
| 1 | Used | Weapon was discharged or caused physical harm | Patterns like "shot me," "stabbed," "cut me," "hit me with," "strangled me with" |
| 2 | Threatened | Weapon was shown, pointed, or verbally threatened | Patterns like "threatened," "pointed at," "aimed," "showed me," "said he would" |
| 3 | Present | Weapon was present but not used or actively threatened | Patterns like "had one," "on the bed," "didn't use it," "nearby," "just there" |
| 4 | Implicit/Unspecified | Weapon identified but use context not stated | Default when no context patterns match |
| 5 | Not Applicable | Applied only to Unknown/Not Recorded category | When weapon_category = "Unknown/Not Recorded" |

### 5.4 Context Classification Logic

The classification follows this order (first match wins):

1. Search for "Used" patterns - if found, assign "Used"
2. Search for "Threatened" patterns - if found, assign "Threatened"
3. Search for "Present" patterns - if found, assign "Present"
4. If no patterns found, assign "Implicit/Unspecified"
5. If weapon_category is "Unknown/Not Recorded", assign "Not Applicable"

### 5.5 Example Classifications

| Description | weapon_category | weapon_context | Explanation |
|-------------|-----------------|----------------|-------------|
| "A knife, I have a mark" | Knife/Sharp | Used | Contains "i have a mark" (indicates harm) |
| "A gun, pointed at me" | Firearm | Threatened | Contains "pointed" |
| "Gun on the bed, didn't use it" | Firearm | Present | Contains "on the bed" and "didn't use" |
| "A knife" | Knife/Sharp | Implicit/Unspecified | No context patterns found |
| "I don't know" | Unknown/Not Recorded | Not Applicable | Unknown weapon type |

### 5.6 Context Labels in Output Files

In CSV output files, context appears as text labels:

- "Used"
- "Threatened"
- "Present"
- "Implicit/Unspecified"
- "Not Applicable"


## 6. Unknown Subcategory Codes

### 6.1 Purpose of Unknown Subcategories

The Unknown/Not Recorded category (43.3% of cases) encompasses diverse situations. The unknown_subcategory variable decomposes this category into meaningful subcategories to understand **why** cases could not be classified.

### 6.2 Which Categories Have Subcategories

The unknown_subcategory variable applies ONLY to Unknown/Not Recorded cases:

| Category | Subcategory Variable Applies? |
|----------|-------------------------------|
| Firearm | No (set to NA) |
| Knife/Sharp | No (set to NA) |
| Blunt Object | No (set to NA) |
| Other/Personal Force | No (set to NA) |
| Unknown/Not Recorded | Yes |

For Firearm, Knife/Sharp, Blunt Object, and Other/Personal Force categories, the unknown_subcategory variable is NA (missing) because these cases were successfully classified - there is nothing unknown to decompose.

### 6.3 Subcategory Definitions

| Code | Subcategory | Definition | How Identified |
|------|-------------|------------|----------------|
| 1 | True Unknown | Patient genuinely does not know if weapon was present | Patterns like "don't know," "can't remember," "unsure," "didn't see" |
| 2 | None/Denied | Patient explicitly denied weapon presence | Patterns like "none," "no," "no weapon," "denied," "negative" |
| 3 | Documentation Artifact | Clinical cross-reference, not actual weapon data | Patterns like "see history," "see note," "see narrative," "RN clarified" |
| 4 | Potential Weapon | Description suggests weapon but type not classifiable | Patterns like "something metal," "the thing," "hit me with something" |

### 6.4 Subcategory Classification Logic

The classification follows this order (first match wins):

1. Search for "Documentation Artifact" patterns - if found, assign "Documentation Artifact"
2. Search for "None/Denied" patterns - if found, assign "None/Denied"
3. Search for "True Unknown" patterns - if found, assign "True Unknown"
4. Search for "Potential Weapon" patterns - if found, assign "Potential Weapon"
5. If no patterns match, default to "True Unknown"

### 6.5 Example Classifications

| Description | weapon_category | unknown_subcategory | Explanation |
|-------------|-----------------|---------------------|-------------|
| "don't know" | Unknown/Not Recorded | True Unknown | Patient doesn't know |
| "none" | Unknown/Not Recorded | None/Denied | Patient denies weapon |
| "see history" | Unknown/Not Recorded | Documentation Artifact | Cross-reference to other section |
| "something metal" | Unknown/Not Recorded | Potential Weapon | Suggests weapon but unclassifiable |
| "A gun" | Firearm | NA | Successfully classified (no subcategory needed) |

### 6.6 Subcategory Labels in Output Files

In CSV output files, subcategories appear as text labels:

- "True Unknown"
- "None/Denied"
- "Documentation Artifact"
- "Potential Weapon"
- NA (for non-Unknown categories)

### 6.7 Interpretation Guidance

The decomposition reveals:

- **True Unknown (67.8% of Unknown):** Genuinely missing information; patient could not provide weapon details
- **Documentation Artifact (27.7% of Unknown):** Information may exist elsewhere in the clinical record
- **Potential Weapon (4.4% of Unknown):** Suggests weapon presence but type indeterminate
- **None/Denied (0.1% of Unknown):** Patient explicitly stated no weapon was present


## 7. Output File Definitions

### 7.1 Understanding the Output Files

The analysis produces multiple output files that represent different stages of the classification process. This section explains each file, why it exists, and how to use it.

**Chronological Order:** The files are produced in the following order as the analysis progresses through phases:

1. **Phase 2b (Base Classification):** weapon_prevalence.csv, weapon_classified.csv, weapon_lookup_table.csv
2. **Phase 2c (Lexicon Expansion):** weapon_prevalence_expanded.csv, weapon_classified_expanded.csv, prevalence_comparison.csv
3. **Phase 2d (Enhanced Classification):** weapon_prevalence_nibrs.csv, weapon_prevalence_revised.csv, weapon_context_distribution.csv, unknown_decomposition.csv, weapon_classified_enhanced.csv

**Which File Should I Use?**

| If you need... | Use this file |
|----------------|---------------|
| Simple prevalence table with NIBRS codes | weapon_prevalence_nibrs.csv |
| Detailed prevalence with Unknown decomposed | weapon_prevalence_revised.csv |
| Comparison of base vs. expanded lexicon | prevalence_comparison.csv |
| Full dataset with all variables | weapon_classified_enhanced.csv |
| Weapon use context distribution | weapon_context_distribution.csv |


### 7.2 Prevalence Files

These files contain summary statistics showing the distribution of weapon categories.

**7.2.1 weapon_prevalence.csv**

Description: Prevalence table from base lexicon classification (Phase 2b).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_category | Character | Weapon category label |
| n_descriptions | Integer | Count of unique description texts |
| n_cases | Integer | Count of cases (sum of frequencies) |
| percent | Numeric | Percentage of total cases |

**7.2.2 weapon_prevalence_expanded.csv**

Description: Prevalence table from expanded lexicon classification (Phase 2c). The expanded lexicon includes improvised weapons identified during review queue analysis.

| Variable | Type | Description |
|----------|------|-------------|
| weapon_category | Character | Weapon category label |
| n_descriptions | Integer | Count of unique description texts |
| n_cases | Integer | Count of cases |
| percent | Numeric | Percentage of total cases |

**7.2.3 weapon_prevalence_nibrs.csv**

Description: Prevalence table with NIBRS code mapping (Phase 2d). Useful for aligning results with official crime reporting categories.

| Variable | Type | Description |
|----------|------|-------------|
| weapon_category | Character | Weapon category label |
| nibrs_codes | Character | Corresponding NIBRS Data Element 13 codes |
| n_cases | Integer | Count of cases |
| percent | Numeric | Percentage of total cases |

**7.2.4 weapon_prevalence_revised.csv**

Description: Prevalence table with Unknown category decomposed into subcategories (Phase 2d). This is the most detailed prevalence table.

| Variable | Type | Description |
|----------|------|-------------|
| category_detailed | Character | Detailed category (Unknown categories show subcategory) |
| n_cases | Integer | Count of cases |
| percent | Numeric | Percentage of total cases |

Note: This file does not include n_descriptions because the Unknown subcategories are determined at the case level, not the description level.

**7.2.5 prevalence_comparison.csv**

Description: Side-by-side comparison of base vs. expanded lexicon results (Phase 2c). Shows the improvement from lexicon expansion.

| Variable | Type | Description |
|----------|------|-------------|
| weapon_category | Character | Weapon category label |
| n_cases_original | Integer | Cases using base lexicon |
| percent_original | Numeric | Percentage using base lexicon |
| n_cases_expanded | Integer | Cases using expanded lexicon |
| percent_expanded | Numeric | Percentage using expanded lexicon |
| change_n | Integer | Difference in case count |
| change_pct | Numeric | Difference in percentage points |


### 7.3 Classified Data Files

These files contain the full dataset with classification results.

**7.3.1 weapon_classified.csv**

Description: Full dataset with base lexicon classification (Phase 2b).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases with this description |
| weapon_category | Character | Assigned weapon category |
| has_match | Logical | TRUE if lexicon match was found |

**7.3.2 weapon_classified_expanded.csv**

Description: Full dataset with expanded lexicon classification (Phase 2c).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases with this description |
| weapon_category | Character | Assigned weapon category |
| has_match | Logical | TRUE if lexicon match was found |

**7.3.3 weapon_classified_context.csv**

Description: Dataset with weapon use context added (Phase 2d).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases with this description |
| weapon_category | Character | Assigned weapon category |
| weapon_context | Character | How the weapon was used |

**7.3.4 weapon_classified_enhanced.csv**

Description: Complete dataset with all classification variables (Phase 2d). This is the most comprehensive output file.

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases with this description |
| weapon_category | Character | Assigned weapon category |
| weapon_context | Character | How the weapon was used |
| unknown_subcategory | Character | Subcategory for Unknown cases (NA for others) |


### 7.4 Context and Decomposition Files

**7.4.1 weapon_context_distribution.csv**

Description: Distribution of weapon use context by weapon category (Phase 2d).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_category | Character | Weapon category label |
| weapon_context | Character | Context category |
| n_cases | Integer | Count of cases |
| percent | Numeric | Percentage within weapon category |

**7.4.2 unknown_decomposition.csv**

Description: Breakdown of Unknown/Not Recorded category into subcategories (Phase 2d).

| Variable | Type | Description |
|----------|------|-------------|
| unknown_subcategory | Character | Unknown subcategory label |
| n_descriptions | Integer | Count of unique descriptions |
| n_cases | Integer | Count of cases |
| percent_of_unknown | Numeric | Percentage of Unknown category |
| percent_of_total | Numeric | Percentage of all cases |


### 7.5 Reference and Validation Files

**7.5.1 weapon_lookup_table.csv**

Description: Quick reference mapping each description to its category (Phase 2b).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| weapon_category | Character | Assigned weapon category |
| frequency | Integer | Number of cases |

**7.5.2 classification_review_queue.csv**

Description: Descriptions that did not match the base lexicon and may require manual review (Phase 2b).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases |
| weapon_category | Character | Current classification |
| text_lower | Character | Lowercase version of description |
| might_be_weapon | Logical | TRUE if description may contain weapon |

**7.5.3 classification_review_queue_expanded.csv**

Description: Descriptions still unmatched after lexicon expansion (Phase 2c).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| frequency | Integer | Number of cases |
| weapon_category | Character | Current classification |
| text_lower | Character | Lowercase version of description |
| might_be_weapon | Logical | TRUE if description may contain weapon |

**7.5.4 validation_sample.csv**

Description: Stratified random sample for classification validation (Phase 2b).

| Variable | Type | Description |
|----------|------|-------------|
| weapon_description | Character | Original weapon description text |
| weapon_category | Character | Assigned weapon category |
| frequency | Integer | Number of cases |

**7.5.5 validation_interrater.csv**

Description: Sample prepared for inter-rater reliability assessment (Phase 2d). A second rater should independently classify these descriptions.

| Variable | Type | Description |
|----------|------|-------------|
| id | Integer | Case identifier |
| weapon_description | Character | Original weapon description text |
| rater1_category | Character | First rater classification |
| rater2_category | Character | Second rater classification (to be completed) |
| rater2_confidence | Character | Second rater confidence: High, Medium, or Low |
| agreement | Character | Agreement status (to be completed) |
| notes | Character | Reviewer notes |

**7.5.6 data_processing_log.csv**

Description: Metadata from data preparation phase (Phase 1).

| Variable | Type | Description |
|----------|------|-------------|
| parameter | Character | Parameter name |
| value | Character | Parameter value |


## 8. Lexicon File Definitions

### 8.1 Understanding the Lexicon Files

The lexicon is the vocabulary used to classify weapon descriptions. Multiple lexicon files exist representing different stages of development.

**Chronological Order:**

1. **weapon_lexicon.csv:** Base lexicon from authoritative sources (Phase 2a)
2. **weapon_lexicon_expanded.csv:** Expanded with improvised weapons (Phase 2c)
3. **weapon_lexicon_nibrs.csv:** With NIBRS code mapping added (Phase 2d)

**Which Lexicon Should I Use?**

| If you need... | Use this file |
|----------------|---------------|
| Most comprehensive lexicon | weapon_lexicon_expanded.csv |
| Lexicon with NIBRS codes | weapon_lexicon_nibrs.csv |
| Original systematic extraction | weapon_lexicon.csv |


### 8.2 Lexicon File Structures

**8.2.1 weapon_lexicon.csv**

Description: Base weapon classification lexicon built from authoritative sources (Phase 2a). Contains 429 terms.

| Variable | Type | Description |
|----------|------|-------------|
| term | Character | Lexicon term (lowercase) |
| category | Character | Assigned weapon category |
| source | Character | Primary source (NIBRS, WordNet 3.1, NHANES, etc.) |
| source_detail | Character | Specific synset ID, code, or relationship |
| citation | Character | Academic citation for the source |

**8.2.2 weapon_lexicon_expanded.csv**

Description: Expanded lexicon including improvised weapons identified during review queue analysis (Phase 2c). Contains approximately 476 terms.

| Variable | Type | Description |
|----------|------|-------------|
| term | Character | Lexicon term (lowercase) |
| category | Character | Assigned weapon category |
| source | Character | Primary source |
| source_detail | Character | Specific source detail |
| citation | Character | Academic citation |

**8.2.3 weapon_lexicon_nibrs.csv**

Description: Lexicon with NIBRS Data Element 13 code mapping added (Phase 2d).

| Variable | Type | Description |
|----------|------|-------------|
| term | Character | Lexicon term (lowercase) |
| category | Character | Assigned weapon category |
| source | Character | Primary source |
| source_detail | Character | Specific source detail |
| citation | Character | Academic citation |
| nibrs_codes | Character | Corresponding NIBRS codes |

**8.2.4 lexicon_summary.csv**

Description: Summary statistics for the lexicon by category.

| Variable | Type | Description |
|----------|------|-------------|
| category | Character | Weapon category |
| n_terms | Integer | Number of terms in category |
| sources | Character | Sources used (semicolon-separated) |
| sample_terms | Character | Example terms from category |


## 9. Missing Values

### 9.1 Representation

Missing values are represented as:

- In R: NA
- In CSV files: Empty cell (no value between commas)

### 9.2 Variables with Expected Missing Values

| Variable | When Missing | Explanation |
|----------|--------------|-------------|
| unknown_subcategory | When weapon_category is not "Unknown/Not Recorded" | Subcategories only apply to Unknown cases |
| rater2_category | Until inter-rater assessment completed | Awaiting second rater |
| rater2_confidence | Until inter-rater assessment completed | Awaiting second rater |
| agreement | Until inter-rater assessment completed | Awaiting second rater |
| notes | When no notes recorded | Optional field |


## 10. Classification Methodology (02_classification)

### 10.1 Overview

The `02_classification.Rmd` script implements a gold-standard NLP pipeline for classifying weapon descriptions. This section documents the academically rigorous methods employed, which supersede earlier simplified approaches.

### 10.2 Lemmatization: UDPipe with English Web Treebank

**Why UDPipe?**

Lemmatization reduces words to their base dictionary form (lemma). The analysis uses UDPipe with the English Web Treebank (EWT) model rather than simpler alternatives.

| Approach | Method | Limitation |
|----------|--------|------------|
| textstem (previous) | Dictionary lookup | Cannot disambiguate context (e.g., "saw" as verb vs. noun) |
| **UDPipe (current)** | Context-aware, POS-tagged | Gold standard; uses Universal Dependencies framework |

**Academic Justification:**

- Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99.
- Silveira, N., et al. (2014). A Gold Standard Dependency Corpus for English. *Proceedings of LREC'14*.
- Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*.

**Model Location:** The English-EWT model is stored in the `models/` subfolder for reproducibility.

### 10.3 Fuzzy Matching: Hybrid Approach

**Why Hybrid Matching?**

The analysis employs a hybrid fuzzy matching strategy based on empirical comparisons in clinical NLP literature.

| Algorithm | Threshold | Best For | Citation |
|-----------|-----------|----------|----------|
| Jaro-Winkler | ≥ 0.85 | Short strings, prefix matches | Grannis et al. (2004) |
| Levenshtein | ≤ 2 edits | Longer strings, internal edits | Cohen et al. (2003) |

**Academic Justification:**

- Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration*.
- van der Loo, M.P.J. (2014). The stringdist Package for Approximate String Matching. *The R Journal*, 6(1), 111-122.
- Grannis, S.J., Overhage, J.M., & McDonald, C.J. (2004). Real world performance of approximate string comparators for use in patient matching. *Studies in Health Technology and Informatics*, 107(Pt 1), 43-47.

### 10.4 Multi-Stage Classification Pipeline

Classification proceeds through four stages, stopping at the first successful match:

| Stage | Method | Description | Priority |
|-------|--------|-------------|----------|
| 1 | Exact (preprocessed) | Match preprocessed text against lexicon | Highest |
| 2 | Exact (lemmatized) | Match UDPipe-lemmatized text | High |
| 3 | Jaro-Winkler | Fuzzy match with similarity ≥ 0.85 | Medium |
| 4 | Levenshtein | Fuzzy match with distance ≤ 2 | Lowest |

**Stage Distribution Results:**

| Match Stage | Descriptions | Percent |
|-------------|--------------|---------|
| 1_exact_clean | 660 | 87.0% |
| 2_exact_lemma | 12 | 1.6% |
| 3_jaro_winkler | 58 | 7.6% |
| 4_levenshtein | 13 | 1.7% |
| Unclassified | 16 | 2.1% |

### 10.5 Why Results Are Similar to Previous Approaches

The new methodology produces prevalence estimates similar to earlier approaches for several principled reasons:

1. **Lexicon Coverage:** The systematically constructed lexicon from WordNet and NIBRS captures the complete semantic space of weapon terminology, making exact matches predominant (87%).

2. **Clinical Documentation Patterns:** Forensic medical examiners typically use standard weapon terminology ("gun," "knife," "bat") that matches exactly without requiring fuzzy matching.

3. **Methodological vs. Numerical Improvement:** The primary improvement is in *defensibility* and *reproducibility*, not necessarily in raw classification rates. The academically justified thresholds (Jaro-Winkler ≥ 0.85, Levenshtein ≤ 2) ensure results are citable and replicable.

4. **Edge Case Handling:** The hybrid approach correctly handles edge cases (typos, abbreviations) that simpler methods might miss or misclassify. The 71 fuzzy matches (9.4%) represent cases where the gold-standard approach demonstrably improves over exact matching alone.

### 10.6 Output Files from 02_classification

| File | Description |
|------|-------------|
| weapon_classification_results.csv | Complete results with all classification variables |
| weapon_classification_results.docx | Word document with summary tables and methodology |
| validation_sample.csv | Stratified sample for inter-rater reliability assessment |

### 10.7 Reproducibility

The `models/` subfolder contains the UDPipe English-EWT model file (`english-ewt-ud-2.5-191206.udpipe`). This file is automatically downloaded on first run and ensures identical lemmatization results across different systems and time points.


## 11. Models Subfolder

### 11.1 Purpose

The `models/` subfolder stores pre-trained natural language processing models required for classification. Storing models within the project ensures:

1. **Reproducibility:** Identical model versions across all analyses
2. **Portability:** No external downloads required after initial setup
3. **Version Control:** Model version is documented and fixed

### 11.2 Contents

| File | Description | Source |
|------|-------------|--------|
| english-ewt-ud-2.5-191206.udpipe | UDPipe English Web Treebank model | Universal Dependencies |

### 11.3 Model Details

**English-EWT Model:**

- **Corpus:** English Web Treebank (254,820 tokens from weblogs, newsgroups, emails, reviews)
- **Version:** Universal Dependencies v2.5 (December 2019)
- **Capabilities:** Tokenization, POS tagging, lemmatization, dependency parsing
- **Citation:** Silveira, N., et al. (2014). A Gold Standard Dependency Corpus for English. *Proceedings of LREC'14*.


## 12. Change Log

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | January 2026 | Initial codebook release |
| 2.0 | January 2026 | Added 02_classification methodology (UDPipe, hybrid fuzzy matching); added models subfolder documentation; updated match stage analysis |
