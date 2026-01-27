# Models Subfolder

## Purpose

This subfolder contains pre-trained natural language processing models required for the weapon classification pipeline. Storing models within the project ensures reproducibility and eliminates dependency on external downloads after initial setup.

## Contents

| File | Size | Description |
|------|------|-------------|
| english-ewt-ud-2.5-191206.udpipe | ~16 MB | UDPipe English Web Treebank model |

## English-EWT Model Details

**Model:** Universal Dependencies English Web Treebank (EWT)

**Version:** 2.5 (December 2019)

**Source:** Universal Dependencies Consortium

**Corpus Statistics:**
- 254,820 tokens
- 16,622 sentences
- Sources: weblogs, newsgroups, emails, reviews, Yahoo! Answers

**Capabilities:**
- Tokenization
- Part-of-speech (POS) tagging
- Morphological analysis
- Lemmatization
- Dependency parsing

## Why This Model?

The English-EWT model was selected because:

1. **Gold Standard:** The English Web Treebank is one of the most extensively validated dependency treebanks for English, with professional linguistic annotation.

2. **Domain Relevance:** The corpus includes informal text from weblogs and emails, which is closer to clinical documentation style than newswire corpora.

3. **Academic Citation:** The model and corpus have clear academic citations enabling proper attribution.

## Citations

**For the UDPipe tool:**

Straka, M., & Straková, J. (2017). Tokenizing, POS Tagging, Lemmatizing and Parsing UD 2.0 with UDPipe. *Proceedings of the CoNLL 2017 Shared Task*, 88-99. https://doi.org/10.18653/v1/K17-3009

**For the English Web Treebank:**

Silveira, N., Dozat, T., de Marneffe, M.-C., Bowman, S., Connor, M., Bauer, J., & Manning, C. D. (2014). A Gold Standard Dependency Corpus for English. *Proceedings of LREC 2014*, 2897-2904.

**For Universal Dependencies:**

Nivre, J., et al. (2020). Universal Dependencies v2: An Evergrowing Multilingual Treebank Collection. *Proceedings of LREC 2020*, 4034-4043.

## Automatic Download

The `02_classification.Rmd` script automatically downloads this model if not present:

```r
if (!file.exists(model_file)) {
  model_info <- udpipe_download_model(
    language = "english-ewt",
    model_dir = model_dir
  )
}
```

## Version Control Note

This model file (~16 MB) is included in the project repository to ensure exact reproducibility. If using Git with file size limits, consider using Git LFS (Large File Storage) for this file.
