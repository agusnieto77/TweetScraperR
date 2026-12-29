# Get Tweet Data from URLs via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera los datos de tweets a partir de sus URLs consultando la **API
GraphQL interna de X** (TweetDetail). Devuelve datos estructurados del
JSON. Es el reemplazo basado en API de `getTweetsData()`. Requiere una
sesion importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

## Usage

``` r
getTweetsDataAPI(urls_tweets, dir = NULL, save = FALSE)
```

## Arguments

- urls_tweets:

  Vector de URLs de tweets (formato https://x.com/u/status/123).

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con una fila por tweet (mismas columnas que getUserTweetsAPI).

## Examples

``` r
# \donttest{
# Requiere Playwright y las cookies de una sesión propia de X.
if (Sys.getenv("TWEETSCRAPERR_EXAMPLES") == "true" &&
    nzchar(Sys.getenv("X_COOKIES")) &&
    requireNamespace("withr", quietly = TRUE)) {
  local({
    carpeta <- withr::local_tempdir()
    withr::local_options(list(TweetScraperR.data_dir = carpeta))
    importSessionX(cookies = Sys.getenv("X_COOKIES"))
    getTweetsDataAPI("https://x.com/sanchezcastejon/status/2111426246517072370")
  })
}
# }
```
