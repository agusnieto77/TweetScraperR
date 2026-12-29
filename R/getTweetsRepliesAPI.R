# Respuestas/hilo via API GraphQL/JSON de X (experimental, rumbo a 0.4.0) ---
#
# TweetDetail exige x-client-transaction-id, asi que se cosecha la respuesta
# JSON que dispara la app al navegar el tweet (.pw_harvest). Las respuestas
# vienen en entries `conversationthread-*`, que el parser .parse_timeline_tweets
# ya desarma (via .entry_tweet_results).

#' Get Tweet Replies / Thread via the X API (experimental)
#'
#' @description
#'
#' <a href="https://lifecycle.r-lib.org/articles/stages.html#experimental" target="_blank"><img src="https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg" alt="[Experimental]"></a>
#'
#' Recupera el tweet y sus respuestas (hilo de conversacion) consultando la
#' **API GraphQL interna de X**. Devuelve datos estructurados del JSON. Requiere
#' una sesion importada con [importSessionX()].
#'
#' @param url URL del tweet del cual obtener las respuestas.
#' @param n_tweets Numero maximo de tweets (tweet + respuestas) a recuperar.
#'   Por defecto 40.
#' @param dir Directorio de destino del RDS. Obligatorio para guardar.
#' @param save Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`.
#'   Por defecto FALSE: no se escribe ningun archivo.
#'
#' @return Un tibble con un tweet por fila (mismas columnas que
#'   [getUserTweetsAPI()], incluyendo media, hashtags, menciones, etc.).
#' @export
#'
#' @examples
#' \donttest{
#' # Requiere Playwright y las cookies de una sesión propia de X.
#' if (Sys.getenv("TWEETSCRAPERR_EXAMPLES") == "true" &&
#'     nzchar(Sys.getenv("X_COOKIES")) &&
#'     requireNamespace("withr", quietly = TRUE)) {
#'   local({
#'     carpeta <- withr::local_tempdir()
#'     withr::local_options(list(TweetScraperR.data_dir = carpeta))
#'     importSessionX(cookies = Sys.getenv("X_COOKIES"))
#'     getTweetsRepliesAPI("https://x.com/sanchezcastejon/status/2111426246517072370", n_tweets = 100)
#'   })
#' }
#' }
getTweetsRepliesAPI <- function(url, n_tweets = 40, dir = NULL, save = FALSE) {
  if (save) .require_output_dir(dir)
  if (missing(url) || !nzchar(url)) stop("Necesito la URL de un tweet.")
  message("Recolectando respuestas de: ", url)
  docs <- .pw_harvest(url, "TweetDetail", max_scrolls = .scrolls_for(n_tweets), n = n_tweets)

  rows <- list()
  for (d in docs) {
    p <- .parse_timeline_tweets(d)
    if (!is.null(p$tweets)) rows[[length(rows) + 1L]] <- p$tweets
  }
  tweets <- if (length(rows)) {
    dplyr::distinct(dplyr::bind_rows(rows), tweet_id, .keep_all = TRUE)
  } else {
    tibble::tibble()
  }
  if (nrow(tweets) > n_tweets) tweets <- utils::head(tweets, n_tweets)
  message(paste("Tweets \u00fanicos recolectados:", nrow(tweets)))

  prefix <- paste0("api_replies_", gsub("https://x.com/(.*)/status/(.*)", "\\1_\\2", url))
  .save_rds(tweets, dir, prefix, save = save)
  tweets
}
