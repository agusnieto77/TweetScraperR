# Quitar las pausas de rate-limit de todas las cuentas

Util si una recoleccion se corto a la fuerza (Ctrl+C, error) y dejo
cuentas tomadas o pausas desactualizadas.

## Usage

``` r
resetLocksX()
```

## Value

Invisiblemente, la cantidad de cuentas afectadas.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    importSessionX(auth_token = "ejemplo", ct0 = "ejemplo", account = "cuenta2")
    resetLocksX()
  })
}
#> Sesión importada en la cuenta "cuenta2" del pool.
```
