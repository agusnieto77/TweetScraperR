# Helper interno de guardado en RDS ---------------------------------------

.require_output_dir <- function(dir) {
  if (!is.character(dir) || length(dir) != 1L || is.na(dir) || !nzchar(dir) || !dir.exists(dir)) {
    stop("Con save = TRUE, indica un directorio existente en `dir`.", call. = FALSE)
  }
}

.save_rds <- function(object, dir, prefix, save) {
  if (!save) return(invisible(NULL))
  path <- file.path(dir, paste0(prefix, "_", format(Sys.time(), "%Y_%m_%d_%H_%M_%S"), ".rds"))
  saveRDS(object, path)
  message("Datos guardados en ", path)
  invisible(path)
}
