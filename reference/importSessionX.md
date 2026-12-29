# Importar una sesion de X/Twitter desde las cookies de tu navegador

La via recomendada para autenticarse es iniciar sesion a mano en tu
navegador habitual y pasarle a esta funcion las cookies `auth_token` y
`ct0` de tu sesion (las encontras en DevTools -\>
Application/Almacenamiento -\> Cookies -\> x.com). Todas las funciones
de recoleccion reutilizan la sesion.

## Usage

``` r
importSessionX(
  auth_token,
  ct0,
  account = "default",
  proxy = NULL,
  cookies = NULL
)
```

## Arguments

- auth_token:

  Valor de la cookie `auth_token` de x.com.

- ct0:

  Valor de la cookie `ct0` de x.com.

- account:

  Nombre local de la cuenta en el pool. Por defecto "default".
  Reimportar con el mismo nombre renueva la sesion y reactiva la cuenta,
  conservando su proxy y estadisticas.

- proxy:

  Proxy opcional de esta cuenta ("http://host:puerto",
  "usuario:clave@host:puerto" o "socks5://host:puerto"). Tiene prioridad
  sobre el proxy global `options(TweetScraperR.proxy = ...)`.

- cookies:

  Alternativa a `auth_token`/`ct0`: el header de cookies
  ("auth_token=...; ct0=...") o el JSON exportado por una extension de
  cookies (p. ej. Cookie-Editor).

## Value

Invisiblemente, el nombre de la cuenta.

## Details

Antes de importar cuentas, elegi una carpeta privada con
`options(TweetScraperR.data_dir = ruta)`. No hay ruta predeterminada.
Para conservar las cuentas, usa la misma carpeta al volver a abrir R.
Para una prueba temporal, usa una subcarpeta de
[`tempdir()`](https://rdrr.io/r/base/tempfile.html).

Importando varias cuentas propias (con distintos `account`) se arma un
**pool** que distribuye la carga de trabajo entre ellas: cada cuenta
respeta los limites de uso que X informa por endpoint (p. ej. 50
busquedas cada 15 minutos) y, cuando una llega a su limite, queda en
pausa hasta que X lo renueve mientras la recoleccion continua con otra
cuenta disponible. Ver
[`accountsX()`](https://agusnieto77.github.io/TweetScraperR/reference/accountsX.md).

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    importSessionX(auth_token = "ejemplo", ct0 = "ejemplo")
    importSessionX(cookies = "auth_token=abc; ct0=def", account = "cuenta2")
    accountsX()
  })
}
#> Sesión importada en la cuenta "default" del pool.
#> Sesión importada en la cuenta "cuenta2" del pool.
#> # A tibble: 2 × 9
#>   cuenta  usuario_x activa pausas requests requests_por_endpoint
#>   <chr>   <chr>     <lgl>  <chr>     <int> <chr>                
#> 1 cuenta2 NA        TRUE   NA            0 NA                   
#> 2 default NA        TRUE   NA            0 NA                   
#> # ℹ 3 more variables: ultimo_uso <dttm>, proxy <chr>, error <chr>
```
