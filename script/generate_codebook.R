# =============================================================================
# Generate Codebook Documents (Word and PDF)
# =============================================================================

# -----------------------------------------------------------------------------
# Step 1: Load packages
# -----------------------------------------------------------------------------

cat("Step 1: Loading packages...\n")

required_packages <- c("here", "officer")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    cat("  Installing", pkg, "package...\n")
    install.packages(pkg)
  }
  library(pkg, character.only = TRUE)
}

cat("  Packages loaded.\n\n")

# -----------------------------------------------------------------------------
# Step 2: Define paths using here()
# -----------------------------------------------------------------------------

cat("Step 2: Setting up paths...\n")

md_file   <- here("codebook", "weapon_classification_codebook.md")
docx_file <- here("codebook", "weapon_classification_codebook.docx")
pdf_file  <- here("codebook", "weapon_classification_codebook.pdf")

cat("  Project root:", here(), "\n")
cat("  Input:       ", md_file, "\n")
cat("  Output Word: ", docx_file, "\n")
cat("  Output PDF:  ", pdf_file, "\n\n")

if (!file.exists(md_file)) {
  stop("Input file not found: ", md_file)
}

# -----------------------------------------------------------------------------
# Step 3: Helper function to strip section numbers from headings
# -----------------------------------------------------------------------------

# Removes patterns like "1. ", "1.1 ", "7.5.6 ", "S1. ", "S3.2 " from start
strip_section_number <- function(text) {
  # Pattern: optional S, then digits with dots, then space
  text <- sub("^S?[0-9]+\\.?[0-9]*\\.?[0-9]*\\.?\\s*", "", text)
  return(trimws(text))
}

# -----------------------------------------------------------------------------
# Step 4: Convert markdown to Word
# -----------------------------------------------------------------------------

cat("Step 3: Converting markdown to Word...\n")

md_lines <- readLines(md_file, encoding = "UTF-8", warn = FALSE)

doc <- read_docx()

i <- 1
while (i <= length(md_lines)) {
  line <- md_lines[i]

  # Skip empty lines
  if (trimws(line) == "") {
    i <- i + 1
    next
  }

  # Skip horizontal rules (---)
  if (grepl("^---$", line)) {
    i <- i + 1
    next
  }

  # H1 Headers (# Title)
  if (grepl("^# ", line)) {
    text <- sub("^# ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_par(doc, text, style = "heading 1")

  # H2 Headers (## Section)
  } else if (grepl("^## ", line)) {
    text <- sub("^## ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_par(doc, text, style = "heading 2")

  # H3 Headers (### Subsection)
  } else if (grepl("^### ", line)) {
    text <- sub("^### ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_par(doc, text, style = "heading 3")

  # H4 Headers (#### Sub-subsection)
  } else if (grepl("^#### ", line)) {
    text <- sub("^#### ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_par(doc, text, style = "heading 3")

  # Tables
  } else if (grepl("^\\|", line)) {
    table_lines <- c()
    while (i <= length(md_lines) && grepl("^\\|", md_lines[i])) {
      table_lines <- c(table_lines, md_lines[i])
      i <- i + 1
    }
    i <- i - 1

    if (length(table_lines) >= 2) {
      data_lines <- table_lines[!grepl("^\\|[-:\\|\\s]+\\|$", table_lines)]

      if (length(data_lines) >= 1) {
        parse_row <- function(row) {
          cells <- strsplit(row, "\\|")[[1]]
          cells <- cells[cells != ""]
          cells <- trimws(cells)
          return(cells)
        }

        rows <- lapply(data_lines, parse_row)
        ncols <- max(sapply(rows, length))

        rows <- lapply(rows, function(r) {
          if (length(r) < ncols) c(r, rep("", ncols - length(r)))
          else r[1:ncols]
        })

        if (length(rows) >= 2) {
          df <- as.data.frame(do.call(rbind, rows[-1]), stringsAsFactors = FALSE)
          colnames(df) <- rows[[1]]
          doc <- body_add_table(doc, df, style = "table_template")
          doc <- body_add_par(doc, "")
        }
      }
    }

  # Bullet points
  } else if (grepl("^- ", line) || grepl("^\\* ", line)) {
    text <- sub("^[-\\*] ", "", line)
    text <- gsub("\\*\\*([^*]+)\\*\\*", "\\1", text)
    doc <- body_add_par(doc, paste0("- ", text), style = "Normal")

  # Numbered lists (standalone, not headings)
  } else if (grepl("^[0-9]+\\. ", line) && !grepl("^[0-9]+\\. [A-Z]", line)) {
    # This is a list item like "1. First item"
    text <- line
    text <- gsub("\\*\\*([^*]+)\\*\\*", "\\1", text)
    doc <- body_add_par(doc, text, style = "Normal")

  # Table of contents lines (numbered items that are section names)
  } else if (grepl("^[0-9]+\\. [A-Z]", line)) {
    text <- line
    doc <- body_add_par(doc, text, style = "Normal")

  # Code blocks
  } else if (grepl("^```", line)) {
    i <- i + 1
    while (i <= length(md_lines) && !grepl("^```", md_lines[i])) {
      doc <- body_add_par(doc, md_lines[i], style = "Normal")
      i <- i + 1
    }

  # Bold text lines (like **Citation:**)
  } else if (grepl("^\\*\\*", line)) {
    text <- gsub("\\*\\*([^*]+)\\*\\*", "\\1", line)
    doc <- body_add_par(doc, text, style = "Normal")

  # Regular paragraphs
  } else {
    text <- line
    text <- gsub("\\*\\*([^*]+)\\*\\*", "\\1", text)
    text <- gsub("\\*([^*]+)\\*", "\\1", text)
    text <- gsub("`([^`]+)`", "\\1", text)
    doc <- body_add_par(doc, text, style = "Normal")
  }

  i <- i + 1
}

cat("  Markdown converted.\n\n")

# -----------------------------------------------------------------------------
# Step 5: Save Word document
# -----------------------------------------------------------------------------

cat("Step 4: Saving Word document...\n")

print(doc, target = docx_file)

if (file.exists(docx_file)) {
  cat("  Created:", docx_file, "\n\n")
} else {
  stop("Failed to create Word document.")
}

# -----------------------------------------------------------------------------
# Step 6: Convert Word to PDF using PowerShell and Word COM
# -----------------------------------------------------------------------------

cat("Step 5: Converting Word to PDF...\n")

if (.Platform$OS.type == "windows") {

  docx_path_ps <- normalizePath(docx_file, winslash = "/")
  pdf_path_ps  <- normalizePath(pdf_file, winslash = "/", mustWork = FALSE)

  ps_script <- sprintf('
$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Open("%s")
$doc.SaveAs([ref] "%s", [ref] 17)
$doc.Close()
$word.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
', docx_path_ps, pdf_path_ps)

  ps_file <- tempfile(fileext = ".ps1")
  writeLines(ps_script, ps_file)

  tryCatch({
    result <- system2("powershell",
                      args = c("-ExecutionPolicy", "Bypass", "-File", ps_file),
                      stdout = TRUE, stderr = TRUE)

    Sys.sleep(2)  # Give Word time to finish

    if (file.exists(pdf_file)) {
      cat("  Created:", pdf_file, "\n\n")
    } else {
      cat("  WARNING: PDF not created automatically.\n")
      cat("  Please open the .docx file in Word and Save As PDF.\n\n")
    }
  }, error = function(e) {
    cat("  WARNING: PDF conversion error:", e$message, "\n")
    cat("  Please open the .docx file in Word and Save As PDF.\n\n")
  })

  unlink(ps_file)

} else {
  cat("  NOTE: Automatic PDF conversion requires Windows + Microsoft Word.\n")
  cat("  Please open the .docx file and Save As PDF manually.\n\n")
}