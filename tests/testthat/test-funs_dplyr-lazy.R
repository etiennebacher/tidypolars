### [GENERATED AUTOMATICALLY] Update test-funs_dplyr.R instead.

Sys.setenv('TIDYPOLARS_TEST' = TRUE)

test_that("n_distinct() works", {
  test_df <- tibble(x = c("a", "a", "b", "b"), y = c(1:3, NA))
  test_pl <- as_polars_lf(test_df)

  expect_both_error(
    test_pl |> summarize(foo = n_distinct()),
    test_df |> summarize(foo = n_distinct())
  )
  expect_snapshot_lazy(
    test_pl |> summarize(foo = n_distinct()),
    error = TRUE
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = n_distinct(y)),
    test_df |> summarize(foo = n_distinct(y))
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = n_distinct(y, na.rm = TRUE)),
    test_df |> summarize(foo = n_distinct(y, na.rm = TRUE))
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = n_distinct(y, x)),
    test_df |> summarize(foo = n_distinct(y, x))
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = n_distinct(y, x, na.rm = TRUE)),
    test_df |> summarize(foo = n_distinct(y, x, na.rm = TRUE))
  )

  # Need to sort because unstable group order in polars
  expect_equal_lazy(
    test_pl |>
      summarize(foo = n_distinct(y), .by = x) |>
      arrange(x),
    test_df |> summarize(foo = n_distinct(y), .by = x)
  )

  # Need to sort because unstable group order in polars
  expect_equal_lazy(
    test_pl |>
      summarize(foo = n_distinct(y, na.rm = TRUE), .by = x) |>
      arrange(x),
    test_df |> summarize(foo = n_distinct(y, na.rm = TRUE), .by = x)
  )
})


test_that("consecutive_id() works", {
  test_df <- tibble(
    x = c(3, 1, 2, 2, NA),
    y = c(2, 2, 4, 4, 4),
    grp = c("A", "A", "A", "B", "B")
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = consecutive_id(x)),
    test_df |> mutate(foo = consecutive_id(x))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = consecutive_id(x, y)),
    test_df |> mutate(foo = consecutive_id(x, y))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = consecutive_id(x), .by = grp),
    test_df |> mutate(foo = consecutive_id(x), .by = grp)
  )
})

test_that("first() works", {
  test_df <- tibble(
    x = c(3, 1, 2, 2, NA),
    grp = c("A", "A", "A", "B", "B")
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> summarize(foo = first(x)),
    test_df |> summarize(foo = first(x))
  )

  # Need to sort because unstable group order in polars
  expect_equal_lazy(
    test_pl |> summarize(foo = first(x), .by = grp) |> arrange(grp),
    test_df |> summarize(foo = first(x), .by = grp)
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = first(x, order_by = grp)),
    test_df |> summarize(foo = first(x, order_by = grp))
  )
})

test_that("last() works", {
  test_df <- tibble(
    x = c(3, 1, 2, 2, NA),
    grp = c("A", "A", "A", "B", "B")
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> summarize(foo = last(x)),
    test_df |> summarize(foo = last(x))
  )

  # Need to sort because unstable group order in polars
  expect_equal_lazy(
    test_pl |> summarize(foo = last(x), .by = grp) |> arrange(grp),
    test_df |> summarize(foo = last(x), .by = grp)
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = last(x, order_by = grp)),
    test_df |> summarize(foo = last(x, order_by = grp))
  )
})

test_that("nth() work", {
  test_df <- tibble(
    x = c(3, 1, 2, 2, NA),
    idx = 1:5,
    grp = c("A", "A", "A", "B", "B")
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> summarize(foo = nth(x, 2)),
    test_df |> summarize(foo = nth(x, 2))
  )

  expect_equal_lazy(
    test_pl |> summarize(foo = nth(x, -1)),
    test_df |> summarize(foo = nth(x, -1))
  )

  expect_both_error(
    test_pl |> summarize(foo = nth(x, 2:3)),
    test_df |> summarize(foo = nth(x, 2:3))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(foo = nth(x, 2:3)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(foo = nth(x, NA)),
    test_df |> summarize(foo = nth(x, NA))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(foo = nth(x, NA)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(foo = nth(x, 1.5)),
    test_df |> summarize(foo = nth(x, 1.5))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(foo = nth(x, 1.5)),
    error = TRUE
  )
})

patrick::with_parameters_test_that(
  "nth() always preserves types",
  {
    test_df <- tibble(x = x)
    test_pl <- as_polars_lf(test_df)

    expect_equal_lazy(
      test_pl |> summarize(y = nth(x, n)),
      test_df |> summarize(y = nth(x, n))
    )
    expect_equal_lazy(
      test_pl |> filter(FALSE) |> summarize(y = nth(x, 1)),
      test_df |> filter(FALSE) |> summarize(y = nth(x, 1))
    )
  },
  .cases = tidyr::crossing(
    x = list(1:3, c(1, NA_real_, 3), letters[1:3], as.Date("2024-01-01") + 0:2),
    n = c(0L, 4L, -4L)
  )
)

patrick::with_parameters_test_that(
  "nth() broadcasts scalars within and without groups for n={n}",
  {
    test_df <- tibble(x = c(30, NA_real_, 10), g = c("a", "a", "b"))
    test_pl <- as_polars_lf(test_df)

    expect_equal_lazy(
      test_pl |> mutate(y = nth(x, n)),
      test_df |> mutate(y = nth(x, n))
    )
    expect_equal_lazy(
      test_pl |> mutate(y = nth(x, n), .by = g),
      test_df |> mutate(y = nth(x, n), .by = g)
    )
    expect_equal_lazy(
      test_pl |> summarize(y = nth(x, n), .by = g) |> arrange(g),
      test_df |> summarize(y = nth(x, n), .by = g) |> arrange(g)
    )
  },
  n = c(0L, 1L, 2L, -1L, -2L, 4L, -4L)
)

patrick::with_parameters_test_that(
  "nth(), first(), and last() support ordering and defaults with n={n}, na_rm={na_rm}",
  {
    test_df <- tibble(
      x = c(NA_real_, 30, 10, 20, NaN, NA_real_, NaN),
      ord = c(2, 1, 1, NA_real_, NaN, 2, 1),
      grp = c(rep("a", 5), "b", "b")
    )
    test_pl <- as_polars_lf(test_df)

    expect_equal_lazy(
      test_pl |>
        summarize(
          f = first(x, order_by = ord, default = 99, na_rm = na_rm),
          l = last(x, order_by = ord, default = 99, na_rm = na_rm),
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm)
        ),
      test_df |>
        summarize(
          f = first(x, order_by = ord, default = 99, na_rm = na_rm),
          l = last(x, order_by = ord, default = 99, na_rm = na_rm),
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm)
        )
    )
    expect_equal_lazy(
      test_pl |>
        mutate(
          f = first(x, order_by = ord, default = 99, na_rm = na_rm),
          l = last(x, order_by = ord, default = 99, na_rm = na_rm),
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm),
          .by = grp
        ),
      test_df |>
        mutate(
          f = first(x, order_by = ord, default = 99, na_rm = na_rm),
          l = last(x, order_by = ord, default = 99, na_rm = na_rm),
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm),
          .by = grp
        )
    )
    expect_equal_lazy(
      test_pl |>
        summarize(
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm),
          .by = grp
        ) |>
        arrange(grp),
      test_df |>
        summarize(
          y = nth(x, n, order_by = ord, default = 99, na_rm = na_rm),
          .by = grp
        ) |>
        arrange(grp)
    )
  },
  .cases = tidyr::crossing(
    n = c(-8L, -2L, -1L, 0L, 1L, 2L, 8L),
    na_rm = c(FALSE, TRUE)
  )
)

patrick::with_parameters_test_that(
  "nth(), first(), and last() handle missing values and empty inputs across types",
  {
    test_df <- tibble(x = x)
    test_pl <- as_polars_lf(test_df)

    expect_equal_lazy(
      test_pl |>
        summarize(
          f = first(x, na_rm = TRUE),
          l = last(x, na_rm = TRUE),
          y = nth(x, 2, na_rm = TRUE),
          missing = first(x, default = default),
          beyond = nth(x, 10, default = default)
        ),
      test_df |>
        summarize(
          f = first(x, na_rm = TRUE),
          l = last(x, na_rm = TRUE),
          y = nth(x, 2, na_rm = TRUE),
          missing = first(x, default = default),
          beyond = nth(x, 10, default = default)
        )
    )
    expect_equal_lazy(
      test_pl |>
        filter(FALSE) |>
        summarize(
          f = first(x, default = default, na_rm = TRUE),
          l = last(x, default = default, na_rm = TRUE),
          y = nth(x, 0, default = default, na_rm = TRUE)
        ),
      test_df |>
        filter(FALSE) |>
        summarize(
          f = first(x, default = default, na_rm = TRUE),
          l = last(x, default = default, na_rm = TRUE),
          y = nth(x, 0, default = default, na_rm = TRUE)
        )
    )
  },
  .cases = tibble(
    x = list(
      c(NA_integer_, 3L, 1L),
      c(NA_real_, NaN, 3, 1),
      c(NA_character_, "NaN", "a"),
      c(NA, TRUE, FALSE),
      as.Date(c(NA, "2024-01-03", "2024-01-01"))
    ),
    default = list(99L, 99, "fallback", TRUE, as.Date("2000-01-01"))
  )
)

patrick::with_parameters_test_that(
  "nth(), first(), and last() use Polars default type coercion: {type}",
  {
    test_df <- tibble(x = x)
    test_pl <- as_polars_lf(test_df)

    # dplyr rejects these mixed types. Explicitly coerce its inputs to the
    # documented Polars common type before comparing values and output types.
    test_df <- test_df |> mutate(x = cast(x))
    reference_default <- cast(default)

    expect_type(
      test_pl |> summarize(y = first(x, default = default)) |> pull(y),
      typeof(reference_default)
    )
    expect_type(
      test_pl |> summarize(y = nth(x, 5, default = default)) |> pull(y),
      typeof(reference_default)
    )

    expect_equal_lazy(
      test_pl |>
        summarize(
          f = first(x, default = default),
          l = last(x, default = default),
          missing = nth(x, 2, default = default),
          beyond = nth(x, 5, default = default)
        ),
      test_df |>
        summarize(
          f = first(x, default = reference_default),
          l = last(x, default = reference_default),
          missing = nth(x, 2, default = reference_default),
          beyond = nth(x, 5, default = reference_default)
        )
    )
    expect_equal_lazy(
      test_pl |>
        filter(FALSE) |>
        summarize(
          f = first(x, default = default),
          l = last(x, default = default),
          y = nth(x, 0, default = default)
        ),
      test_df |>
        filter(FALSE) |>
        summarize(
          f = first(x, default = reference_default),
          l = last(x, default = reference_default),
          y = nth(x, 0, default = reference_default)
        )
    )
  },
  .cases = tibble(
    type = c("integer/double", "integer/character", "character/integer"),
    x = list(
      c(1L, NA_integer_, 3L),
      c(1L, NA_integer_, 3L),
      c("a", NA_character_, "c")
    ),
    default = list(99.5, "fallback", 99L),
    cast = list(as.double, as.character, as.character)
  )
)

test_that("nth() supports explicit NULL and expression arguments", {
  test_df <- tibble(x = c(NA_real_, 30, 10), ord = c(3, 2, 1))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        f = first(x, order_by = NULL, default = NULL, na_rm = FALSE),
        l = last(x, order_by = -ord, na_rm = TRUE),
        descending = first(x, order_by = desc(ord), na_rm = TRUE),
        y = nth(x + 1, 10, default = max(ord))
      ),
    test_df |>
      mutate(
        f = first(x, order_by = NULL, default = NULL, na_rm = FALSE),
        l = last(x, order_by = -ord, na_rm = TRUE),
        descending = first(x, order_by = desc(ord), na_rm = TRUE),
        y = nth(x + 1, 10, default = max(ord))
      )
  )
})

test_that("nth() validates optional argument sizes and flags", {
  test_df <- tibble(x = c(NA_real_, 2, 1))
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(
    test_pl |> summarize(y = nth(x, 1, default = 1:2)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(y = nth(x, 1, default = 1:2)),
    test_df |> summarize(y = nth(x, 1, default = 1:2))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(y = nth(x, 1, default = x)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(y = nth(x, 1, default = x)),
    test_df |> summarize(y = nth(x, 1, default = x))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(y = first(x, order_by = 1)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(y = first(x, order_by = 1)),
    test_df |> summarize(y = first(x, order_by = 1))
  )
  expect_snapshot_lazy(
    test_pl |> summarize(y = last(x, na_rm = NA)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> summarize(y = last(x, na_rm = NA)),
    test_df |> summarize(y = last(x, na_rm = NA))
  )
})

test_that("na_if() works", {
  test_df <- tibble(
    x = c(3, 1, 2, 2, 3),
    grp = c("A", "A", "A", "B", "")
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(x, 3)),
    test_df |> mutate(foo = na_if(x, 3))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(x, 3), .by = grp),
    test_df |> mutate(foo = na_if(x, 3), .by = grp)
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(grp, "")),
    test_df |> mutate(foo = na_if(grp, ""))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(x, c(3, 1, 1, 1, 1))),
    test_df |> mutate(foo = na_if(x, c(3, 1, 1, 1, 1)))
  )

  expect_both_error(
    test_pl |> mutate(foo = na_if(x, 1:2)),
    test_df |> mutate(foo = na_if(x, 1:2))
  )
  expect_snapshot_lazy(
    test_pl |> mutate(foo = na_if(x, 1:2)),
    error = TRUE
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(x, NA)),
    test_df |> mutate(foo = na_if(x, NA))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = na_if(x, c(NA, 1, 1, 1, 1))),
    test_df |> mutate(foo = na_if(x, c(NA, 1, 1, 1, 1)))
  )
})

test_that("min_rank() works", {
  test_df <- tibble(
    x = c(5, 1, 3, 2, 2, NA),
    y = c(rep(NA, 5), 1)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = min_rank(x)),
    test_df |> mutate(foo = min_rank(x))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = min_rank(y)),
    test_df |> mutate(foo = min_rank(y))
  )
})

test_that("dense_rank() works", {
  test_df <- tibble(
    x = c(5, 1, 3, 2, 2, NA),
    y = c(rep(NA, 5), 1)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = dense_rank(x)),
    test_df |> mutate(foo = dense_rank(x))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = dense_rank(y)),
    test_df |> mutate(foo = dense_rank(y))
  )

  test_df <- tibble(x = numeric(0), y = numeric(0))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = dense_rank(x)),
    test_df |> mutate(foo = dense_rank(x))
  )
})

test_that("ranking functions take desc() into account", {
  test_df <- tibble(
    grp = c("a", "a", "a", "b", "b", "b", "b"),
    x = c(1, 2, 3, 10, 20, 20, NA)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        min_rank = min_rank(desc(x)),
        dense_rank = dense_rank(desc(x)),
        row_number = row_number(desc(x))
      ),
    test_df |>
      mutate(
        min_rank = min_rank(desc(x)),
        dense_rank = dense_rank(desc(x)),
        row_number = row_number(desc(x))
      )
  )

  expect_equal_lazy(
    test_pl |>
      group_by(grp) |>
      mutate(
        min_rank = min_rank(desc(x)),
        dense_rank = dense_rank(desc(x)),
        row_number = row_number(desc(x))
      ),
    test_df |>
      group_by(grp) |>
      mutate(
        min_rank = min_rank(desc(x)),
        dense_rank = dense_rank(desc(x)),
        row_number = row_number(desc(x))
      )
  )

  expect_equal_lazy(
    test_pl |> group_by(grp) |> filter(min_rank(desc(x)) <= 1),
    test_df |> group_by(grp) |> filter(min_rank(desc(x)) <= 1)
  )
})

test_that("ranking functions take desc() into account for non-numeric types", {
  test_df <- tibble(
    chr = c("b", "a", "b", NA, "c"),
    lgl = c(TRUE, FALSE, TRUE, NA, FALSE),
    date = as.Date(c(
      "2020-01-02",
      "2020-01-01",
      "2020-01-02",
      NA,
      "2020-01-03"
    ))
  )
  test_pl <- as_polars_lf(test_df)

  for (var in c("chr", "lgl", "date")) {
    expect_equal_lazy(
      test_pl |>
        mutate(
          min_rank = min_rank(desc(.data[[var]])),
          dense_rank = dense_rank(desc(.data[[var]])),
          row_number = row_number(desc(.data[[var]]))
        ),
      test_df |>
        mutate(
          min_rank = min_rank(desc(.data[[var]])),
          dense_rank = dense_rank(desc(.data[[var]])),
          row_number = row_number(desc(.data[[var]]))
        ),
      info = var
    )
  }
})

test_that("desc() is still taken into account when wrapped in another expression", {
  test_df <- tibble(x = c(2, 1, 3, NA, 2))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(y = row_number(desc(x) + 0)),
    test_df |> mutate(y = row_number(desc(x) + 0))
  )
  expect_equal_lazy(
    test_pl |> arrange(desc(x) * 1),
    test_df |> arrange(desc(x) * 1)
  )
})

test_that("row_number() works", {
  test_df <- tibble(
    x = c(5, 1, 3, 2, 2, NA),
    y = c(rep(NA, 5), 1)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = row_number(x)),
    test_df |> mutate(foo = row_number(x))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = row_number(y)),
    test_df |> mutate(foo = row_number(y))
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = row_number()),
    test_df |> mutate(foo = row_number())
  )

  test_df <- tibble(
    grp = c(1, 1, 1, 2, 2, 2, 3, 3, 3),
    x = c(3, 2, 1, 1, 2, 2, 1, 1, 1)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> group_by(grp) |> filter(row_number(x) == 1),
    test_df |> group_by(grp) |> filter(row_number(x) == 1)
  )

  expect_equal_lazy(
    test_pl |> group_by(grp) |> filter(min_rank(x) == 1),
    test_df |> group_by(grp) |> filter(min_rank(x) == 1)
  )

  expect_equal_lazy(
    test_pl |> group_by(grp) |> mutate(foo = row_number()),
    test_df |> group_by(grp) |> mutate(foo = row_number())
  )

  test_df <- tibble(x = numeric(0), y = numeric(0))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(foo = row_number()),
    test_df |> mutate(foo = row_number())
  )

  # row_number with random values and aggregation based on row index just to be sure

  set.seed(123)
  test_df <- tibble(
    grp = sample.int(5, 10, replace = TRUE),
    val = 1:10
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(rn = row_number(), .by = grp) |>
      summarize(foo = sum(val), .by = rn) |>
      arrange(rn),
    test_df |>
      mutate(rn = row_number(), .by = grp) |>
      summarize(foo = sum(val), .by = rn) |>
      arrange(rn)
  )
})


test_that("lag() works", {
  test_df <- tibble(
    x = 1:6,
    t = c(1L, 5L, 3L, 6L, 2L, 4L)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lag = dplyr::lag(x, order_by = t)),
    test_df |> mutate(x_lag = dplyr::lag(x, order_by = t))
  )

  test_df <- tibble(
    g = c(1, 1, 1, 1, 2, 2, 2, 2),
    t = c(1, 2, 3, 4, 4, 1, 2, 3),
    x = c(10, 20, 30, 40, 10, 20, 30, 40)
  )
  test_pl <- as_polars_lf(test_df)

  # Need to explicitly namespace this because there is no pl_lag(). Without
  # namespace it works fine in interactive mode but not via devtools::test().
  expect_equal_lazy(
    test_pl |> mutate(x_lag = dplyr::lag(x, order_by = t), .by = g),
    test_df |> mutate(x_lag = dplyr::lag(x, order_by = t), .by = g)
  )
  expect_equal_lazy(
    test_pl |> mutate(x_lag = dplyr::lag(x, order_by = t, n = 2), .by = g),
    test_df |> mutate(x_lag = dplyr::lag(x, order_by = t, n = 2), .by = g)
  )

  # With one group only
  test_df <- tibble(
    g = c(1, 1, 1, 1),
    t = c(1, 2, 3, 4),
    x = c(10, 20, 30, 40)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lag = dplyr::lag(x, order_by = t), .by = g),
    test_df |> mutate(x_lag = dplyr::lag(x, order_by = t), .by = g)
  )

  # fill NA
  test_df <- tibble(
    g = c(1, 1, 1, 1, 2),
    t = c(1, 2, 3, 4, 5),
    x = c(10, 20, 30, 40, 50)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(x_lag = dplyr::lag(x, order_by = t, default = 99), .by = g),
    test_df |>
      mutate(x_lag = dplyr::lag(x, order_by = t, default = 99), .by = g)
  )
})

test_that("lead() works", {
  test_df <- tibble(
    x = 1:6,
    t = c(1L, 5L, 3L, 6L, 2L, 4L)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lead = dplyr::lead(x, order_by = t)),
    test_df |> mutate(x_lead = dplyr::lead(x, order_by = t))
  )

  test_df <- tibble(
    g = c(1, 1, 1, 1, 2, 2, 2, 2),
    t = c(1, 2, 3, 4, 4, 1, 2, 3),
    x = c(10, 20, 30, 40, 10, 20, 30, 40)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lead = lead(x, order_by = t), .by = g),
    test_df |> mutate(x_lead = lead(x, order_by = t), .by = g)
  )
  expect_equal_lazy(
    test_pl |> mutate(x_lead = lead(x, order_by = t, n = 2), .by = g),
    test_df |> mutate(x_lead = lead(x, order_by = t, n = 2), .by = g)
  )

  # With one group only
  test_df <- tibble(
    g = c(1, 1, 1, 1),
    t = c(1, 2, 3, 4),
    x = c(10, 20, 30, 40)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lead = lead(x, order_by = t), .by = g),
    test_df |> mutate(x_lead = lead(x, order_by = t), .by = g)
  )

  # fill NA
  test_df <- tibble(
    g = c(1, 1, 1, 1, 2),
    t = c(1, 2, 3, 4, 5),
    x = c(10, 20, 30, 40, 50)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(x_lead = lead(x, order_by = t, default = 99), .by = g),
    test_df |> mutate(x_lead = lead(x, order_by = t, default = 99), .by = g)
  )
})

test_that("lag() and lead() validate arguments", {
  test_df <- tibble(x = 1:4)
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(
    test_pl |> mutate(y = dplyr::lag(x, n = -1)),
    error = TRUE
  )
  expect_both_error(
    test_pl |> mutate(y = dplyr::lag(x, n = -1)),
    test_df |> mutate(y = dplyr::lag(x, n = -1))
  )
  expect_both_error(
    test_pl |> mutate(y = dplyr::lag(x, n = 1.5)),
    test_df |> mutate(y = dplyr::lag(x, n = 1.5))
  )
  expect_both_error(
    test_pl |> mutate(y = dplyr::lag(x, n = Inf)),
    test_df |> mutate(y = dplyr::lag(x, n = Inf))
  )
  expect_both_error(
    test_pl |> mutate(y = dplyr::lead(x, n = -1)),
    test_df |> mutate(y = dplyr::lead(x, n = -1))
  )

  expect_equal_lazy(
    test_pl |> mutate(y = dplyr::lag(x, n = 0)),
    test_df |> mutate(y = dplyr::lag(x, n = 0))
  )
  expect_equal_lazy(
    test_pl |> mutate(y = dplyr::lead(x, n = 0)),
    test_df |> mutate(y = dplyr::lead(x, n = 0))
  )

  test_df <- tibble(x = c("a", "b"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(y = dplyr::lag(x, default = "z")),
    test_df |> mutate(y = dplyr::lag(x, default = "z"))
  )
  expect_both_error(
    test_pl |> mutate(y = dplyr::lag(x, default = c("z", "w"))),
    test_df |> mutate(y = dplyr::lag(x, default = c("z", "w")))
  )
})

test_that("lag() and lead() accept explicit NULL arguments", {
  test_df <- tibble(x = 1:4)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = dplyr::lag(x, default = NULL, order_by = NULL),
        z = dplyr::lead(x, default = NULL, order_by = NULL)
      ),
    test_df |>
      mutate(
        y = dplyr::lag(x, default = NULL, order_by = NULL),
        z = dplyr::lead(x, default = NULL, order_by = NULL)
      )
  )
})

test_that("lag() and lead() accept large defaults with Int64 columns", {
  # Int64 columns are converted to doubles in R.
  test_df <- tibble(x = c(1, 2, 3))
  test_pl <- as_polars_lf(test_df)$with_columns(pl$col("x")$cast(pl$Int64))

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = dplyr::lag(x, default = 2^40),
        z = dplyr::lead(x, default = 2^40)
      ),
    test_df |>
      mutate(
        y = dplyr::lag(x, default = 2^40),
        z = dplyr::lead(x, default = 2^40)
      )
  )
})

test_that("lag() and lead() cast default to the type of x", {
  test_df <- tibble(int = 1:3, dbl = c(1.5, 2.5, 3.5), lgl = c(TRUE, FALSE, NA))
  test_pl <- as_polars_lf(test_df)

  out <- test_pl |>
    mutate(
      a = dplyr::lag(int, default = 2),
      b = dplyr::lead(int, default = TRUE),
      c = dplyr::lag(dbl, default = 1L),
      d = dplyr::lead(lgl, default = NA)
    )
  expect_equal_lazy(
    out,
    test_df |>
      mutate(
        a = dplyr::lag(int, default = 2),
        b = dplyr::lead(int, default = TRUE),
        c = dplyr::lag(dbl, default = 1L),
        d = dplyr::lead(lgl, default = NA)
      )
  )
  expect_type(pull(out, a), "integer")
  expect_type(pull(out, b), "integer")
  expect_type(pull(out, c), "double")
  expect_type(pull(out, d), "logical")
})

test_that("lag() and lead() error when default can't be cast to the type of x", {
  # Unlike dplyr, we let Polars check the type of `default` to avoid collecting
  # the schema of the data. Polars accepts some casts that dplyr doesn't (e.g.
  # numbers to strings) but errors on those that would lose information.
  test_pl <- tibble(int = 1:3, fct = factor(c("a", "b", "a"))) |>
    as_polars_lf()

  expect_snapshot_lazy(
    test_pl |> mutate(y = dplyr::lag(int, default = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    test_pl |> mutate(y = dplyr::lead(int, default = 1.5)),
    error = TRUE
  )
  expect_snapshot_lazy(
    test_pl |> mutate(y = dplyr::lag(fct, default = 1L)),
    error = TRUE
  )
})

test_that("near() works", {
  test_df <- tibble(
    x = c(sqrt(2)^2, 0.1, NA),
    y = c(2, 0.2, 1)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(z = near(x, y)),
    test_df |> mutate(z = near(x, y))
  )
  expect_equal_lazy(
    test_pl |> mutate(z = near(x, 2)),
    test_df |> mutate(z = near(x, 2))
  )
  expect_equal_lazy(
    test_pl |> mutate(z = near(x, y, tol = 0.01)),
    test_df |> mutate(z = near(x, y, tol = 0.01))
  )
  expect_equal_lazy(
    test_pl |> mutate(z = near(x, y, tol = NA)),
    test_df |> mutate(z = near(x, y, tol = NA))
  )
  # tidyverse doesn't error because of different lengths, but I think it's better
  # to do (don't really know how I'd prevent this error anyway).
  # tidypolars-specific error
  expect_snapshot_lazy(
    test_pl |> mutate(z = near(x, 1:2)),
    error = TRUE
  )
})

test_that("replace_when(): basic usage", {
  # TODO: this should work when `type` is a factor, see examples in dplyr docs
  test_df <- tibble(
    name = c("Max", "Bella", "Chuck", "Luna", "Cooper"),
    type = c("dog", "dog", "cat", "dog", "cat"),
    age = c(1, 3, 5, 2, 4)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(y = replace_when(type, type == "dog" & age <= 2 ~ "puppy")),
    test_df |>
      mutate(y = replace_when(type, type == "dog" & age <= 2 ~ "puppy"))
  )
})

test_that("replace_when() errors if cannot preserve type", {
  test_df <- tibble(
    name = c("Max", "Bella", "Chuck", "Luna", "Cooper"),
    type = factor(
      c("dog", "dog", "cat", "dog", "cat"),
      levels = c("dog", "cat", "puppy")
    ),
    age = c(1, 3, 5, 2, 4)
  )
  test_pl <- as_polars_lf(test_df)

  expect_both_error(
    test_pl |> mutate(y = replace_when(type, type == "dog" & age <= 2 ~ 1)),
    test_df |> mutate(y = replace_when(type, type == "dog" & age <= 2 ~ 1))
  )
  # TODO: tidyverse errors here, which is better I think
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = replace_when(name, name == "Max" ~ 1)),
  #   test_df |>
  #     mutate(y = replace_when(name, name == "Max" ~ 1))
  # )
})

test_that("replace_when(): corner cases", {
  test_df <- tibble(
    name = c("Max", "Bella", "Chuck", "Luna", "Cooper"),
    type = factor(
      c("dog", "dog", "cat", "dog", "cat"),
      levels = c("dog", "cat", "puppy")
    ),
    age = c(1, 3, 5, 2, 4)
  )
  test_pl <- as_polars_lf(test_df)

  expect_both_error(
    test_pl |> mutate(y = replace_when(type, type == "dog" ~ character(0))),
    test_df |> mutate(y = replace_when(type, type == "dog" ~ character(0)))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_when(type, type == "dog" ~ NULL)),
    test_df |> mutate(y = replace_when(type, type == "dog" ~ NULL))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_when(type, type == "dog" ~ c("a", "b"))),
    test_df |> mutate(y = replace_when(type, type == "dog" ~ c("a", "b")))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_when(type, logical(0) ~ "a")),
    test_df |> mutate(y = replace_when(type, logical(0) ~ "a"))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_when(type, NULL ~ "a")),
    test_df |> mutate(y = replace_when(type, NULL ~ "a"))
  )
})


test_that(" when_all() and when_any() work", {
  test_df <- tibble(
    x = c(TRUE, TRUE, TRUE, FALSE, FALSE, FALSE, NA, NA, NA),
    y = c(TRUE, FALSE, NA, TRUE, FALSE, NA, TRUE, FALSE, NA)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        any_propagate = when_any(x, y),
        all_propagate = when_all(x, y),
      ),
    test_df |>
      mutate(
        any_propagate = when_any(x, y),
        all_propagate = when_all(x, y),
      )
  )

  expect_snapshot_lazy(
    test_pl |> mutate(any_propagate = when_any(x, y, na_rm = TRUE)),
    error = TRUE
  )
  expect_snapshot_lazy(
    test_pl |> mutate(any_propagate = when_any(x, y, size = TRUE)),
    error = TRUE
  )

  expect_snapshot_lazy(
    test_pl |> mutate(all_propagate = when_all(x, y, na_rm = TRUE)),
    error = TRUE
  )
  expect_snapshot_lazy(
    test_pl |> mutate(all_propagate = when_all(x, y, size = TRUE)),
    error = TRUE
  )

  # From dplyr examples, just to be sure it works fine
  countries <- tibble(
    name = c("US", "CA", "PR", "RU", "US", NA, "CA", "PR", "RU"),
    score = c(200, 100, 150, NA, 50, 100, 300, 250, 120)
  )
  countries_pl <- as_polars_lf(countries)

  expect_equal_lazy(
    countries_pl |>
      filter(when_any(
        name %in% c("US", "CA") & between(score, 200, 300),
        name %in% c("PR", "RU") & between(score, 100, 200)
      )),
    countries |>
      filter(when_any(
        name %in% c("US", "CA") & between(score, 200, 300),
        name %in% c("PR", "RU") & between(score, 100, 200)
      ))
  )
})

test_that("replace_values() - basic usage", {
  test_df <- tibble(x = c("NC", "NYC", "CA", NA, "NYC", "Unknown"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(y = replace_values(x, "NYC" ~ "NY", "Unknown" ~ "a")),
    test_df |> mutate(y = replace_values(x, "NYC" ~ "NY", "Unknown" ~ "a"))
  )
  expect_equal_lazy(
    test_pl |>
      mutate(
        y = replace_values(x, from = c("NYC", "Unknown"), to = c("NY", "a"))
      ),
    test_df |>
      mutate(
        y = replace_values(x, from = c("NYC", "Unknown"), to = c("NY", "a"))
      )
  )

  # broadcasting
  expect_equal_lazy(
    test_pl |>
      mutate(y = replace_values(x, from = c("NYC", "Unknown"), to = "a")),
    test_df |>
      mutate(y = replace_values(x, from = c("NYC", "Unknown"), to = "a"))
  )

  # basic errors
  expect_snapshot_lazy(
    mutate(test_pl, y = replace_values(x, "NYC" ~ "NY", from = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = replace_values(x, "NYC" ~ "NY", to = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = replace_values(x, from = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = replace_values(x, to = "a")),
    error = TRUE
  )
})

test_that("replace_values() - corner cases", {
  test_df <- tibble(x = c("NC", "NYC", "CA", NA, "NYC", "Unknown"))
  test_pl <- as_polars_lf(test_df)

  # TODO: this errors with tidyverse, which I think is more helpful
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = replace_values(x, "NYC" ~ 1)),
  #   test_df |>
  #     mutate(y = replace_values(x, "NYC" ~ 1))
  # )
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = replace_values(x, 1 ~ "NYC")),
  #   test_df |>
  #     mutate(y = replace_values(x, 1 ~ "NYC"))
  # )

  expect_equal_lazy(
    test_pl |> mutate(y = replace_values(x, "NYC" ~ NA)),
    test_df |> mutate(y = replace_values(x, "NYC" ~ NA))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_values(x, "NYC" ~ NULL)),
    test_df |> mutate(y = replace_values(x, "NYC" ~ NULL))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_values(x, NULL ~ "NYC")),
    test_df |> mutate(y = replace_values(x, NULL ~ "NYC"))
  )
  expect_both_error(
    test_pl |> mutate(y = replace_values(x, "NYC" ~ character(0))),
    test_df |> mutate(y = replace_values(x, "NYC" ~ character(0)))
  )
  # TODO: tidypolars errors here, not tidyverse, so less impact.
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = replace_values(x, character(0) ~ "NYC")),
  #   test_df |>
  #     mutate(y = replace_values(x, character(0) ~ "NYC"))
  # )
  expect_both_error(
    test_pl |> mutate(y = replace_values(x, "NYC" ~ "NY", 1)),
    test_df |> mutate(y = replace_values(x, "NYC" ~ "NY", 1))
  )
  expect_both_error(
    test_pl |>
      mutate(
        y = replace_values(
          x,
          from = c("NYC", "CA", "Unknown"),
          to = c("a", "b")
        )
      ),
    test_df |>
      mutate(
        y = replace_values(
          x,
          from = c("NYC", "CA", "Unknown"),
          to = c("a", "b")
        )
      )
  )
})

test_that("recode_values() - basic usage", {
  test_df <- tibble(x = c("NC", "NYC", "CA", NA, "NYC", "Unknown"))
  test_pl <- as_polars_lf(test_df)

  # basic usage
  expect_equal_lazy(
    test_pl |> mutate(y = recode_values(x, "NYC" ~ "NY", "Unknown" ~ "a")),
    test_df |> mutate(y = recode_values(x, "NYC" ~ "NY", "Unknown" ~ "a"))
  )
  expect_equal_lazy(
    test_pl |>
      mutate(
        y = recode_values(x, from = c("NYC", "Unknown"), to = c("NY", "a"))
      ),
    test_df |>
      mutate(
        y = recode_values(x, from = c("NYC", "Unknown"), to = c("NY", "a"))
      )
  )
  expect_equal_lazy(
    test_pl |>
      mutate(
        y = recode_values(x, "NYC" ~ "NY", "Unknown" ~ "a", default = "foo")
      ),
    test_df |>
      mutate(
        y = recode_values(x, "NYC" ~ "NY", "Unknown" ~ "a", default = "foo")
      )
  )
  expect_equal_lazy(
    test_pl |>
      mutate(
        y = recode_values(
          x,
          from = c("NYC", "Unknown"),
          to = c("NY", "a"),
          default = "foo"
        )
      ),
    test_df |>
      mutate(
        y = recode_values(
          x,
          from = c("NYC", "Unknown"),
          to = c("NY", "a"),
          default = "foo"
        )
      )
  )

  # broadcasting
  expect_equal_lazy(
    test_pl |>
      mutate(y = recode_values(x, from = c("NYC", "Unknown"), to = "a")),
    test_df |>
      mutate(y = recode_values(x, from = c("NYC", "Unknown"), to = "a"))
  )

  expect_snapshot_lazy(
    mutate(test_pl, y = recode_values(x, "NYC" ~ "NY", from = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = recode_values(x, "NYC" ~ "NY", to = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = recode_values(x, from = "a")),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, y = recode_values(x, to = "a")),
    error = TRUE
  )
})

test_that("recode_values() - errors and corner cases", {
  test_df <- tibble(x = c("NC", "NYC", "CA", NA, "NYC", "Unknown"))
  test_pl <- as_polars_lf(test_df)

  # TODO: this errors with tidyverse, which I think is more helpful
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = recode_values(x, "NYC" ~ 1)),
  #   test_df |>
  #     mutate(y = recode_values(x, "NYC" ~ 1))
  # )
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = recode_values(x, 1 ~ "NYC")),
  #   test_df |>
  #     mutate(y = recode_values(x, 1 ~ "NYC"))
  # )

  # corner cases on the LHS/RHS
  expect_equal_lazy(
    test_pl |> mutate(y = recode_values(x, "NYC" ~ NA)),
    test_df |> mutate(y = recode_values(x, "NYC" ~ NA))
  )
  expect_both_error(
    test_pl |> mutate(y = recode_values(x, "NYC" ~ NULL)),
    test_df |> mutate(y = recode_values(x, "NYC" ~ NULL))
  )
  expect_both_error(
    test_pl |> mutate(y = recode_values(x, NULL ~ "NYC")),
    test_df |> mutate(y = recode_values(x, NULL ~ "NYC"))
  )
  expect_both_error(
    test_pl |> mutate(y = recode_values(x, "NYC" ~ character(0))),
    test_df |> mutate(y = recode_values(x, "NYC" ~ character(0)))
  )
  # TODO: tidypolars errors here, not tidyverse, so less impact.
  # expect_both_error(
  #   test_pl |>
  #     mutate(y = recode_values(x, character(0) ~ "NYC")),
  #   test_df |>
  #     mutate(y = recode_values(x, character(0) ~ "NYC"))
  # )
  expect_both_error(
    test_pl |> mutate(y = recode_values(x, "NYC" ~ "NY", 1)),
    test_df |> mutate(y = recode_values(x, "NYC" ~ "NY", 1))
  )
  expect_both_error(
    test_pl |>
      mutate(
        y = replace_values(
          x,
          from = c("NYC", "CA", "Unknown"),
          to = c("a", "b")
        )
      ),
    test_df |>
      mutate(
        y = replace_values(
          x,
          from = c("NYC", "CA", "Unknown"),
          to = c("a", "b")
        )
      )
  )
})

Sys.setenv('TIDYPOLARS_TEST' = FALSE)
