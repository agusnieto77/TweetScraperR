# Estado del pool de cuentas de X

Lista las cuentas importadas con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md),
si estan activas, en pausa (y hasta cuando) por endpoint, y cuantas
respuestas aportaron. Primero configura `TweetScraperR.data_dir` como en
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).
Consultar un pool vacio no crea una base de datos en disco.

## Usage

``` r
accountsX()
```

## Value

Un tibble con una fila por cuenta y columnas: cuenta, usuario_x
(@usuario real, lo completa
[`checkAccountsX()`](https://agusnieto77.github.io/TweetScraperR/reference/checkAccountsX.md)),
activa, pausas (endpoints en pausa y hora en que se liberan), requests
(total de respuestas obtenidas), requests_por_endpoint, ultimo_uso,
proxy, error.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    accountsX()
  })
}
#> # A tibble: 0 × 9
#> # ℹ 9 variables: cuenta <chr>, usuario_x <chr>, activa <lgl>, pausas <chr>,
#> #   requests <int>, requests_por_endpoint <chr>, ultimo_uso <dttm>,
#> #   proxy <chr>, error <chr>
```
