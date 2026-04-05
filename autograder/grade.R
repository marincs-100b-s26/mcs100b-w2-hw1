suppressPackageStartupMessages({
  library(knitr)
  library(ottr)
})

# ── Find the student's submission ─────────────────────────────────────────────
submission_dir <- "/autograder/submission"
files <- list.files(
  submission_dir,
  pattern  = "\\.(qmd|Rmd|R)$",
  full.names = TRUE,
  ignore.case = TRUE
)

if (length(files) == 0) {
  writeLines(
    '{"score": 0, "output": "No submission file found (.qmd, .Rmd, or .R)."}',
    "/autograder/results/results.json"
  )
  quit(status = 0)
}

student_file <- files[1]

# ── Convert .qmd / .Rmd → .R so ottr can source it ───────────────────────────
if (grepl("\\.(qmd|rmd)$", student_file, ignore.case = TRUE)) {
  r_file <- file.path(tempdir(), "submission.R")
  knitr::purl(student_file, output = r_file, quiet = TRUE, documentation = 0)

  # Remove ottr::check() calls — they reference relative paths that don't
  # exist in the grading environment and would cause noisy errors.
  lines <- readLines(r_file)
  lines <- lines[!grepl("ottr::check", lines, fixed = TRUE)]
  writeLines(lines, r_file)

  student_file <- r_file
}

# ── Grade ─────────────────────────────────────────────────────────────────────
ottr::run_autograder(
  script_path = student_file,
  ignore_errors = TRUE,
  test_dir = "/autograder/source/tests"
)
