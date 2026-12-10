#' Get system requirements
#'
#' This function retrieves information about the
#' system requirements using the `pak::pkg_sysreqs()`.
#'
#' `dock_from_desc()` does not use it: it computes the system
#' requirements from the whole `DESCRIPTION`, `Remotes` included.
#' `get_sysreqs()` only resolves packages available from the configured
#' repositories (CRAN); for a package on GitHub or a local one, call
#' `pak::pkg_sysreqs()` with a `<user>/<repo>` or `local::<path>`
#' reference.
#'
#' @param packages character vector. Names of packages available from
#'   the configured repositories (CRAN).
#' @param batch_n Unused, kept for backward compatibility.
#' @param quiet Unused, kept for backward compatibility.
#'
#' @importFrom utils download.file
#' @importFrom jsonlite fromJSON
#' @importFrom remotes package_deps
#'
#' @export
#'
#' @return A vector of system requirements.
#'
#' @examples
#' \dontrun{
#' get_sysreqs("glue")
#' get_sysreqs(c("curl", "xml2"))
#' }
get_sysreqs <- function(
  packages,
  quiet = TRUE,
  batch_n = 30
) {
  all_deps <- sort(
    unique(
      c(
        packages,
        unlist(
          remotes::package_deps(packages)$package
        )
      )
    )
  )
  raw_output <- pak::pkg_sysreqs(pkg = all_deps, sysreqs_platform = "debian")
  out <- unlist(raw_output$packages$system_packages)
  sort(unique(out[!is.na(out)]))
}

