# Get a User's Profile Data via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera los datos de perfil de unx o varixs usuarixs consultando la
**API GraphQL interna de X** (UserByScreenName). Requiere una sesion
importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

## Usage

``` r
getUsersDataAPI(usernames, dir = NULL, save = FALSE)
```

## Arguments

- usernames:

  Vector de nombres de usuarix (sin @).

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con una fila por usuarix y columnas user, nombre, user_id,
descripcion, seguidores, siguiendo, tweets, favoritos, verificado,
ubicacion, sitio_web, imagen_perfil, banner, fecha_creacion, url,
tweets_media, protegida y tipo_verificacion.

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
    getUsersDataAPI(c("NASA", "rstatstweet"))
  })
}
# }
```
