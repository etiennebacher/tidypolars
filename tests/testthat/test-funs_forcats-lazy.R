### [GENERATED AUTOMATICALLY] Update test-funs_forcats.R instead.

Sys.setenv('TIDYPOLARS_TEST' = TRUE)

skip_if_not_installed("forcats")

test_that("fct_rev() works", {
  test_df <- tibble(
    x = factor(c("a", "c", NA, "a"), levels = c("b", "a", "c")),
    y = 1:4
  )
  test_pl <- as_polars_lf(test_df, factor_as_enum = TRUE)

  expect_is_tidypolars(mutate(test_pl, x = forcats::fct_rev(x)))
  expect_equal_lazy(
    mutate(test_pl, x = forcats::fct_rev(x)),
    mutate(test_df, x = forcats::fct_rev(x))
  )
  expect_equal_lazy(
    mutate(test_pl, z = forcats::fct_rev(x), .by = y),
    mutate(test_df, z = forcats::fct_rev(x), .by = y)
  )
  expect_equal_lazy(
    arrange(test_pl, forcats::fct_rev(x), y),
    arrange(test_df, forcats::fct_rev(x), y)
  )
})

test_that("fct_collapse() works", {
  test_df <- tibble(
    x = factor(c("a", "c", NA, "d", "a"), levels = c("d", "b", "a", "c"))
  )
  test_pl <- as_polars_lf(test_df, factor_as_enum = TRUE)

  # Unlisted levels are kept
  expect_equal_lazy(
    mutate(test_pl, x = forcats::fct_collapse(x, new = c("a", "b"))),
    mutate(test_df, x = forcats::fct_collapse(x, new = c("a", "b")))
  )
  expect_equal_lazy(
    mutate(test_pl, x = forcats::fct_collapse(x, new = c("a", "b"), foo = "d")),
    mutate(test_df, x = forcats::fct_collapse(x, new = c("a", "b"), foo = "d"))
  )
  expect_equal_lazy(
    mutate(
      test_pl,
      x = forcats::fct_collapse(x, new = c("a", "b"), other_level = "other")
    ),
    mutate(
      test_df,
      x = forcats::fct_collapse(x, new = c("a", "b"), other_level = "other")
    )
  )
  # External objects
  lev <- c("a", "b")
  oth <- "other"
  expect_equal_lazy(
    mutate(test_pl, x = forcats::fct_collapse(x, new = lev, other_level = oth)),
    mutate(test_df, x = forcats::fct_collapse(x, new = lev, other_level = oth))
  )
  # Nested calls
  expect_equal_lazy(
    mutate(
      test_pl,
      x = forcats::fct_rev(forcats::fct_collapse(x, new = c("a", "b")))
    ),
    mutate(
      test_df,
      x = forcats::fct_rev(forcats::fct_collapse(x, new = c("a", "b")))
    )
  )
  expect_warning(
    mutate(test_pl, x = forcats::fct_collapse(x, new = "unknown")),
    "Unknown levels"
  )
})

test_that("forcats functions error if input isn't an Enum", {
  test_df <- tibble(x = factor("a"), chr = "a")
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(mutate(test_pl, x = forcats::fct_rev(x)), error = TRUE)
  expect_snapshot_lazy(
    mutate(test_pl, x = forcats::fct_collapse(x, b = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, chr = forcats::fct_rev(chr)),
    error = TRUE
  )
})

test_that("forcats functions error on variables created in the same call", {
  test_pl <- as_polars_lf(tibble(x = factor("a")), factor_as_enum = TRUE)
  expect_snapshot_lazy(
    mutate(test_pl, y = x, z = forcats::fct_rev(y)),
    error = TRUE
  )
})

Sys.setenv('TIDYPOLARS_TEST' = FALSE)
