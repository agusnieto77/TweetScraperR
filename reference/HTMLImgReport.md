# Generate HTML visualization of analyzed images

\#'
[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Esta función crea una visualización HTML interactiva de imágenes
analizadas, mostrando cada imagen junto con su clasificación,
descripción, palabras clave y banderas de contenido en un diseño
responsivo con un carrusel y miniaturas.

## Usage

``` r
HTMLImgReport(results, output_file)
```

## Arguments

- results:

  Un data frame o tibble que contiene los resultados del análisis de
  imágenes de la función `getTweetsImagesAnalysis`. Debe incluir las
  siguientes columnas:

  - clasificacion: La clasificación de la imagen (character)

  - descripcion: Una descripción detallada de la imagen (character)

  - palabras_clave: Palabras clave que describen la imagen (character)

  - contiene_texto: Indica si la imagen contiene texto (logical)

  - texto_contenido: El texto contenido en la imagen, si lo hay
    (character)

  - contenido_discriminatorio: Indica si hay contenido discriminatorio
    (logical)

  - contenido_violento: Indica si hay contenido violento (logical)

  - contenido_pornografico: Indica si hay contenido pornográfico
    (logical)

  - contenido_inapropiado: Indica si hay contenido inapropiado (logical)

  - img: La ruta o URL de la imagen (character)

- output_file:

  Una cadena de caracteres con el nombre (o la ruta) del archivo HTML de
  salida. Es obligatorio: la funcion no escribe archivos en una
  ubicacion por defecto.

## Value

Invisiblemente, la ruta normalizada del archivo HTML generado. Como
efecto secundario escribe el archivo en `output_file` y muestra un
mensaje de confirmacion.

## Details

La función crea una página HTML responsiva utilizando Bootstrap para el
diseño. Cada imagen se presenta en una tarjeta que incluye la imagen, su
clasificación, descripción, palabras clave y banderas de contenido
potencialmente problemático. El diseño se ajusta automáticamente a
diferentes tamaños de pantalla.

La visualización incluye:

- Un título centrado que menciona la función getTweetsImagesAnalysis

- Un carrusel de tarjetas de imágenes

- Una vista de miniaturas de todas las imágenes

- Banderas de colores para contenido problemático

- Estilos CSS personalizados para mejorar la presentación

## Examples

``` r
resultados <- data.frame(
  clasificacion = "Logotipo", descripcion = "Logo de R",
  palabras_clave = "R, software", contiene_texto = TRUE, texto_contenido = "R",
  contenido_discriminatorio = FALSE, contenido_violento = FALSE,
  contenido_pornografico = FALSE, contenido_inapropiado = FALSE,
  img = file.path(R.home("doc"), "html", "Rlogo.svg")
)
archivo <- tempfile(fileext = ".html")
HTMLImgReport(resultados, output_file = archivo)
#> Visualización HTML generada y guardada en: /tmp/RtmpEHjiv2/file1b146473e7d2.html
unlink(archivo)
```
