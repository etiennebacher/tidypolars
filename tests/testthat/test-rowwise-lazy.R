### [GENERATED AUTOMATICALLY] Update test-rowwise.R instead.

Sys.setenv('TIDYPOLARS_TEST' = TRUE)

test_that("basic behavior with statistical functions works", {
  test_df <- tibble(x = c(2, 2), y = c(2, 3), z = c(5, NA)) |>
    rowwise()
  test_pl <- as_polars_lf(test_df) |>
    rowwise()

  expect_is_tidypolars(test_pl)

  expect_equal_lazy(
    test_pl |>
      mutate(
        mean = mean(c(x, y, z)),
        trimmed_mean = mean(c(x, y, z, 10, 100), 0.2),
        sum = sum(c(x, y, z)),
        median = median(c(x, y, z)),
        min = min(c(x, y, z)),
        max = max(c(x, y, z)),
        sd = sd(c(x, y, z)),
        mean2 = mean(c(x, y, z), na.rm = TRUE),
        trimmed_mean2 = mean(c(x, y, z, 10, 100), 0.2, TRUE),
        sum2 = sum(c(x, y, z), na.rm = TRUE),
        median2 = median(c(x, y, z), na.rm = TRUE),
        min2 = min(c(x, y, z), na.rm = TRUE),
        max2 = max(c(x, y, z), na.rm = TRUE),
        sd2 = sd(c(x, y, z), na.rm = TRUE),
        sum_args = sum(x, y, 1, na.rm = TRUE),
        min_args = min(x, y, 0, na.rm = TRUE),
        max_args = max(x, y, 10, na.rm = TRUE),
        sd_values = sd(c(x, y, 10), na.rm = TRUE)
      ),
    test_df |>
      mutate(
        mean = mean(c(x, y, z)),
        trimmed_mean = mean(c(x, y, z, 10, 100), 0.2),
        sum = sum(c(x, y, z)),
        median = median(c(x, y, z)),
        min = min(c(x, y, z)),
        max = max(c(x, y, z)),
        sd = sd(c(x, y, z)),
        mean2 = mean(c(x, y, z), na.rm = TRUE),
        trimmed_mean2 = mean(c(x, y, z, 10, 100), 0.2, TRUE),
        sum2 = sum(c(x, y, z), na.rm = TRUE),
        median2 = median(c(x, y, z), na.rm = TRUE),
        min2 = min(c(x, y, z), na.rm = TRUE),
        max2 = max(c(x, y, z), na.rm = TRUE),
        sd2 = sd(c(x, y, z), na.rm = TRUE),
        sum_args = sum(x, y, 1, na.rm = TRUE),
        min_args = min(x, y, 0, na.rm = TRUE),
        max_args = max(x, y, 10, na.rm = TRUE),
        sd_values = sd(c(x, y, 10), na.rm = TRUE)
      ),
    ignore_attr = TRUE
  )
})

test_that("vector literals are used in full in each row", {
  test_df <- tibble(x = c(1L, 5L, 2L)) |>
    rowwise()
  test_pl <- as_polars_lf(test_df) |>
    rowwise()
  lower <- 1L
  upper <- 4L

  # as_tibble() doesn't restore the rowwise class of tidypolars output, so
  # compare with an ungrouped tibble.
  expect_equal_lazy(
    test_pl |>
      mutate(
        sum_x = sum(x, 1:3),
        max_x = max(x, 1:3),
        min_x = min(x, 0:2),
        sum_na = sum(x, c(1L, NA)),
        sum_na_rm = sum(x, c(1L, NA), na.rm = TRUE),
        sum_lit = sum(1:3),
        max_obj = max(lower, upper)
      ) |>
      ungroup(),
    test_df |>
      mutate(
        sum_x = sum(x, 1:3),
        max_x = max(x, 1:3),
        min_x = min(x, 0:2),
        sum_na = sum(x, c(1L, NA)),
        sum_na_rm = sum(x, c(1L, NA), na.rm = TRUE),
        sum_lit = sum(1:3),
        max_obj = max(lower, upper)
      ) |>
      ungroup()
  )
})

test_that("basic behavior with all() and any() works", {
  # Note: the default behavior with only NA is different between R (and therefore
  # dplyr) and polars:
  # - Polars all() returns TRUE if only NA, R returns NA (unless na.rm = TRUE)
  # - Polars any() returns FALSE if only NA, R returns NA (unless na.rm = TRUE)
  # Therefore the tests below compare only non-NA rows and use hardcoded values
  # for the NA-only rows.

  test_df <- tibble(
    x = c(TRUE, TRUE),
    y = c(TRUE, FALSE),
    z = c(TRUE, NA)
  ) |>
    rowwise()
  test_pl <- as_polars_lf(test_df) |>
    rowwise()

  expect_equal_lazy(
    test_pl |> mutate(m = all(c(x, y, z))),
    test_df |> mutate(m = all(c(x, y, z))),
    ignore_attr = TRUE
  )

  expect_equal_lazy(
    test_pl |> mutate(m = all(c(x, y, !z))),
    test_df |> mutate(m = all(c(x, y, !z))),
    ignore_attr = TRUE
  )

  expect_equal_lazy(
    test_pl |> mutate(m = any(c(x, y, z))),
    test_df |> mutate(m = any(c(x, y, z))),
    ignore_attr = TRUE
  )

  expect_equal_lazy(
    test_pl |> mutate(m = any(c(x, y, !z))),
    test_df |> mutate(m = any(c(x, y, !z))),
    ignore_attr = TRUE
  )
})

test_that("can only use rowwise() on a subset of functions", {
  # tidypolars-specific error (tidyverse handles range() differently in rowwise)
  test_df <- tibble(
    x = c(TRUE, TRUE, NA),
    y = c(TRUE, FALSE, NA),
    z = c(TRUE, NA, NA)
  )
  test_pl <- as_polars_lf(test_df) |>
    rowwise()
  expect_snapshot_lazy(
    test_pl |> mutate(m = range(c(x, y, !z))),
    error = TRUE
  )
})

test_that("rowwise mode is kept after operations", {
  test_df <- tibble(
    x = c(TRUE, TRUE, NA),
    y = c(TRUE, FALSE, NA),
    z = c(TRUE, NA, NA)
  )
  test_pl <- as_polars_lf(test_df) |>
    rowwise()

  expect_equal_lazy(
    test_pl |> mutate(m = all(c(x, y, z))) |> attr(x = _, "grp_type"),
    "rowwise"
  )

  expect_equal_lazy(
    test_pl |> summarize(m = all(c(x, y, z))) |> attr(x = _, "grp_type"),
    "rowwise"
  )
})

test_that("can't apply rowwise on grouped data, and vice versa", {
  test_df <- as_tibble(mtcars)
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(
    test_pl |> group_by(cyl) |> rowwise(),
    error = TRUE
  )
  expect_snapshot_lazy(
    test_pl |> rowwise() |> group_by(cyl),
    error = TRUE
  )
})

Sys.setenv('TIDYPOLARS_TEST' = FALSE)
