.guide_path <- function() {
  system.file("extdata", "Statistik_1_del_2_Uppslagsverk.R",
              package = "statistik1", mustWork = TRUE)
}

.guide_lines <- function() {
  readLines(.guide_path(), encoding = "UTF-8", warn = FALSE)
}

.guide_sections <- function(lines) {
  starts <- grep("^# [0-9]{2}\\. .* ----$", lines)
  data.frame(
    nr = as.integer(substr(lines[starts], 3L, 4L)),
    rubrik = sub(" ----$", "", substring(lines[starts], 7L)),
    start = starts,
    slut = c(starts[-1L] - 1L, length(lines)),
    stringsAsFactors = FALSE
  )
}

.valid_text <- function(x) {
  is.character(x) && length(x) == 1L && !is.na(x) && nzchar(trimws(x))
}

avsnitt <- function() {
  x <- .guide_sections(.guide_lines())
  print(x[c("nr", "rubrik")], row.names = FALSE)
  invisible(x)
}

sok <- function(ord, max_traffar = 30L) {
  if (!.valid_text(ord)) stop("Ange ett sokord som text.")
  if (!is.numeric(max_traffar) || length(max_traffar) != 1L ||
      is.na(max_traffar) || max_traffar < 1 ||
      (is.finite(max_traffar) && max_traffar != floor(max_traffar))) {
    stop("max_traffar ska vara ett positivt heltal eller Inf.")
  }
  lines <- .guide_lines()
  sections <- .guide_sections(lines)
  hits <- grep(tolower(ord), tolower(lines), fixed = TRUE)
  if (!length(hits)) {
    cat("Inga traffar. Prova ett annat sokord.\n")
    return(invisible(data.frame(rad = integer(), avsnitt = integer(), text = character())))
  }
  # The first lines precede the numbered sections: mark those with NA.
  idx <- findInterval(hits, sections$start)
  numbers <- rep(NA_integer_, length(idx))
  numbers[idx > 0L] <- sections$nr[idx[idx > 0L]]
  out <- data.frame(rad = hits, avsnitt = numbers, text = lines[hits],
                    stringsAsFactors = FALSE)
  shown <- utils::head(seq_len(nrow(out)), n = min(max_traffar, nrow(out)))
  for (i in shown) {
    cat(sprintf("[Avsnitt %s | rad %d] %s\n",
                if (is.na(out$avsnitt[i])) "intro" else sprintf("%02d", out$avsnitt[i]),
                out$rad[i], out$text[i]))
  }
  cat(sprintf("\nVisar %d av %d traffar. Oppna ett helt avsnitt med uppslagsverk(nr).\n",
              length(shown), nrow(out)))
  invisible(out)
}

uppslagsverk <- function(amne = NULL) {
  if (is.null(amne)) {
    # Open a temporary copy, never edit the installed original.
    dest <- tempfile(pattern = "Statistik_1_", fileext = ".R")
    spara_uppslagsverk(dest)
    if (interactive()) {
      utils::file.edit(dest, title = "Statistik 1 - Uppslagsverk")
    } else {
      cat(paste(.guide_lines(), collapse = "\n"), "\n", sep = "")
    }
    return(invisible(dest))
  }
  lines <- .guide_lines()
  sections <- .guide_sections(lines)
  if (is.numeric(amne) && length(amne) == 1L && !is.na(amne) && is.finite(amne)) {
    match_rows <- which(sections$nr == amne)
    if (!length(match_rows)) stop("Ange ett avsnittsnummer mellan 0 och 25.")
  } else if (.valid_text(amne)) {
    match_rows <- grep(tolower(trimws(amne)), tolower(sections$rubrik), fixed = TRUE)
    if (!length(match_rows)) return(invisible(sok(amne)))
  } else {
    stop("Ange ett avsnittsnummer eller ett sokord.")
  }
  for (i in match_rows) {
    cat(paste(lines[sections$start[i]:sections$slut[i]], collapse = "\n"), "\n\n", sep = "")
  }
  invisible(sections[match_rows, c("nr", "rubrik"), drop = FALSE])
}

spara_uppslagsverk <- function(fil = "Statistik_1_del_2_Uppslagsverk.R", skriv_over = FALSE) {
  if (!.valid_text(fil)) stop("Ange ett giltigt filnamn.")
  if (!is.logical(skriv_over) || length(skriv_over) != 1L || is.na(skriv_over)) {
    stop("skriv_over ska vara TRUE eller FALSE.")
  }
  fil <- path.expand(fil)
  if (file.exists(fil) && !skriv_over) stop("Filen finns redan. Valj ett annat namn eller skriv_over = TRUE.")
  if (!file.copy(.guide_path(), fil, overwrite = skriv_over)) stop("Kunde inte spara filen.")
  invisible(normalizePath(fil, winslash = "/", mustWork = TRUE))
}
