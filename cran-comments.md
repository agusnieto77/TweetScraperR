## TweetScraperR 0.9.1 resubmission

Thank you, Leonie, for reviewing TweetScraperR 0.9.0. This revision addresses
the four points in your review.

* DESCRIPTION cites the source of the account pool design as
  vladkens (2023) <https://github.com/vladkens/twscrape>.
* All 36 former \dontrun blocks have been revised. Local examples run with
  sample data. The console assistant uses interactive(). Examples requiring
  external software, credentials or network access use \donttest and explicit
  opt-in checks.
* The Playwright progress indicator now uses message() for both drawing
  and clearing the line. suppressMessages() works even with progress enabled.
* The account pool requires the user to choose TweetScraperR.data_dir.
  Inspecting an empty pool no longer creates a folder or a SQLite file.
  Account examples and tests use isolated temporary directories. The
  examples restore the previous settings and do not modify existing accounts.

## Checks

The source archive was built with R 4.6.2. Both checks on Debian 13 x86_64
returned 0 errors, 0 warnings and 1 NOTE (New submission).

* R-devel (2026-12-28 r91183), R CMD check --as-cran
* R 4.6.2, R CMD check --as-cran --run-donttest

The full offline test suite passed with 415 expectations, including three
tests using a local Node.js stub that are skipped in CRAN mode.

## External dependencies

The package does not install or update external software. To collect data,
users install Node.js, Playwright and Chromium separately and configure
TweetScraperR.engine_dir. The vignette uses unevaluated code. The tests
do not contact X or OpenAI.
