# Optional Windows integration check; run in a fresh Rscript process.
# Usage: Rscript --vanilla tools/check-windows-python.R REQUESTED_PYTHON [EXPECTED_PYTHON] [MODULE]
main <- function(args) {
  if (.Platform$OS.type != "windows") stop("This check is for Windows.")
  if (!length(args) || length(args) > 3L) {
    stop("Usage: Rscript --vanilla tools/check-windows-python.R REQUESTED_PYTHON [EXPECTED_PYTHON] [MODULE]")
  }
  if (!requireNamespace("reticulate", quietly = TRUE)) stop("reticulate is required.")
  normalize <- function(path) normalizePath(path, winslash = "/", mustWork = TRUE)
  requested <- normalize(args[[1]])
  expected <- if (length(args) >= 2L) normalize(args[[2]]) else requested
  module <- if (length(args) == 3L) args[[3]] else "json"
  if (!grepl("^[A-Za-z_][A-Za-z0-9_]*(\\.[A-Za-z_][A-Za-z0-9_]*)*$", module)) {
    stop("Use a valid dotted Python module name.")
  }
  Sys.setenv(RETICULATE_PYTHON = requested)
  actual <- normalize(reticulate::import("sys")$executable)
  if (!identical(tolower(actual), tolower(expected))) {
    stop(sprintf("Python mismatch:\n  expected: %s\n  actual:   %s", expected, actual))
  }
  invisible(reticulate::import(module))
  cat("Python matched:", actual, "\nImport passed:", module, "\n")
}
main(commandArgs(trailingOnly = TRUE))
