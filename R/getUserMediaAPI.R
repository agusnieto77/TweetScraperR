# Media de un usuario via API GraphQL/JSON de X (experimental, 0.4.0) -------

#' Get a User's Media Tweets via the X API (experimental)
#'
#' @description
#'
#' <a href="https://lifecycle.r-lib.org/articles/stages.html#experimental" target="_blank"><img src="https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg" alt="[Experimental]"></a>
#'
#' Recupera los tweets con media (fotos/videos) de unx usuarix consultando la
#' **API GraphQL interna de X** (UserMedia). Devuelve datos estructurados del
#' JSON. Requiere una sesion importada con [importSessionX()].
#'
#' @param username Nombre de usuarix (sin @). Por defecto "NASA".
#' @param n_tweets Numero maximo de tweets a recuperar. Por defecto 40.
#' @param dir Directorio de destino del RDS. Obligatorio para guardar.
#' @param save Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`.
#'   Por defecto FALSE: no se escribe ningun archivo.
#'
#' @return Un tibble con un tweet por fila (mismas columnas que getUserTweetsAPI).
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
#'     getUserMediaAPI("NASA", n_tweets = 100)
#'   })
#' }
#' }
getUserMediaAPI <- function(username = "NASA", n_tweets = 40, dir = NULL, save = FALSE) {
  if (save) .require_output_dir(dir)
  if (!nzchar(username)) stop("Necesito un nombre de usuarix.")
  url <- paste0("https://x.com/", username, "/media")
  message("Recolectando media de @", username, "...\n")
  docs <- .pw_harvest(url, "UserVideoTimeline", max_scrolls = .scrolls_for(n_tweets), n = n_tweets)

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
  message(paste("Tweets de media recolectados:", nrow(tweets)))
  .save_rds(tweets, dir, paste0("api_media_", username), save = save)
  tweets
}
