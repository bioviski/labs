## Generate session metadata for reproducibility documentation
## Captures R session info and writes it to a metadata file

generate_session_metadata <- function(output_file = "session_metadata.txt") {
  info <- sessionInfo()

  lines <- c(
    paste("Date:", format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z")),
    paste("R version:", info$R.version$version.string),
    paste("Platform:", info$platform),
    paste("OS:", info$running),
    "",
    "Base packages:",
    paste(" ", info$basePkgs, collapse = "\n"),
    "",
    "Attached packages:"
  )

  if (length(info$otherPkgs) > 0) {
    pkg_lines <- vapply(info$otherPkgs, function(pkg) {
      paste0("  ", pkg$Package, " ", pkg$Version)
    }, character(1))
    lines <- c(lines, pkg_lines)
  } else {
    lines <- c(lines, "  (none)")
  }

  lines <- c(lines, "", "Loaded packages:")
  if (length(info$loadedOnly) > 0) {
    loaded_lines <- vapply(info$loadedOnly, function(pkg) {
      paste0("  ", pkg$Package, " ", pkg$Version)
    }, character(1))
    lines <- c(lines, loaded_lines)
  } else {
    lines <- c(lines, "  (none)")
  }

  writeLines(lines, con = output_file)
  invisible(output_file)
}

if (!interactive()) {
  output <- generate_session_metadata()
  cat("Session metadata written to:", output, "\n")
}
