# Extracts Relevant Information from Locally Stored Tweets

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Esta función procesa un conjunto de tweets almacenados localmente y
extrae información relevante de cada uno. Puede manejar tanto un
dataframe como una lista que contenga el HTML de los tweets, sus URLs
correspondientes y las fechas de captura.

## Usage

``` r
extractTweetsData(data)
```

## Arguments

- data:

  Un dataframe o una lista que contiene tres elementos: 'art_html' (el
  contenido HTML de los tweets), 'url' (las URLs de los tweets) y
  'fecha_captura' (la fecha y hora de captura de cada tweet).

## Value

Un tibble con las siguientes columnas:

- fecha: La fecha y hora del tweet.

- username: El nombre de usuario del autor del tweet.

- texto: El texto principal del tweet.

- tweet_citado: El texto del tweet citado, si existe.

- user_citado: El nombre de usuario del autor del tweet citado, si
  existe.

- emoticones: Una lista de emoticones utilizados en el tweet.

- links_img_user: El enlace a la imagen de perfil del usuario.

- links_img_post: Una lista de enlaces a las imágenes incluidas en el
  tweet.

- links_youtube: Una lista de enlaces a videos de YouTube mencionados en
  el tweet.

- respuestas: El número de respuestas al tweet.

- reposteos: El número de reposteos del tweet.

- megustas: El número de "me gusta" del tweet.

- metricas: Información adicional sobre las métricas del tweet.

- urls: Una lista de URLs mencionadas en el tweet.

- hilo: Indica si el tweet es parte de un hilo (basado en el número de
  respuestas).

- url: La URL original del tweet.

- fecha_captura: La fecha y hora en que se capturó la información del
  tweet (heredada de los datos de entrada).

## Details

La función utiliza expresiones XPath y selectores CSS para extraer
información específica de cada tweet. Procesa cada tweet individualmente
y maneja posibles errores, permitiendo continuar con el procesamiento
incluso si algunos tweets fallan. La función ahora puede manejar tanto
URLs de Twitter como de X.com. Se han añadido nuevas extracciones, como
enlaces a videos de YouTube y se ha mejorado la extracción de
emoticones.

## Examples

``` r
tweets <- data.frame(
  art_html = paste0(
    '<article><time datetime="2023-01-01T10:00:00Z"></time>',
    '<div data-testid="tweetText">Hola, mundo</div></article>'
  ),
  url = "https://x.com/ejemplo/status/123",
  fecha_captura = "2023-01-01 12:00:00"
)
datos <- extractTweetsData(tweets)
datos[, c("username", "texto")]
#> # A tibble: 1 × 2
#>   username texto      
#>   <chr>    <chr>      
#> 1 ejemplo  Hola, mundo
extractTweetsData(as.list(tweets))
#> # A tibble: 1 × 18
#>   fecha               username texto       tweet_citado user_citado emoticones
#>   <dttm>              <chr>    <chr>       <chr>        <chr>       <list>    
#> 1 2023-01-01 10:00:00 ejemplo  Hola, mundo NA           NA          <chr [0]> 
#> # ℹ 12 more variables: links_img_user <chr>, links_img_post <list>,
#> #   links_externos <list>, respuestas <int>, reposteos <int>, megustas <dbl>,
#> #   reproducciones <dbl>, metricas <chr>, urls <list>, hilo <int>, url <chr>,
#> #   fecha_captura <chr>
```
