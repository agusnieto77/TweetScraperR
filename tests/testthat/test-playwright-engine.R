# Bridge R <-> motor Node: .pw_call con un motor stub --------

# Motor falso: devuelve por stdout los parametros recibidos, escribe un log
# humano y un evento de progreso por stderr, y sale con `exit` (o se cuelga
# `sleepMs` milisegundos para probar el timeout).
stub_engine <- function() {
  d <- withr::local_tempdir("stub-engine-", .local_envir = parent.frame())
  writeLines(c(
    "let d = '';",
    "process.stdin.on('data', (c) => (d += c));",
    "process.stdin.on('end', () => {",
    "  const p = JSON.parse(d);",
    "  process.stderr.write('[stub] log humano\\n');",
    "  process.stderr.write('@@TSR ' + JSON.stringify({ stage: 'data', tweets: 1 }) + '\\n');",
    "  const done = () => {",
    "    process.stdout.write(JSON.stringify({ ok: true, cmd: process.argv[2], echo: p }));",
    "    process.exitCode = p.exit || 0;",
    "  };",
    "  if (p.sleepMs) setTimeout(done, p.sleepMs); else done();",
    "});"
  ), file.path(d, "tsr-engine.js"))
  d
}

test_that(".pw_call pasa los parametros por stdin y separa logs de eventos de progreso", {
  skip_on_cran()
  skip_if(Sys.which("node") == "", "Node.js no disponible")
  d <- stub_engine()
  local_mocked_bindings(.pw_engine_dir = function() d)

  res <- .pw_call("harvest", list(q = "#RStats \u00f1and\u00fa \U0001F680", n = 3L), timeout = 30, simplify = FALSE)

  expect_true(res$ok)
  expect_identical(res$cmd, "harvest")
  expect_identical(res$echo$q, "#RStats \u00f1and\u00fa \U0001F680")
  expect_identical(res$echo$n, 3L)
  expect_identical(res$.stderr, "[stub] log humano")
  expect_identical(res$.exit, 0L)
})

test_that(".pw_call propaga el codigo de salida del motor", {
  skip_on_cran()
  skip_if(Sys.which("node") == "", "Node.js no disponible")
  d <- stub_engine()
  local_mocked_bindings(.pw_engine_dir = function() d)

  res <- .pw_call("doctor", list(exit = 3L), timeout = 30)

  expect_identical(res$.exit, 3L)
})

test_that(".pw_call corta por timeout con exit 124 y error informativo", {
  skip_on_cran()
  skip_if(Sys.which("node") == "", "Node.js no disponible")
  d <- stub_engine()
  local_mocked_bindings(.pw_engine_dir = function() d)

  t0 <- Sys.time()
  res <- .pw_call("harvest", list(sleepMs = 20000L), timeout = 1)

  expect_lt(as.numeric(difftime(Sys.time(), t0, units = "secs")), 10)
  expect_false(res$ok)
  expect_identical(res$.exit, 124L)
  expect_match(res$error, "exit 124")
})

test_that("un motor ausente o desactualizado se rechaza sin modificarlo", {
  d <- withr::local_tempfile()
  withr::local_options(list(TweetScraperR.engine_dir = d))
  expect_error(checkPlaywrightEngine(), "engine_dir")
  expect_false(dir.exists(d))
  dir.create(file.path(d, "node_modules"), recursive = TRUE)
  js <- file.path(d, "tsr-engine.js")
  writeLines("viejo", js)
  expect_error(checkPlaywrightEngine(), "desactualizado")
  expect_identical(readLines(js), "viejo")
  expect_false(file.exists(file.path(d, "package.json")))
})

test_that("el progreso usa mensajes suprimibles para dibujar y borrar", {
  withr::local_options(cli.width = 80L)
  ui <- .pw_progress(enabled = TRUE)
  expect_message(ui$draw(), "Iniciando navegador")
  expect_silent(suppressMessages(ui$clear()))
  expect_silent(suppressMessages(ui$draw()))
  expect_message(ui$clear(), "\r")
})
