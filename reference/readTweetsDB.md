# Read Tweets Saved by a Long Download

Lee los tweets guardados en la base SQLite de
[`getTweetsHistoricalAPI()`](https://agusnieto77.github.io/TweetScraperR/reference/getTweetsHistoricalAPI.md),
[`getTweetsLiveAPI()`](https://agusnieto77.github.io/TweetScraperR/reference/getTweetsLiveAPI.md)
o
[`getTweetsThreadsAPI()`](https://agusnieto77.github.io/TweetScraperR/reference/getTweetsThreadsAPI.md)
(con `save = TRUE` o `db`), sin volver a descargar nada. Sirve tambien
para revisar lo recolectado por una descarga cortada antes de
reanudarla.

## Usage

``` r
readTweetsDB(db)
```

## Arguments

- db:

  Ruta al archivo `.sqlite`.

## Value

Un tibble con un tweet por fila, del mas nuevo al mas viejo (mismas
columnas que
[`getTweetsSearchAPI()`](https://agusnieto77.github.io/TweetScraperR/reference/getTweetsSearchAPI.md)).

## Examples

``` r
# \donttest{
# Requiere el motor configurado y las cookies de una sesión propia de X.
if (Sys.getenv("TWEETSCRAPERR_EXAMPLES") == "true" &&
    nzchar(Sys.getenv("X_COOKIES")) &&
    requireNamespace("withr", quietly = TRUE)) {
  local({
    carpeta <- withr::local_tempdir()
    withr::local_options(TweetScraperR.data_dir = carpeta)
    importSessionX(cookies = Sys.getenv("X_COOKIES"))
    db <- file.path(carpeta, "captura.sqlite")
    vivo <- getTweetsLiveAPI("#RStats", interval = 60, duration = 120, db = db)
    # La lectura de la base es local.
    tw <- readTweetsDB(db)
  })
}
# }
```
