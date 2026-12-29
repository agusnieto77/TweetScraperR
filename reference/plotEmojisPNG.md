# Create Bar Chart of EmoticonsPNG in Tweets

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Esta función toma un dataframe de tweets y crea un gráfico de barras
mostrando la frecuencia de los emoticones en colores utilizados en los
tweets.

## Usage

``` r
plotEmojisPNG(df, top_n = 10, fill = "skyblue", color = "grey30")
```

## Arguments

- df:

  Un dataframe que contiene una columna 'emoticones' con listas de
  emoticones.

- top_n:

  Número de emoticones más frecuentes a mostrar (por defecto 10).

- fill:

  Color de las barras en el gráfico (por defecto "skyblue").

- color:

  Color de los bordes de las barras en el gráfico (por defecto
  "grey30").

## Value

Un objeto ggplot con el gráfico de barras.

## Examples

``` r
df <- tibble::tibble(emoticones = list(
  c("\U0001F60A", "\U0001F602", "\U0001F602"),
  c("\U0001F60A", "\U0001F60D"),
  character(0)
))
if (requireNamespace("ggimage", quietly = TRUE)) {
  # Las imágenes se descargan al mostrar el gráfico.
  grafico <- plotEmojisPNG(df)
  grafico$data
}
#> # A tibble: 3 × 3
#>   emoji     n emoji_url                                     
#>   <chr> <int> <chr>                                         
#> 1 😂        2 https://abs.twimg.com/emoji/v2/72x72/1f602.png
#> 2 😊        2 https://abs.twimg.com/emoji/v2/72x72/1f60a.png
#> 3 😍        1 https://abs.twimg.com/emoji/v2/72x72/1f60d.png
```
