# =============================================================================
# Generate Technical Report Documents (Word and PDF)
# =============================================================================
#
# Purpose: Convert technical_report.md to Word (.docx) and PDF formats
#          with proper academic formatting:
#          - Times New Roman 12pt
#          - Justified text
#          - 1.5 line spacing
#          - Page numbers
#          - Black and white only
#
# Input:  proposal/technical_report.md
# Output: proposal/technical_report.docx
#         proposal/technical_report.pdf
#
# =============================================================================

# -----------------------------------------------------------------------------
# Step 1: Load packages
# -----------------------------------------------------------------------------

cat("Step 1: Loading packages...\n")

required_packages <- c("here", "officer", "flextable")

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

md_file   <- here("proposal", "technical_report.md")
docx_file <- here("proposal", "technical_report.docx")
pdf_file  <- here("proposal", "technical_report.pdf")

cat("  Project root:", here(), "\n")
cat("  Input:       ", md_file, "\n")
cat("  Output Word: ", docx_file, "\n")
cat("  Output PDF:  ", pdf_file, "\n\n")

if (!file.exists(md_file)) {
  stop("Input file not found: ", md_file)
}

# -----------------------------------------------------------------------------
# Step 3: Define formatting constants
# -----------------------------------------------------------------------------

# Font settings
FONT_NAME <- "Times New Roman"
FONT_SIZE_NORMAL <- 12
FONT_SIZE_H1 <- 14
FONT_SIZE_H2 <- 13
FONT_SIZE_H3 <- 12
FONT_SIZE_H4 <- 12

# Line spacing (1.5 = 360 twips; 1 line = 240 twips)
LINE_SPACING <- 360

# -----------------------------------------------------------------------------
# Step 4: Helper functions
# -----------------------------------------------------------------------------

# Strip section numbers from headings (e.g., "1.2.3 Title" -> "Title")
strip_section_number <- function(text) {
  text <- sub("^S?[0-9]+\\.?[0-9]*\\.?[0-9]*\\.?\\s*", "", text)
  return(trimws(text))
}

# Remove markdown formatting from text
clean_markdown <- function(text) {
  text <- gsub("\\*\\*([^*]+)\\*\\*", "\\1", text)  # Bold
  text <- gsub("\\*([^*]+)\\*", "\\1", text)        # Italic
  text <- gsub("`([^`]+)`", "\\1", text)            # Inline code
  return(text)
}

# Create paragraph properties for normal text (justified, 1.5 spacing)
fp_normal <- fp_par(
  text.align = "justify",
  line_spacing = 1.5
)

# Create paragraph properties for headings (left-aligned, 1.5 spacing)
fp_heading <- fp_par(
  text.align = "left",
  line_spacing = 1.5
)

# Create paragraph properties for tables
fp_table <- fp_par(
  text.align = "left",
  line_spacing = 1
)

# Create text properties
fp_text_normal <- fp_text(
  font.family = FONT_NAME,
  font.size = FONT_SIZE_NORMAL,
  color = "black"
)

fp_text_h1 <- fp_text(
  font.family = FONT_NAME,
  font.size = FONT_SIZE_H1,
  bold = TRUE,
  color = "black"
)

fp_text_h2 <- fp_text(
  font.family = FONT_NAME,
  font.size = FONT_SIZE_H2,
  bold = TRUE,
  color = "black"
)

fp_text_h3 <- fp_text(
  font.family = FONT_NAME,
  font.size = FONT_SIZE_H3,
  bold = TRUE,
  color = "black"
)

fp_text_h4 <- fp_text(
  font.family = FONT_NAME,
  font.size = FONT_SIZE_H4,
  bold = TRUE,
  italic = TRUE,
  color = "black"
)

fp_text_table <- fp_text(
  font.family = FONT_NAME,
  font.size = 10,
  color = "black"
)

# -----------------------------------------------------------------------------
# Step 5: Convert markdown to Word
# -----------------------------------------------------------------------------

cat("Step 3: Converting markdown to Word...\n")

md_lines <- readLines(md_file, encoding = "UTF-8", warn = FALSE)

doc <- read_docx()

# Add page numbers in footer
doc <- body_set_default_section(
  doc,
  value = prop_section(
    page_margins = page_mar(
      bottom = 1,
      top = 1,
      right = 1,
      left = 1,
      header = 0.5,
      footer = 0.5,
      gutter = 0
    ),
    type = "continuous"
  )
)

i <- 1
while (i <= length(md_lines)) {
  line <- md_lines[i]

  # Skip empty lines (but we'll handle paragraph spacing via formatting)
  if (trimws(line) == "") {
    i <- i + 1
    next
  }

  # Skip horizontal rules (---)
  if (grepl("^---+$", line)) {
    i <- i + 1
    next
  }

  # H1 Headers (# )
  if (grepl("^# ", line)) {
    text <- sub("^# ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_fpar(
      doc,
      fpar(ftext(text, prop = fp_text_h1), fp_p = fp_heading)
    )
    doc <- body_add_par(doc, "", style = "Normal")  # Add spacing after heading

  # H2 Headers (## )
  } else if (grepl("^## ", line)) {
    text <- sub("^## ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_fpar(
      doc,
      fpar(ftext(text, prop = fp_text_h2), fp_p = fp_heading)
    )
    doc <- body_add_par(doc, "", style = "Normal")

  # H3 Headers (### )
  } else if (grepl("^### ", line)) {
    text <- sub("^### ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_fpar(
      doc,
      fpar(ftext(text, prop = fp_text_h3), fp_p = fp_heading)
    )

  # H4 Headers (#### )
  } else if (grepl("^#### ", line)) {
    text <- sub("^#### ", "", line)
    text <- strip_section_number(text)
    doc <- body_add_fpar(
      doc,
      fpar(ftext(text, prop = fp_text_h4), fp_p = fp_heading)
    )

  # Tables
  } else if (grepl("^\\|", line)) {
    table_lines <- c()
    while (i <= length(md_lines) && grepl("^\\|", md_lines[i])) {
      table_lines <- c(table_lines, md_lines[i])
      i <- i + 1
    }
    i <- i - 1

    if (length(table_lines) >= 2) {
      # Filter out separator rows (|---|---|)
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

        # Ensure all rows have same number of columns
        rows <- lapply(rows, function(r) {
          if (length(r) < ncols) c(r, rep("", ncols - length(r)))
          else r[1:ncols]
        })

        if (length(rows) >= 2) {
          df <- as.data.frame(do.call(rbind, rows[-1]), stringsAsFactors = FALSE)
          colnames(df) <- rows[[1]]

          # Create table with black borders only
          ft <- flextable::flextable(df)
          ft <- flextable::font(ft, fontname = FONT_NAME, part = "all")
          ft <- flextable::fontsize(ft, size = 10, part = "all")
          ft <- flextable::color(ft, color = "black", part = "all")
          ft <- flextable::bold(ft, bold = TRUE, part = "header")
          ft <- flextable::align(ft, align = "left", part = "all")
          ft <- flextable::border_remove(ft)
          ft <- flextable::hline_top(ft, border = officer::fp_border(color = "black", width = 1), part = "header")
          ft <- flextable::hline_bottom(ft, border = officer::fp_border(color = "black", width = 1), part = "header")
          ft <- flextable::hline_bottom(ft, border = officer::fp_border(color = "black", width = 1), part = "body")
          ft <- flextable::autofit(ft)

          doc <- flextable::body_add_flextable(doc, ft)
          doc <- body_add_par(doc, "", style = "Normal")
        }
      }
    }

  # Bullet points
  } else if (grepl("^- ", line) || grepl("^\\* ", line)) {
    text <- sub("^[-\\*] ", "", line)
    text <- clean_markdown(text)
    doc <- body_add_fpar(
      doc,
      fpar(
        ftext(paste0("\u2022 ", text), prop = fp_text_normal),
        fp_p = fp_par(text.align = "justify", line_spacing = 1.5, padding.left = 20)
      )
    )

  # Numbered lists
  } else if (grepl("^[0-9]+\\. ", line)) {
    text <- clean_markdown(line)
    doc <- body_add_fpar(
      doc,
      fpar(ftext(text, prop = fp_text_normal), fp_p = fp_normal)
    )

  # Code blocks
  } else if (grepl("^```", line)) {
    i <- i + 1
    while (i <= length(md_lines) && !grepl("^```", md_lines[i])) {
      doc <- body_add_fpar(
        doc,
        fpar(
          ftext(md_lines[i], prop = fp_text(font.family = "Courier New", font.size = 10, color = "black")),
          fp_p = fp_par(text.align = "left", line_spacing = 1)
        )
      )
      i <- i + 1
    }

  # Bold text lines (starting with **)
  } else if (grepl("^\\*\\*", line)) {
    text <- clean_markdown(line)
    doc <- body_add_fpar(
      doc,
      fpar(
        ftext(text, prop = fp_text(font.family = FONT_NAME, font.size = FONT_SIZE_NORMAL, bold = TRUE, color = "black")),
        fp_p = fp_normal
      )
    )

  # Regular paragraphs
  } else {
    text <- clean_markdown(line)
    if (nchar(trimws(text)) > 0) {
      doc <- body_add_fpar(
        doc,
        fpar(ftext(text, prop = fp_text_normal), fp_p = fp_normal)
      )
    }
  }

  i <- i + 1
}

cat("  Markdown converted.\n\n")

# -----------------------------------------------------------------------------
# Step 6: Save Word document
# -----------------------------------------------------------------------------

cat("Step 4: Saving Word document...\n")

print(doc, target = docx_file)

if (file.exists(docx_file)) {
  cat("  Created:", docx_file, "\n\n")
} else {
  stop("Failed to create Word document.")
}

# -----------------------------------------------------------------------------
# Step 7: Convert Word to PDF using PowerShell and Word COM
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

    Sys.sleep(2)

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

# -----------------------------------------------------------------------------
# Step 8: Summary
# -----------------------------------------------------------------------------

cat("=============================================================\n")
cat("TECHNICAL REPORT GENERATION COMPLETE\n")
cat("=============================================================\n")
cat("\nFormatting applied:\n")
cat("  - Font: Times New Roman 12pt\n")
cat("  - Text alignment: Justified\n")
cat("  - Line spacing: 1.5\n")
cat("  - Colors: Black and white only\n")
cat("\nOutput files:\n")
if (file.exists(docx_file)) {
  cat("  [OK] ", docx_file, "\n")
  cat("       Size:", round(file.info(docx_file)$size / 1024, 1), "KB\n")
}
if (file.exists(pdf_file)) {
  cat("  [OK] ", pdf_file, "\n")
  cat("       Size:", round(file.info(pdf_file)$size / 1024, 1), "KB\n")
} else {
  cat("  [--] ", pdf_file, "(manual conversion required)\n")
}
cat("\nNOTE: Page numbers should be added manually in Word:\n")
cat("  Insert > Page Number > Bottom of Page\n")
cat("\n")
