# Get a User's Media Tweets via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera los tweets con media (fotos/videos) de unx usuarix consultando
la **API GraphQL interna de X** (UserMedia). Devuelve datos
estructurados del JSON. Requiere una sesion importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

## Usage

``` r
getUserMediaAPI(username = "NASA", n_tweets = 40, dir = NULL, save = FALSE)
```

## Arguments

- username:

  Nombre de usuarix (sin @). Por defecto "NASA".

- n_tweets:

  Numero maximo de tweets a recuperar. Por defecto 40.

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con un tweet por fila (mismas columnas que getUserTweetsAPI).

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
    getUserMediaAPI("NASA", n_tweets = 100)
  })
}
# }
```
