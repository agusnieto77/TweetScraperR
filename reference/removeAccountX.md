# Eliminar cuentas del pool

Borra las cuentas y sus archivos de sesion.

## Usage

``` r
removeAccountX(accounts)
```

## Arguments

- accounts:

  Nombres de las cuentas a eliminar.

## Value

Invisiblemente, la cantidad de cuentas eliminadas.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    importSessionX(auth_token = "ejemplo", ct0 = "ejemplo", account = "cuenta2")
    removeAccountX("cuenta2")
  })
}
#> Sesión importada en la cuenta "cuenta2" del pool.
```
