# Get system requirements

This function retrieves information about the system requirements using
the
[`pak::pkg_sysreqs()`](https://pak.r-lib.org/reference/pkg_sysreqs.html).

## Usage

``` r
get_sysreqs(packages, quiet = TRUE, batch_n = 30)
```

## Arguments

- packages:

  character vector. Names of packages available from the configured
  repositories (CRAN).

- quiet:

  Unused, kept for backward compatibility.

- batch_n:

  Unused, kept for backward compatibility.

## Value

A vector of system requirements.

## Details

[`dock_from_desc()`](https://github.com/ThinkR-open/dockerfiler/reference/dockerfiles.md)
does not use it: it computes the system requirements from the whole
`DESCRIPTION`, `Remotes` included. `get_sysreqs()` only resolves
packages available from the configured repositories (CRAN); for a
package on GitHub or a local one, call
[`pak::pkg_sysreqs()`](https://pak.r-lib.org/reference/pkg_sysreqs.html)
with a `<user>/<repo>` or `local::<path>` reference.

## Examples

``` r
if (FALSE) { # \dontrun{
get_sysreqs("glue")
get_sysreqs(c("curl", "xml2"))
} # }
```
