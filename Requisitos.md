# NA

## Requisitos para usar **TweetScraperR**

### Conocimientos previos:

- Tener un conocimiento básico de **R**.

### Software necesario:

- **Instalación de R**: Asegúrate de tener R instalado en tu ordenador.
- **RStudio** (opcional): Instala RStudio para facilitar el desarrollo
  en R.
- **Node.js (\>= 18) y npm**. Seguí las [instrucciones para instalar el
  motor](https://agusnieto77.github.io/TweetScraperR/README.html#instalaci%C3%B3n-del-motor)
  en una carpeta propia, fuera de la biblioteca de R. También podés
  consultar
  [`?checkPlaywrightEngine`](https://agusnieto77.github.io/TweetScraperR/reference/checkPlaywrightEngine.md).
- **Chrome o Chromium**: Navegador basado en Chromium requerido por el
  motor de Playwright. **No** necesitas instalar Java ni chromedriver.

### Librerías de R:

Asegúrate de tener instaladas las siguientes librerías en R:

- `tidyverse`

- `rvest` (versión mínima 1.0.4, solo para procesar datos HTML ya
  guardados con
  [`extractTweetsData()`](https://agusnieto77.github.io/TweetScraperR/reference/extractTweetsData.md))

- `devtools`

- `quanteda`

- `wordcloud2`

- `httr`

- `TweetScraperR`

### Cuenta en X/Twitter:

- Tener una cuenta activa en **X/Twitter** es necesario para acceder a
  los tweets y usuarixs mediante las funciones de scraping.

------------------------------------------------------------------------

## Visión general de **TweetScraperR**

El paquete permite recolectar y analizar en **R** tweets, usuarixs y
metadatos de **X/Twitter**. Desde la versión 0.5.0 consulta la **API
GraphQL interna de X** mediante un motor propio de **Node.js +
Playwright + stealth**.

En cada sesión de R, indicá la carpeta del motor con
`TweetScraperR.engine_dir` y una carpeta privada para las cuentas con
`TweetScraperR.data_dir` mediante
[`options()`](https://rdrr.io/r/base/options.html). Ejecutá
[`checkPlaywrightEngine()`](https://agusnieto77.github.io/TweetScraperR/reference/checkPlaywrightEngine.md)
para verificar la configuración e importá la sesión con
[`importSessionX()`](https://agusnieto77.github.io/TweetScraperR/reference/importSessionX.md).

### Instalación

Desde R-universe (binarios ya compilados para Windows, macOS y Linux):

``` r

install.packages("TweetScraperR", repos = c("https://agusnieto77.r-universe.dev", "https://cloud.r-project.org"))
```

O la versión de desarrollo desde GitHub:

``` r

# install.packages("pak")
pak::pak("agusnieto77/TweetScraperR")
```

### Funcionalidades principales

El paquete incluye funciones para:

- Extraer tweets históricos y en tiempo real.
- Recuperar timelines y buscar por hashtags.
- Obtener datos completos de usuarixs.

El paquete se encuentra en un estado activo de desarrollo (esto
significa que no todas sus funciones son totalmente estables), con una
licencia MIT que garantiza su uso libre y abierto.
