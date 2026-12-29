# Install the TweetScraperR Skill for AI Agents

[![\[Experimental\]](https://lifecycle.r-lib.org/articles/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)

Instala una *skill* (formato [Agent Skills](https://agentskills.io)) que
le enseña a un agente de IA a usar TweetScraperR de forma
conversacional: puesta a punto del motor y la sesión, qué función
corresponde a cada pedido, columnas devueltas, recetas de análisis y
solución de errores frecuentes.

Pensada en particular para **Posit Assistant** (el agente nativo de
RStudio y Positron), que la carga automáticamente cuando el pedido trata
de X/Twitter y también la expone como el comando `/tweetscraperr`. Sirve
para cualquier cliente compatible con Agent Skills.

## Usage

``` r
installAgentSkill(path, overwrite = FALSE)
```

## Arguments

- path:

  Carpeta de skills elegida por el usuario. La funcion copia la skill a
  `path/tweetscraperr/`.

- overwrite:

  Lógico. Si `TRUE` reemplaza una instalación previa de la skill (útil
  tras actualizar el paquete). Por defecto `FALSE`.

## Value

Invisiblemente, las rutas de las carpetas de la skill instaladas.

## Details

Indica la carpeta de skills del agente que quieras usar.

La skill queda disponible en la siguiente conversación del agente.

## Examples

``` r
if (requireNamespace("withr", quietly = TRUE)) {
  local({
    destino <- withr::local_tempdir()
    installAgentSkill(path = destino)
    installAgentSkill(path = destino, overwrite = TRUE)
  })
}
#> Skill instalada en /tmp/RtmpEHjiv2/file1b1411290e35/tweetscraperr
#> Skill instalada en /tmp/RtmpEHjiv2/file1b1411290e35/tweetscraperr
```
