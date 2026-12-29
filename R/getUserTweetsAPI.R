# Scraping via API GraphQL/JSON de X (experimental, rumbo a 0.4.0) ---------
#
# A diferencia del scraping por HTML (que parsea selectores CSS fragiles), estas
# funciones consultan la API GraphQL interna de X y parsean JSON estructurado.
# Reusan la sesion importada con importSessionX(); el navegador autenticado
# genera nativamente las cabeceras anti-bot, asi que no hay que reproducirlas.

#' Devuelve b si a es NULL (coalesce de NULL)
#' @noRd
.or_null <- function(a, b) if (is.null(a)) b else a

#' Parsea la fecha de Twitter ("Wdy Mon DD HH:MM:SS +0000 YYYY") a POSIXct UTC
#'
#' Independiente del locale del sistema (no usa nombres de mes/dia localizados).
#' @noRd
.x_parse_twitter_date <- function(x) {
  if (is.null(x) || !nzchar(x)) return(as.POSIXct(NA, tz = "UTC"))
  meses <- c(Jan = 1, Feb = 2, Mar = 3, Apr = 4, May = 5, Jun = 6,
             Jul = 7, Aug = 8, Sep = 9, Oct = 10, Nov = 11, Dec = 12)
  m <- regmatches(x, regexec("^\\w+ (\\w+) (\\d+) (\\d+):(\\d+):(\\d+) [+-]\\d+ (\\d+)$", x))[[1]]
  if (length(m) != 7) return(as.POSIXct(NA, tz = "UTC"))
  as.POSIXct(
    sprintf("%s-%02d-%02d %s:%s:%s", m[7], meses[[m[2]]], as.integer(m[3]), m[4], m[5], m[6]),
    tz = "UTC"
  )
}

#' Encuentra recursivamente la primera lista "instructions" en la respuesta
#'
#' La ruta del timeline difiere por endpoint (UserTweets vs SearchTimeline,
#' etc.); esta busqueda en profundidad la ubica sin hardcodear el path.
#' @noRd
.find_instructions <- function(x) {
  if (!is.list(x)) return(NULL)
  if (!is.null(x[["instructions"]]) && is.list(x[["instructions"]])) {
    return(x[["instructions"]])
  }
  for (el in x) {
    r <- .find_instructions(el)
    if (!is.null(r)) return(r)
  }
  NULL
}

#' Extrae un campo de cada item de una lista de entidades como vector character
#' @noRd
.entity_vec <- function(items, field) {
  if (is.null(items) || !length(items)) return(character(0))
  out <- vapply(items, function(x) .or_null(x[[field]], NA_character_), character(1))
  out[!is.na(out)]
}

#' Extrae URLs y tipos de media de un objeto legacy (fotos y videos/gifs)
#' @noRd
.extract_media <- function(lg) {
  media <- lg$extended_entities$media
  if (is.null(media)) media <- lg$entities$media
  if (is.null(media) || !length(media)) return(list(urls = character(0), tipos = character(0)))
  urls <- character(0)
  tipos <- character(0)
  for (m in media) {
    tipo <- .or_null(m$type, "photo")
    if (tipo %in% c("video", "animated_gif") && length(m$video_info$variants)) {
      mp4 <- Filter(function(v) identical(v$content_type, "video/mp4"), m$video_info$variants)
      if (length(mp4)) {
        br <- vapply(mp4, function(v) as.numeric(.or_null(v$bitrate, 0)), numeric(1))
        url <- mp4[[which.max(br)]]$url
      } else {
        url <- .or_null(m$media_url_https, NA_character_)
      }
    } else {
      url <- .or_null(m$media_url_https, NA_character_)
    }
    urls <- c(urls, url)
    tipos <- c(tipos, tipo)
  }
  list(urls = urls, tipos = tipos)
}

#' Extrae los emojis presentes en un texto (para compatibilidad con plotEmojis)
#' @noRd
.extract_emojis <- function(text) {
  if (is.null(text) || !nzchar(text)) return(character(0))
  pat <- paste0(
    "[\U0001F000-\U0001FAFF\U00002600-\U000027BF\U0001F1E6-\U0001F1FF",
    "\U00002B00-\U00002BFF\U00002190-\U000021FF\U0001F900-\U0001F9FF\U00002702-\U000027B0]"
  )
  m <- unlist(regmatches(text, gregexpr(pat, text, perl = TRUE)))
  m[nzchar(m)]
}

#' Etiqueta legible del campo `source` ('<a href="...">Twitter for iPhone</a>')
#' @noRd
.source_label <- function(src) {
  if (is.null(src) || !nzchar(src)) return(NA_character_)
  lab <- sub("^.*>([^<]*)<.*$", "\\1", src)
  if (identical(lab, src)) src else lab
}

#' Construye una fila-tibble de tweet a partir de un objeto tweet_results$result
#'
#' Los tweets largos (mas de 280 caracteres) traen en `legacy$full_text` solo
#' el comienzo: el texto completo y sus entidades viven en `note_tweet`.
#' @noRd
.tweet_row <- function(tr) {
  if (is.null(tr)) return(NULL)
  if (identical(tr$`__typename`, "TweetWithVisibilityResults")) tr <- tr$tweet
  lg <- tr$legacy
  if (is.null(lg$full_text)) return(NULL)
  core <- tr$core$user_results$result
  handle <- .or_null(core$core$screen_name, core$legacy$screen_name)
  tid <- .or_null(tr$rest_id, lg$id_str)
  note <- tr$note_tweet$note_tweet_results$result
  texto <- .or_null(note$text, lg$full_text)
  ent <- .or_null(note$entity_set, lg$entities)
  med <- .extract_media(lg)
  qr <- tr$quoted_status_result$result
  if (identical(qr$`__typename`, "TweetWithVisibilityResults")) qr <- qr$tweet
  rt <- lg$retweeted_status_result$result
  if (identical(rt$`__typename`, "TweetWithVisibilityResults")) rt <- rt$tweet
  reply_to <- lg$in_reply_to_screen_name
  tibble::tibble(
    fecha            = .x_parse_twitter_date(lg$created_at),
    user             = if (is.null(handle)) NA_character_ else paste0("@", handle),
    texto            = texto,
    idioma           = .or_null(lg$lang, NA_character_),
    respuestas       = as.integer(.or_null(lg$reply_count, NA)),
    retweets         = as.integer(.or_null(lg$retweet_count, NA)),
    citas            = as.integer(.or_null(lg$quote_count, NA)),
    megustas         = as.integer(.or_null(lg$favorite_count, NA)),
    views            = suppressWarnings(as.integer(.or_null(tr$views$count, NA))),
    emoticones       = list(.extract_emojis(texto)),
    hashtags         = list(.entity_vec(ent$hashtags, "text")),
    menciones        = list(.entity_vec(ent$user_mentions, "screen_name")),
    urls_externas    = list(.entity_vec(ent$urls, "expanded_url")),
    media            = list(med$urls),
    media_tipo       = list(med$tipos),
    es_retweet       = !is.null(lg$retweeted_status_result),
    es_cita          = isTRUE(lg$is_quote_status),
    tweet_citado_id  = .or_null(qr$rest_id, NA_character_),
    conversation_id  = .or_null(lg$conversation_id_str, NA_character_),
    url              = if (is.null(handle)) NA_character_ else paste0("https://x.com/", handle, "/status/", tid),
    tweet_id         = .or_null(tid, NA_character_),
    user_id          = .or_null(.or_null(core$rest_id, lg$user_id_str), NA_character_),
    respuesta_a_id   = .or_null(lg$in_reply_to_status_id_str, NA_character_),
    respuesta_a_user = if (is.null(reply_to)) NA_character_ else paste0("@", reply_to),
    retweet_id       = .or_null(rt$rest_id, NA_character_),
    guardados        = as.integer(.or_null(lg$bookmark_count, NA)),
    fuente           = .source_label(tr$source),
    sensible         = isTRUE(lg$possibly_sensitive),
    editado          = length(tr$edit_control$edit_tweet_ids) > 1L,
    lugar            = .or_null(lg$place$full_name, NA_character_),
    pais             = .or_null(lg$place$country, NA_character_)
  )
}

#' Junta los tweet_results de un entry: directo o anidado en conversationthread
#' @noRd
.entry_tweet_results <- function(e) {
  res <- list()
  tr <- e$content$itemContent$tweet_results$result
  if (!is.null(tr)) res[[length(res) + 1L]] <- tr
  for (it in .or_null(e$content$items, list())) {
    tr2 <- it$item$itemContent$tweet_results$result
    if (!is.null(tr2)) res[[length(res) + 1L]] <- tr2
  }
  res
}

#' Extrae los tweets y el cursor de una respuesta de timeline GraphQL
#'
#' Funciona para timelines simples (UserTweets, SearchTimeline) y para hilos de
#' conversacion (TweetDetail), donde cada entry `conversationthread-*` agrupa
#' varias respuestas en `content$items`.
#' @noRd
.parse_timeline_tweets <- function(d) {
  insts <- .find_instructions(d)
  if (is.null(insts)) return(list(tweets = NULL, cursor = NA_character_))
  rows <- list()
  cursor <- NA_character_
  for (ins in insts) {
    for (e in .or_null(ins$entries, list())) {
      eid <- .or_null(e$entryId, "")
      if (grepl("^cursor-bottom", eid)) {
        cursor <- .or_null(e$content$value, cursor)
        next
      }
      for (tr in .entry_tweet_results(e)) {
        row <- .tweet_row(tr)
        if (!is.null(row)) rows[[length(rows) + 1L]] <- row
      }
    }
  }
  list(
    tweets = if (length(rows)) dplyr::bind_rows(rows) else NULL,
    cursor = cursor
  )
}

#' Get Tweets from a User Timeline via the X API (experimental)
#'
#' @description
#'
#' <a href="https://lifecycle.r-lib.org/articles/stages.html#experimental" target="_blank"><img src="https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg" alt="[Experimental]"></a>
#'
#' Recupera los tweets del timeline de unx usuarix consultando la **API GraphQL
#' interna de X** (en lugar de scrapear HTML). Devuelve datos estructurados
#' directamente del JSON: texto completo (sin truncar), fecha exacta, y metricas
#' (respuestas, retweets, citas, me gusta, vistas). Requiere una sesion
#' importada con [importSessionX()].
#'
#' @param username Nombre de usuarix (sin @). Por defecto "NASA".
#' @param n_tweets Numero maximo de tweets a recuperar. Por defecto 40.
#' @param dir Directorio de destino del RDS. Obligatorio para guardar.
#' @param save Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`.
#'   Por defecto FALSE: no se escribe ningun archivo.
#'
#' @return Un tibble con un tweet por fila y columnas: fecha, user, texto
#'   (completo, tambien en tweets largos), idioma, respuestas, retweets, citas,
#'   megustas, views, emoticones (lista), hashtags (lista), menciones (lista),
#'   urls_externas (lista), media (lista de URLs), media_tipo (lista:
#'   photo/video/animated_gif), es_retweet, es_cita, tweet_citado_id,
#'   conversation_id, url, tweet_id, user_id (autorx), respuesta_a_id,
#'   respuesta_a_user, retweet_id (tweet original de un retweet), guardados,
#'   fuente (app de publicacion), sensible, editado, lugar y pais (geoetiqueta,
#'   si la hay).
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
#'     tw <- getUserTweetsAPI("NASA", n_tweets = 100)
#'   })
#' }
#' }
getUserTweetsAPI <- function(username = "NASA", n_tweets = 40, dir = NULL, save = FALSE) {
  if (save) .require_output_dir(dir)
  if (!nzchar(username)) stop("Necesito un nombre de usuarix.")
  url <- paste0("https://x.com/", username)
  message("Recolectando timeline de @", username, "...\n")
  docs <- .pw_harvest(url, "UserOriginalsTimeline", max_scrolls = .scrolls_for(n_tweets), n = n_tweets)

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
  .save_rds(tweets, dir, paste0("api_timeline_", username), save = save)
  tweets
}
