# Get the Combined Timeline of Several Users via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera y combina los timelines de varias cuentas consultando la **API
GraphQL interna de X**, en una sola sesion de navegador (batch). Util
para monitorear un conjunto curado de cuentas (lo que harias con una
Lista de X, pero sin necesitar un list_id). Devuelve un unico tibble
ordenado por fecha (mas reciente primero) y deduplicado. Requiere una
sesion importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

## Usage

``` r
getTweetsTimelinesAPI(usernames, n_tweets = 40, dir = NULL, save = FALSE)
```

## Arguments

- usernames:

  Vector de nombres de usuarix (acepta "NASA", "@NASA" o la URL completa
  "https://x.com/NASA").

- n_tweets:

  Numero maximo de tweets a recuperar **por cuenta**. Por defecto 40.

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con un tweet por fila (mismas columnas que
[`getUserTweetsAPI()`](https://agusnieto77.github.io/TweetScraperR/reference/getUserTweetsAPI.md)),
combinado y ordenado por fecha.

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
    getTweetsTimelinesAPI(c("elravignani", "NucleoIdaes", "BNMMArgentina"), n_tweets = 100)
  })
}
# }
```
