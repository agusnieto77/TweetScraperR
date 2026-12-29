# Agregar varias cuentas al pool de una vez

Agregar varias cuentas al pool de una vez

## Usage

``` r
addAccountsX(accounts)
```

## Arguments

- accounts:

  Un data frame, o la ruta a un CSV, con las columnas `account`,
  `auth_token` y `ct0`, y opcionalmente `proxy`. El separador del CSV
  (`,`, `;` o tabulador) se detecta solo, asi que sirven los CSV
  guardados por Excel en configuracion regional en espanol.

## Value

Invisiblemente, los nombres de las cuentas agregadas.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    withr::local_options(TweetScraperR.data_dir = withr::local_tempdir())
    cuentas <- data.frame(account = c("a", "b"), auth_token = c("abc", "def"),
                          ct0 = c("123", "456"))
    addAccountsX(cuentas)
    accountsX()
  })
}
#> Sesión importada en la cuenta "a" del pool.
#> Sesión importada en la cuenta "b" del pool.
#> # A tibble: 2 × 9
#>   cuenta usuario_x activa pausas requests requests_por_endpoint
#>   <chr>  <chr>     <lgl>  <chr>     <int> <chr>                
#> 1 a      NA        TRUE   NA            0 NA                   
#> 2 b      NA        TRUE   NA            0 NA                   
#> # ℹ 3 more variables: ultimo_uso <dttm>, proxy <chr>, error <chr>
```
