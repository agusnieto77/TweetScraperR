# Get the Accounts a User Follows via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera las cuentas que sigue unx usuarix consultando la **API GraphQL
interna de X** (Following). Requiere una sesion importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

## Usage

``` r
getUserFollowingAPI(username, n_users = 100, dir = NULL, save = FALSE)
```

## Arguments

- username:

  Nombre de usuarix (sin @).

- n_users:

  Numero maximo de usuarixs a recuperar. Por defecto 100.

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con una fila por usuarix (mismas columnas que
getUsersDataAPI).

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
    getUserFollowingAPI("rstatstweet", n_users = 200)
  })
}
# }
```
