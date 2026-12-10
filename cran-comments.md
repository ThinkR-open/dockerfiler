## R CMD check results

```
0 errors | 0 warnings | 0 notes
```

## Test environments

* local macOS 15.6.1 (arm64), R 4.5.1: `R CMD check --as-cran`.
* GitHub Actions (R-CMD-check workflow):
  * macos-latest (release)
  * windows-latest (release)
  * ubuntu-latest (release, devel, oldrel-1)

## Changes since 1.0.0

Patch release: two bug fixes in `dock_from_desc()`, detailed in
`NEWS.md`. Version 1.0.1 was only published on GitHub.

* 1.0.1: `dock_from_desc(sysreqs = TRUE)` no longer fails when the
  `DESCRIPTION` depends on a package that is not on CRAN but listed in
  `Remotes`.
* 1.0.2: a dependency listed in `Remotes` is now installed from its
  remote in the generated Dockerfile, instead of
  `remotes::install_version(..., version = NA)`, which failed at
  `docker build`.

No exported function was added or removed, and no signature changed.

## Reverse dependencies

Three CRAN packages depend on `{dockerfiler}`.

* `{golem}` 1.0.1 and `{shiny2docker}` 0.0.4: `R CMD check --no-manual
  --ignore-vignettes` against this version gives 0 errors | 0 warnings
  | 0 notes for both.
* `{AbSolution}`: not checked, 19 of its dependencies are not installed
  on the local host (Bioconductor packages among them). Its only use of
  `{dockerfiler}` is `importFrom(dockerfiler, dock_from_desc)`; that
  function is still exported with the same signature.
