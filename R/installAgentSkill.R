# Skill conversacional para agentes de IA ----------------------------------
#
# La skill vive en inst/skills/tweetscraperr (SKILL.md + references/) y sigue
# la especificacion Agent Skills (https://agentskills.io). Esta funcion solo
# la copia a la carpeta donde cada agente la descubre.

#' Install the TweetScraperR Skill for AI Agents
#'
#' @description
#'
#' <a href="https://lifecycle.r-lib.org/articles/stages.html#experimental" target="_blank"><img src="https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg" alt="[Experimental]"></a>
#'
#' Instala una *skill* (formato [Agent Skills](https://agentskills.io)) que
#' le enseña a un agente de IA a usar TweetScraperR de forma conversacional:
#' puesta a punto del motor y la sesión, qué función corresponde a cada pedido,
#' columnas devueltas, recetas de análisis y solución de errores frecuentes.
#'
#' Pensada en particular para **Posit Assistant** (el agente nativo de RStudio
#' y Positron), que la carga automáticamente cuando el pedido trata de X/Twitter
#' y también la expone como el comando `/tweetscraperr`. Sirve para cualquier
#' cliente compatible con Agent Skills.
#'
#' @param path Carpeta de skills elegida por el usuario. La funcion copia la
#'   skill a `path/tweetscraperr/`.
#' @param overwrite Lógico. Si `TRUE` reemplaza una instalación previa de la
#'   skill (útil tras actualizar el paquete). Por defecto `FALSE`.
#'
#' @return Invisiblemente, las rutas de las carpetas de la skill instaladas.
#'
#' @details
#' Indica la carpeta de skills del agente que quieras usar.
#'
#' La skill queda disponible en la siguiente conversación del agente.
#'
#' @export
#'
#' @examples
#' if (requireNamespace("withr", quietly = TRUE)) {
#'   local({
#'     destino <- withr::local_tempdir()
#'     installAgentSkill(path = destino)
#'     installAgentSkill(path = destino, overwrite = TRUE)
#'   })
#' }
installAgentSkill <- function(path, overwrite = FALSE) {
  if (missing(path) || !is.character(path) || length(path) != 1L || is.na(path) || !nzchar(path)) {
    stop("Indica una carpeta de destino en `path`.", call. = FALSE)
  }
  src <- system.file("skills", "tweetscraperr", package = "TweetScraperR")
  if (!nzchar(src) || !file.exists(file.path(src, "SKILL.md"))) {
    stop("No se encontr\u00f3 la skill (inst/skills/tweetscraperr) en el paquete instalado.")
  }
  root <- path.expand(path)
  dests <- file.path(root, "tweetscraperr")
  existing <- dests[dir.exists(dests)]
  if (length(existing) && !overwrite) {
    stop("La skill ya est\u00e1 instalada en: ", paste(existing, collapse = ", "),
         ". Us\u00e1 overwrite = TRUE para reemplazarla.")
  }
  if (dir.exists(dests)) unlink(dests, recursive = TRUE)
  if (!dir.exists(root)) dir.create(root, recursive = TRUE)
  if (!file.copy(src, root, recursive = TRUE)) {
    stop("No se pudo copiar la skill a ", root)
  }
  message("Skill instalada en ", dests)
  invisible(dests)
}
