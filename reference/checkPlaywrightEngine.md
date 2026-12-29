# Comprobar que el motor Node/Playwright esta instalado y operativo

Ejecuta el comando `doctor` del motor y devuelve la informacion de
versiones.

## Usage

``` r
checkPlaywrightEngine()
```

## Value

Invisiblemente, una lista con `ok`, version de Playwright, version de
Node y ruta de Chromium. Lanza un error si el motor no responde.

## Details

El paquete no instala ni actualiza software. Con Node.js (\>= 18) y npm
disponibles, localiza los archivos del motor con
`system.file("node", package = "TweetScraperR")`. Copia `package.json` y
`tsr-engine.js` a un directorio propio, fuera del paquete. Desde una
terminal en ese directorio, ejecuta `npm install` (incluye Chromium). En
R, configura `options(TweetScraperR.engine_dir = ruta_del_motor)`. Si el
paquete indica que el motor esta desactualizado, repite estos pasos.
Para mostrar el progreso interactivo usa
`options(TweetScraperR.progress = TRUE)`.

## Examples

``` r
# \donttest{
# Requiere el motor ya instalado.
if (Sys.getenv("TWEETSCRAPERR_EXAMPLES") == "true") {
  checkPlaywrightEngine()
}
# }
```
