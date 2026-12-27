#' Remove or keep only duplicated rows in a Data/LazyFrame
#'
#' By default, duplicates are looked for in all variables. It is possible to
#' specify a subset of variables where duplicates should be looked for. It is
#' also possible to keep either the first occurrence, the last occurrence or
#' remove all duplicates.
#'
#' @inheritParams fill.polars_data_frame
#' @param .keep_all If TRUE, keep all variables in .data after duplicated rows are removed.
#' @param keep Either "first" (keep the first occurrence of the duplicated row),
#'  "last" (last occurrence) or "none" (remove all ofccurences of duplicated
#'  rows).
#' @param maintain_order Maintain row order. This is the default but it can
#'  slow down the process with large datasets and it prevents the use of
#'  streaming.
#'
#' @export
#' @examplesIf require("dplyr", quietly = TRUE) && require("tidyr", quietly = TRUE)
#' pl_test <- polars::pl$DataFrame(
#'   iso_o = c(rep(c("AA", "AB"), each = 2), "AC", "DC"),
#'   iso_d = rep(c("BA", "BB", "BC"), each = 2),
#'   value = c(2, 2, 3, 4, 5, 6)
#' )
#'
#' distinct(pl_test)
#' distinct(pl_test, iso_o)
#'
#' duplicated_rows(pl_test)
#' duplicated_rows(pl_test, iso_o, iso_d)

distinct.polars_data_frame <- function(
  .data,
  ...,
  .keep_all = FALSE,
  keep = "first",
  maintain_order = TRUE
) {
  .data <- tag_frame(.data, substitute(.data))
  grps <- attributes(.data)$pl_grps
  mo <- attributes(.data)$maintain_grp_order %||% FALSE

  vars <- tidyselect_dots(.data, ...)
  if (length(vars) == 0) {
    vars <- names(.data)
  } else {
    vars <- unique(c(grps, vars))
  }
  if (!.keep_all) {
    .data <- .data$select(!!!vars)
  }
  out <- .data$unique(
    !!!vars,
    keep = keep,
    maintain_order = maintain_order
  )
  if (length(grps) > 0) {
    out <- group_by(out, all_of(grps), maintain_order = mo)
  }
  add_tidypolars_class(out)
}

#' @rdname distinct.polars_data_frame
#' @export
distinct.polars_lazy_frame <- distinct.polars_data_frame

#' @rdname distinct.polars_data_frame
#' @export

duplicated_rows <- function(.data, ...) {
  .data <- tag_frame(.data, substitute(.data))
  grps <- attributes(.data)$pl_grps
  mo <- attributes(.data)$maintain_grp_order %||% FALSE

  vars <- tidyselect_dots(.data, ...)
  if (length(vars) == 0) {
    vars <- names(.data)
  } else {
    vars <- unique(c(grps, vars))
  }
  out <- .data$filter(pl$struct(vars)$is_duplicated())
  if (length(grps) > 0) {
    out <- group_by(out, all_of(grps), maintain_order = mo)
  }
  add_tidypolars_class(out)
}
