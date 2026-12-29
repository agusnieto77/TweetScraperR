# Get the "About this account" Data of Users via the X API (experimental)

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Recupera la ficha "Acerca de esta cuenta" de unx o varixs usuarixs
consultando la **API GraphQL interna de X** (AboutAccountQuery): el pais
desde el que opera la cuenta, cuantas veces cambio de nombre de usuarix,
desde cuando esta verificada, etc. Util para estudiar redes de cuentas
coordinadas o de origen extranjero. Requiere una sesion importada con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).
X no publica todos los campos para todas las cuentas; los ausentes
quedan en NA.

## Usage

``` r
getUsersAboutAPI(usernames, dir = NULL, save = FALSE)
```

## Arguments

- usernames:

  Vector de nombres de usuarix (acepta "NASA", "@NASA" o la URL
  completa).

- dir:

  Directorio de destino del RDS. Obligatorio para guardar.

- save:

  Logico. Si TRUE guarda el resultado en un RDS dentro de `dir`. Por
  defecto FALSE: no se escribe ningun archivo.

## Value

Un tibble con una fila por usuarix y columnas user, nombre, user_id,
pais_cuenta, ubicacion_precisa, cambios_usuario, ultimo_cambio_usuario,
afiliada_a, origen_cuenta, identidad_verificada, verificada_desde,
fecha_creacion y url.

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
    getUsersAboutAPI(c("NASA", "rstatstweet"))
  })
}
# }
```
