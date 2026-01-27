# Weapon Classification Lexicon: Methodology

## January 2026


## Overview

This document describes the methodology used to construct the weapon classification lexicon for categorizing free-text weapon descriptions in forensic medical examination records. The approach prioritizes **generalizability**, **reproducibility**, and **academic rigor** to ensure the lexicon can be applied to any similar dataset.

## Classification Framework

The lexicon classifies weapon descriptions into five mutually exclusive categories based on FBI NIBRS Data Element 13:

| Category | NIBRS Codes | Description |
|----------|-------------|-------------|
| Firearm | 11-15 | Guns, pistols, rifles, shotguns |
| Knife/Sharp | 20 | Knives, cutting instruments, sharp objects |
| Blunt Object | 30 | Clubs, hammers, blunt instruments |
| Other/Personal Force | 35, 40, 50, 60, 65, 70 | Personal weapons, poison, drugs, fire, asphyxiation |
| Unknown/Not Recorded | 90 | Unknown, missing, or cross-reference responses |

## Systematic Lexicon Construction

### Guiding Principle: Generalizability

The lexicon is constructed from **authoritative lexical databases** rather than being fitted to a specific dataset. This ensures:

1. **Reproducibility** - Another researcher can replicate the methodology
2. **Transparency** - Every term traces to a documented source
3. **Citability** - All sources have proper academic citations
4. **Generalizability** - The lexicon captures the complete semantic space of weapon terminology

### Primary Sources

#### 1. FBI NIBRS Data Element 13 (Category Framework)

**Citation:** FBI Criminal Justice Information Services Division. (2021). *National Incident-Based Reporting System (NIBRS) User Manual*. U.S. Department of Justice.

**URL:** https://bjs.ojp.gov/sites/g/files/xyckuh236/files/sarble/data_common/nibrs-user-manual-2021-1041521.pdf

NIBRS provides the official weapon/force classification codes used in U.S. crime reporting. These codes define the categorical structure of the lexicon.

#### 2. Princeton WordNet 3.1 (Systematic Lexical Expansion)

**Citations:**
- Miller, G. A. (1995). WordNet: A lexical database for English. *Communications of the ACM*, 38(11), 39-41.
- Fellbaum, C. (Ed.). (1998). *WordNet: An electronic lexical database*. MIT Press.

**URL:** https://wordnet.princeton.edu/

WordNet provides a systematic approach to vocabulary expansion through its synset (synonym set) structure. For each weapon category, we:

1. **Identify root synsets** corresponding to NIBRS categories
2. **Extract complete hyponym trees** (all more specific terms)
3. **Include all synset members** (synonyms within each synset)
4. **Document relationships** (hyponym, synonym, related term)

**Root Synsets by Category:**

| Category | Root Synsets |
|----------|--------------|
| Firearm | firearm.n.01, gun.n.01, handgun.n.01, pistol.n.01, rifle.n.01, shotgun.n.01 |
| Knife/Sharp | knife.n.01, edge_tool.n.01, sword.n.01, razor.n.01 |
| Blunt Object | club.n.05, bludgeon.n.01, bat.n.05, hammer.n.01 |
| Other/Personal Force | body_part synsets, poison.n.01, drug.n.01, ligature.n.02 |

#### 3. NHANES Response Codes (Missing Data Patterns)

**Citation:** Centers for Disease Control and Prevention, National Center for Health Statistics. (2023). *National Health and Nutrition Examination Survey (NHANES) Codebook*.

**URL:** https://wwwn.cdc.gov/nchs/nhanes/

NHANES provides standardized response codes for missing or unknown data in survey research:
- Code 7: "Don't know"
- Code 9: "Unknown"
- Code 77: "Refused"

#### 4. Clinical Documentation Standards (Cross-Reference Patterns)

**Citations:**
- Joint Commission. (2023). *Hospital Accreditation Standards*.
- International Association of Forensic Nurses. (2022). *Sexual Assault Nurse Examiner (SANE) Education Guidelines*.

These standards inform clinical documentation patterns including cross-references ("see history", "see narrative") and negative responses ("denied", "none").

#### 5. Clinical Spelling Variations

**Citation:** Friedman, C., & Hripcsak, G. (1999). Natural language processing and its future in medicine. *Academic Medicine*, 74(8), 890-895.

Common spelling variations in clinical documentation are documented based on patterns identified in medical NLP research.

## Lexicon Structure

Each term in the lexicon includes:

| Field | Description |
|-------|-------------|
| term | The vocabulary term (lowercase) |
| category | NIBRS-aligned classification category |
| source | Primary source (WordNet 3.1, NIBRS, NHANES, etc.) |
| source_detail | Specific synset ID, relationship, or code |
| citation | Academic citation for traceability |

**Example entries:**
```
term,category,source,source_detail,citation
gun,Firearm,WordNet 3.1,Synset: gun.n.01,"Miller (1995); Fellbaum (1998)"
pistol,Firearm,WordNet 3.1,Synset: pistol.n.01 - Hyponym of handgun.n.01,"Miller (1995); Fellbaum (1998)"
unknown,Unknown/Not Recorded,NHANES,Response code 9,CDC NCHS (2023)
see history,Unknown/Not Recorded,Clinical Standards,Cross-reference pattern,"Joint Commission (2023); IAFN (2022)"
```

## Text Preprocessing

Before matching, descriptions are preprocessed:

1. Convert to lowercase
2. Remove all quotation marks (", ', ", ", ', ', etc.)
3. Remove special characters (retain letters, numbers, spaces, apostrophes)
4. Normalize apostrophes for contractions (don't, can't)
5. Collapse multiple spaces

## Matching Algorithm

The classification pipeline implements a gold-standard multi-stage matching approach based on clinical NLP literature:

### Stage 1: Exact Matching (Preprocessed Text)

Preprocessed descriptions are matched against lexicon terms with word boundaries. This stage captures 87% of classifications.

### Stage 2: Exact Matching (Lemmatized Text)

**Lemmatization Method:** UDPipe with English Web Treebank model

Unlike simple dictionary-based lemmatizers (e.g., textstem), UDPipe provides context-aware lemmatization using the Universal Dependencies framework. This enables correct handling of ambiguous terms based on part-of-speech tagging.

**Citation:** Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99.

### Stage 3: Jaro-Winkler Similarity Matching

**Threshold:** ≥ 0.85

Jaro-Winkler similarity is preferred for short strings and name matching because it gives higher weight to prefix matches, which are common in clinical terminology.

**Citation:** Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration*.

### Stage 4: Levenshtein Distance Matching

**Threshold:** ≤ 2 edit operations

Levenshtein distance serves as a backup for longer strings with internal edits not captured by Jaro-Winkler.

**Citation:** van der Loo, M.P.J. (2014). The stringdist Package for Approximate String Matching. *The R Journal*, 6(1), 111-122.

### Match Stage Distribution

| Stage | Description | Percent |
|-------|-------------|---------|
| 1_exact_clean | Exact match on preprocessed text | 87.0% |
| 2_exact_lemma | Exact match on lemmatized text | 1.6% |
| 3_jaro_winkler | Fuzzy match (Jaro-Winkler ≥ 0.85) | 7.6% |
| 4_levenshtein | Fuzzy match (Levenshtein ≤ 2) | 1.7% |
| Unclassified | No match found | 2.1% |

## Precedence Rules

When a description matches multiple categories, precedence follows NIBRS severity:

1. **Firearm** (highest - codes 11-15)
2. **Knife/Sharp** (code 20)
3. **Blunt Object** (code 30)
4. **Other/Personal Force** (codes 35, 40, 50, 60, 65, 70)
5. **Unknown/Not Recorded** (lowest - code 90)

## Lexicon Statistics

| Category | Terms | Primary Sources |
|----------|-------|-----------------|
| Firearm | 80 | NIBRS, WordNet synset hierarchy |
| Knife/Sharp | 112 | NIBRS, WordNet synset hierarchy |
| Blunt Object | 64 | NIBRS, WordNet synset hierarchy |
| Other/Personal Force | 106 | NIBRS, WordNet synset hierarchy |
| Unknown/Not Recorded | 70 | NHANES, Clinical Standards |
| **Total** | **432** | |

## Limitations

1. **Context-dependent terms:** Some words (e.g., "glass," "belt") can be weapons or non-weapons depending on context
2. **Novel terminology:** Slang or regional terms not in WordNet may require manual addition with documentation
3. **Ambiguous descriptions:** Vague descriptions rely on pattern matching

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2024 | Initial release |
| 2.0.0 | 2024 | Systematic WordNet synset extraction; 5-column structure with citations |
| 3.0.0 | 2026 | Gold-standard matching: UDPipe lemmatization, hybrid Jaro-Winkler/Levenshtein fuzzy matching with academically justified thresholds |

## Files

- `weapon_lexicon.csv` - Complete lexicon with all terms, sources, and citations
- `lexicon_summary.csv` - Summary statistics by category
- `lexicon_methodology.md` - This methodology document

---

## References

1. Centers for Disease Control and Prevention, National Center for Health Statistics. (2023). *National Health and Nutrition Examination Survey (NHANES)*. https://wwwn.cdc.gov/nchs/nhanes/

2. Cohen, W.W., Ravikumar, P., & Fienberg, S.E. (2003). A comparison of string distance metrics for name-matching tasks. *IJCAI Workshop on Information Integration on the Web*, 73-78.

3. FBI Criminal Justice Information Services Division. (2021). *National Incident-Based Reporting System (NIBRS) User Manual*. U.S. Department of Justice. https://bjs.ojp.gov/sites/g/files/xyckuh236/files/sarble/data_common/nibrs-user-manual-2021-1041521.pdf

4. Fellbaum, C. (Ed.). (1998). *WordNet: An electronic lexical database*. MIT Press.

5. Friedman, C., & Hripcsak, G. (1999). Natural language processing and its future in medicine. *Academic Medicine*, 74(8), 890-895.

6. International Association of Forensic Nurses. (2022). *Sexual Assault Nurse Examiner (SANE) Education Guidelines*. https://www.forensicnurses.org/

7. Joint Commission. (2023). *Hospital Accreditation Standards*. https://www.jointcommission.org/

8. Miller, G. A. (1995). WordNet: A lexical database for English. *Communications of the ACM*, 38(11), 39-41. https://doi.org/10.1145/219717.219748

9. Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*, 4034-4043.

10. Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99. https://doi.org/10.18653/v1/K17-3009

11. van der Loo, M.P.J. (2014). The stringdist Package for Approximate String Matching. *The R Journal*, 6(1), 111-122. https://doi.org/10.32614/RJ-2014-011
