pl_fct_collapse_forcats <- function(.f, ..., other_level = NULL, .data) {
  check_installed("forcats", reason = "to use `fct_collapse()`.")
  dots <- lapply(clean_dots(...), polars_expr_to_r)
  other_level <- polars_expr_to_r(other_level)

  # Only the levels matter here, so let forcats work on those and then apply the
  # same recoding to the values.
  old_levels <- get_enum_levels(.f, .data, "fct_collapse")
  new_values <- forcats::fct_collapse(
    factor(old_levels, levels = old_levels),
    !!!dots,
    other_level = other_level
  )
  .f$cast(pl$String)$replace_strict(
    old_levels,
    as.character(new_values),
    return_dtype = pl$Enum(levels(new_values))
  )
}

pl_fct_rev_forcats <- function(f, .data) {
  old_levels <- get_enum_levels(f, .data, "fct_rev")
  f$cast(pl$Enum(rev(old_levels)))
}

# Utils ------------------------------

# Factor levels are only known for the Enum type: Categoricals share a global
# pool of categories, so their levels and the order of those are lost.
get_enum_levels <- function(f, .data, fn_name) {
  dtype <- tryCatch(
    .data$select(f)$collect_schema()[[1]],
    error = function(e) {
      cli_abort(
        c(
          "Can't find the factor levels to use in {.fn {fn_name}}.",
          "i" = "If the variable was created in the same call, create it in a separate {.fn mutate} first."
        ),
        parent = e,
        class = "tidypolars_error"
      )
    }
  )
  if (!inherits(dtype, "polars_dtype_enum")) {
    cli_abort(
      c(
        "{.fn {fn_name}} only works on Polars Enum variables, not on type {.val {format(dtype, abbreviated = TRUE)}}.",
        "i" = "To convert R factors to Enum, use {.code as_polars_df(<data>, factor_as_enum = TRUE)} or {.code as_polars_lf(<data>, factor_as_enum = TRUE)}."
      ),
      class = "tidypolars_error"
    )
  }
  dtype$categories
}
