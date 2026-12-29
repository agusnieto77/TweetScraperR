# Asignar, cambiar o quitar el proxy de cuentas del pool

Cambia el proxy de cuentas ya cargadas sin tocar su sesion (no hace
falta volver a pegar las cookies). Conviene que cada cuenta salga
siempre por la misma IP: usa proxies "sticky" (IP fija), no rotativos.

## Usage

``` r
setProxyX(accounts, proxy, validate = TRUE)
```

## Arguments

- accounts:

  Nombres de las cuentas.

- proxy:

  Direccion del proxy: "http://usuario:clave@host:puerto",
  "usuario:clave@host:puerto" o "socks5://host:puerto". Chromium no
  admite SOCKS5 con usuario y clave: para proxies autenticados usa la
  direccion HTTP del proveedor. NULL (o "") quita el proxy y la cuenta
  pasa a usar el global (`options(TweetScraperR.proxy = ...)`) o tu
  conexion directa.

- validate:

  Logico. Si TRUE (por defecto) valida cada cuenta a traves del proxy
  nuevo con
  [`checkAccountsX()`](https://agusnieto77.github.io/TweetScraperR/reference/checkAccountsX.md),
  lo que confirma que el proxy anda.

## Value

Invisiblemente, el resultado de
[`checkAccountsX()`](https://agusnieto77.github.io/TweetScraperR/reference/checkAccountsX.md)
si `validate` es TRUE, o los nombres de las cuentas si no.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    importSessionX(auth_token = "ejemplo", ct0 = "ejemplo", account = "cuenta2")
    setProxyX("cuenta2", "http://proxy.example.org:8080", validate = FALSE)
    setProxyX("cuenta2", NULL, validate = FALSE)
  })
}
#> Sesión importada en la cuenta "cuenta2" del pool.
#> Proxy asignado a "cuenta2".
#> Proxy quitado de "cuenta2".
```
