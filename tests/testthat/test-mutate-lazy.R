### [GENERATED AUTOMATICALLY] Update test-mutate.R instead.

Sys.setenv('TIDYPOLARS_TEST' = TRUE)

test_that("basic ops +, -, *, /, ^, ** work", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_is_tidypolars(mutate(test_pl, x = 1 + 1))

  expect_equal_lazy(
    mutate(test_pl, x = 1 + 1),
    mutate(test_df, x = 1 + 1)
  )

  expect_equal_lazy(
    mutate(test_pl, x = 1 + 1, foo = x + 1),
    mutate(test_df, x = 1 + 1, foo = x + 1)
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width + Sepal.Length),
    mutate(test_df, x = Sepal.Width + Sepal.Length)
  )
  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width - Sepal.Length + Petal.Length),
    mutate(test_df, x = Sepal.Width - Sepal.Length + Petal.Length)
  )
  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width * Sepal.Length),
    mutate(test_df, x = Sepal.Width * Sepal.Length)
  )
  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width / Sepal.Length),
    mutate(test_df, x = Sepal.Width / Sepal.Length)
  )
  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width^Sepal.Length),
    mutate(test_df, x = Sepal.Width^Sepal.Length)
  )
  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width**Sepal.Length),
    mutate(test_df, x = Sepal.Width**Sepal.Length)
  )
})

test_that("logical ops +, -, *, / work", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Width > Sepal.Length),
    mutate(test_df, x = Sepal.Width > Sepal.Length)
  )
  expect_equal_lazy(
    mutate(
      test_pl,
      x = Sepal.Width > Sepal.Length & Petal.Width > Petal.Length
    ),
    mutate(test_df, x = Sepal.Width > Sepal.Length & Petal.Width > Petal.Length)
  )

  expect_equal_lazy(
    mutate(test_pl, x = all(Sepal.Length / 2 > Sepal.Width)),
    mutate(test_df, x = all(Sepal.Length / 2 > Sepal.Width))
  )

  expect_equal_lazy(
    mutate(test_pl, x = all(Sepal.Width > 0)),
    mutate(test_df, x = all(Sepal.Width > 0))
  )

  expect_equal_lazy(
    mutate(test_pl, x = any(Sepal.Width > Sepal.Length)),
    mutate(test_df, x = any(Sepal.Width > Sepal.Length))
  )
})

test_that("%in% operator works", {
  test_df <- tibble(
    x1 = c("a", "a", "foo", "a", "c"),
    x2 = c(2, 1, 5, 3, 1),
    value = 1:5
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, x = x1 %in% letters),
    mutate(test_df, x = x1 %in% letters)
  )

  expect_equal_lazy(
    mutate(test_pl, x = x1 %in% letters & x2 < 3),
    mutate(test_df, x = x1 %in% letters & x2 < 3)
  )
})

test_that("%in% compares values in their common type", {
  test_df <- tibble(
    int = c(1L, NA, 2L),
    chr = c("a", NA, "b"),
    date = as.Date(c("2024-01-01", NA, "2024-01-02"))
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        frac = int %in% 1.5,
        frac_lhs = 1.5 %in% int,
        dbl = int %in% c(1, NA),
        chr_lhs = "b" %in% chr,
        date_chr = date %in% "2024-01-02"
      ),
    test_df |>
      mutate(
        frac = int %in% 1.5,
        frac_lhs = 1.5 %in% int,
        dbl = int %in% c(1, NA),
        chr_lhs = "b" %in% chr,
        date_chr = date %in% "2024-01-02"
      )
  )
})

test_that("%in% works with untyped NA", {
  test_df <- tibble(x = c("a", NA_character_, "b"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    # jarl-ignore equals_na: Test intentional %in% expressions
    # jarl-ignore any_is_na: Test intentional %in% expressions
    test_pl |> mutate(in_rhs = x %in% NA, in_lhs = NA %in% x),
    # jarl-ignore equals_na: Test intentional %in% expressions
    # jarl-ignore any_is_na: Test intentional %in% expressions
    test_df |> mutate(in_rhs = x %in% NA, in_lhs = NA %in% x)
  )
})

test_that("scalar NA_character_ works", {
  test_df <- tibble(x = c("a", "b"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(y = NA_character_),
    test_df |> mutate(y = NA_character_)
  )
})

test_that("can overwrite existing variables", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, Sepal.Width = Sepal.Width * 2),
    mutate(test_df, Sepal.Width = Sepal.Width * 2)
  )
})

test_that("scalar value works", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, Sepal.Width = 2),
    mutate(test_df, Sepal.Width = 2)
  )

  expect_equal_lazy(
    mutate(test_pl, Sepal.Width = "a"),
    mutate(test_df, Sepal.Width = "a")
  )

  expect_snapshot_lazy(
    mutate(test_pl, Sepal.Width = 1:2),
    error = TRUE
  )
  expect_snapshot_lazy(
    mutate(test_pl, Sepal.Width = letters[1:2]),
    error = TRUE
  )
})

test_that("passing several expressions works", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(
      test_pl,
      Sepal.Width = Sepal.Width * 2,
      Petal.Width = Petal.Width * 3
    ),
    mutate(
      test_df,
      Sepal.Width = Sepal.Width * 2,
      Petal.Width = Petal.Width * 3
    )
  )
})

test_that("dropping columns works", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_colnames(
    mutate(test_pl, Sepal.Length = 1, Species = NULL),
    names(test_df)[1:4]
  )

  expect_equal_lazy(
    mutate(test_pl, missing = NULL),
    mutate(test_df, missing = NULL)
  )

  # Ensure correct column order, https://github.com/etiennebacher/tidypolars/issues/355
  expect_equal_lazy(
    mutate(test_pl, Sepal.Length = NULL, Sepal.Length = Sepal.Width + 1),
    mutate(test_df, Sepal.Length = NULL, Sepal.Length = Sepal.Width + 1)
  )
})

test_that("operations on grouped data work", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  out <- test_pl |>
    group_by(Species, maintain_order = TRUE) |>
    mutate(foo = mean(Sepal.Length))

  expect_equal_lazy(
    out |> ungroup(),
    test_df |>
      group_by(Species) |>
      mutate(foo = mean(Sepal.Length)) |>
      ungroup()
  )

  expect_equal_lazy(
    attr(out, "pl_grps"),
    "Species"
  )

  expect_true(attr(out, "maintain_grp_order"))

  expect_equal_lazy(
    test_pl |> mutate(foo = mean(Sepal.Length), .by = Species),
    test_df |> mutate(foo = mean(Sepal.Length), .by = Species)
  )

  expect_null(
    test_pl |>
      mutate(foo = mean(Sepal.Length), .by = Species) |>
      attr("pl_grps")
  )

  expect_null(
    test_pl |>
      mutate(foo = mean(Sepal.Length), .by = Species) |>
      attr("maintain_grp_order")
  )

  expect_equal_lazy(
    test_pl |>
      mutate(Species = NULL, Species = Sepal.Width + 1, .by = Species),
    test_df |>
      mutate(Species = NULL, Species = Sepal.Width + 1, .by = Species)
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        Species = Sepal.Width + 1,
        foo = mean(Sepal.Length),
        .by = Species,
      ),
    test_df |>
      mutate(
        Species = Sepal.Width + 1,
        foo = mean(Sepal.Length),
        .by = Species,
      )
  )

  test_df <- as_tibble(mtcars)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      group_by(cyl, am) |>
      mutate(disp2 = disp / mean(disp)) |>
      ungroup(),
    test_df |>
      group_by(cyl, am) |>
      mutate(disp2 = disp / mean(disp)) |>
      ungroup(),
    tolerance = 1e-5
  )

  expect_equal_lazy(
    test_pl |>
      group_by(cyl, am) |>
      mutate(
        cyl = NULL,
        cyl = disp + 1,
        hp2 = mean(hp),
        am = NULL,
        am = gear + 1
      ) |>
      ungroup(),
    test_df |>
      group_by(cyl, am) |>
      mutate(
        cyl = NULL,
        cyl = disp + 1,
        hp2 = mean(hp),
        am = NULL,
        am = gear + 1
      ) |>
      ungroup(),
    tolerance = 1e-5
  )

  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_colnames(
    test_pl |> group_by(Species) |> mutate(Sepal.Length = NULL),
    names(test_df)[2:5]
  )

  expect_equal_lazy(
    test_pl |>
      group_by(Species) |>
      mutate(Species = NULL, Species = Sepal.Width + 1) |>
      ungroup(),
    test_df |>
      group_by(Species) |>
      mutate(Species = NULL, Species = Sepal.Width + 1) |>
      ungroup()
  )

  test_df <- as_tibble(mtcars)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(disp2 = disp / mean(disp), .by = c(cyl, am)),
    test_df |> mutate(disp2 = disp / mean(disp), .by = c(cyl, am)),
    tolerance = 1e-5
  )
})

test_that("warning if unknown argument", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_warning(
    mutate(test_pl, foo = mean(Sepal.Length, extra = TRUE)),
    "doesn't know how to use some arguments"
  )
})

test_that("custom function that returns Polars expression", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  foo <- function(x, y) {
    tmp <- x$mean()
    tmp2 <- y$mean()
    tmp + tmp2
  }

  expect_equal_lazy(
    mutate(test_pl, x = foo(Sepal.Length, Petal.Length)) |> pull(x),
    rep(mean(test_df$Sepal.Length) + mean(test_df$Petal.Length), nrow(test_df))
  )
})

test_that("custom function that doesn't return Polars expression", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  foo <- function(x, y) {
    near(x, y)
  }

  expect_snapshot_lazy(
    mutate(test_pl, x = foo(Sepal.Length, Petal.Length)),
    error = TRUE
  )
})

test_that("embracing work", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  some_value <- 1

  expect_equal_lazy(
    mutate(test_pl, x = {{ some_value }}),
    mutate(test_df, x = {{ some_value }})
  )

  expect_equal_lazy(
    mutate(test_pl, x = some_value + Sepal.Length),
    mutate(test_df, x = some_value + Sepal.Length)
  )
})

test_that("reordering expressions works", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        x = Sepal.Length * 3,
        Petal.Length = Petal.Length / x,
        x = NULL,
        mean_pl = mean(Petal.Length),
        foo = Sepal.Width + Petal.Width
      ),
    test_pl$with_columns(
      x = pl$col("Sepal.Length") * 3,
      foo = pl$col("Sepal.Width") + pl$col("Petal.Width")
    )$with_columns(
      Petal.Length = pl$col("Petal.Length") / pl$col("x")
    )$with_columns(
      mean_pl = pl$col("Petal.Length")$mean()
    )$drop("x")
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        x = 1,
        x = NULL,
        mean_pl = mean(Petal.Length),
        x = 2
      ),
    test_pl$with_columns(
      mean_pl = pl$col("Petal.Length")$mean(),
      x = 2
    )
  )
})

test_that("correct sequential operations", {
  test_df <- as_tibble(iris[c(1, 2, 149, 150), ])
  # TODO: shouldn't be necessary
  test_df$Species <- as.character(test_df$Species)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        x = Sepal.Length > 6,
        y = x & Species == "virginica",
        z = ifelse(y, Petal.Width, Petal.Length * Sepal.Width)
      ),
    test_df |>
      mutate(
        x = Sepal.Length > 6,
        y = x & Species == "virginica",
        z = ifelse(y, Petal.Width, Petal.Length * Sepal.Width)
      )
  )
})

test_that("argument .keep works", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(
    mutate(test_pl, x = 1, .keep = "foo"),
    error = TRUE
  )

  expect_colnames(
    mutate(test_pl, x = Sepal.Length, y = Species, .keep = "used"),
    c("Sepal.Length", "Species", "x", "y")
  )

  expect_colnames(
    mutate(test_pl, x = Sepal.Length, y = Species, .keep = "unused"),
    c("Sepal.Width", "Petal.Length", "Petal.Width", "x", "y")
  )

  expect_colnames(
    mutate(test_pl, x = Sepal.Length, y = Species, .keep = "none"),
    c("x", "y")
  )

  test_pl_grp <- test_pl |>
    group_by(Species, maintain_order = TRUE)

  expect_colnames(
    mutate(test_pl_grp, x = Sepal.Length, .keep = "used"),
    c("Sepal.Length", "Species", "x")
  )

  expect_colnames(
    mutate(test_pl_grp, x = Sepal.Length, .keep = "unused"),
    c("Sepal.Width", "Petal.Length", "Petal.Width", "Species", "x")
  )

  expect_colnames(
    mutate(test_pl_grp, x = Sepal.Length, .keep = "none"),
    c("Species", "x")
  )
})

test_that("argument .keep preserves overwritten columns", {
  test_df <- tibble(
    x = c(1, 2, 3),
    y = c(4, 5, 6)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, x = x + 1, .keep = "unused"),
    mutate(test_df, x = x + 1, .keep = "unused")
  )

  expect_equal_lazy(
    mutate(test_pl, x = y + 1, .keep = "used"),
    mutate(test_df, x = y + 1, .keep = "used")
  )

  expect_equal_lazy(
    mutate(test_pl, x = 1, .keep = "used"),
    mutate(test_df, x = 1, .keep = "used")
  )

  expect_equal_lazy(
    mutate(test_pl, x = x + 1, .keep = "none"),
    mutate(test_df, x = x + 1, .keep = "none")
  )
})

test_that("argument .keep works when columns are removed", {
  test_df <- tibble(
    x = c(1, 2, 3),
    y = c(4, 5, 6),
    z = c(7, 8, 9)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, y = NULL, new = x + z, .keep = "used"),
    mutate(test_df, y = NULL, new = x + z, .keep = "used")
  )

  expect_equal_lazy(
    mutate(test_pl, new = x + y, y = NULL, .keep = "unused"),
    mutate(test_df, new = x + y, y = NULL, .keep = "unused")
  )

  expect_equal_lazy(
    mutate(test_pl, y = NULL, new = x + z, .keep = "none"),
    mutate(test_df, y = NULL, new = x + z, .keep = "none")
  )
})

test_that("argument .keep preserves overwritten grouping columns", {
  test_df <- tibble(
    x = c(1, 2, 3),
    y = c(4, 5, 6)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      group_by(x) |>
      mutate(x = x + 1, .keep = "unused") |>
      ungroup(),
    test_df |>
      group_by(x) |>
      mutate(x = x + 1, .keep = "unused") |>
      ungroup()
  )

  expect_equal_lazy(
    test_pl |>
      mutate(x = x + 1, .by = x, .keep = "none"),
    test_df |>
      mutate(x = x + 1, .by = x, .keep = "none")
  )
})

test_that("arguments .before and .after work", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length + Sepal.Width, .before = Sepal.Width),
    mutate(test_df, x = Sepal.Length + Sepal.Width, .before = Sepal.Width)
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, y = Sepal.Width, .after = Sepal.Width),
    mutate(test_df, x = Sepal.Length, y = Sepal.Width, .after = Sepal.Width)
  )

  expect_equal_lazy(
    mutate(test_pl, Sepal.Width = Sepal.Width * 2, .before = Sepal.Length),
    mutate(test_df, Sepal.Width = Sepal.Width * 2, .before = Sepal.Length)
  )

  expect_equal_lazy(
    mutate(
      test_pl,
      x = Sepal.Length,
      y = Species,
      .keep = "used",
      .before = Species
    ),
    mutate(
      test_df,
      x = Sepal.Length,
      y = Species,
      .keep = "used",
      .before = Species
    )
  )

  expect_equal_lazy(
    mutate(
      test_pl,
      x = Sepal.Length,
      y = Species,
      .keep = "unused",
      .before = Petal.Length
    ),
    mutate(
      test_df,
      x = Sepal.Length,
      y = Species,
      .keep = "unused",
      .before = Petal.Length
    )
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = NULL, .after = Sepal.Width),
    mutate(test_df, x = Sepal.Length, .before = NULL, .after = Sepal.Width)
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = Sepal.Width, .after = NULL),
    mutate(test_df, x = Sepal.Length, .before = Sepal.Width, .after = NULL)
  )
})

test_that("arguments .before and .after work for tidy-select", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = "Species"),
    mutate(test_df, x = Sepal.Length, .before = "Species")
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = 3),
    mutate(test_df, x = Sepal.Length, .before = 3)
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .after = last_col()),
    mutate(test_df, x = Sepal.Length, .after = last_col())
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = starts_with("Petal")),
    mutate(test_df, x = Sepal.Length, .before = starts_with("Petal"))
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .after = where(is.numeric)),
    mutate(test_df, x = Sepal.Length, .after = where(is.numeric))
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .before = starts_with("not found")),
    mutate(test_df, x = Sepal.Length, .before = starts_with("not found"))
  )

  expect_equal_lazy(
    mutate(test_pl, x = Sepal.Length, .after = starts_with("not found")),
    mutate(test_df, x = Sepal.Length, .after = starts_with("not found"))
  )
})

test_that("arguments .before and .after error consistently", {
  test_df <- as_tibble(iris)
  test_pl <- as_polars_lf(test_df)

  expect_snapshot_lazy(
    mutate(test_pl, x = Sepal.Length, .before = missing_col),
    error = TRUE
  )

  expect_snapshot_lazy(
    mutate(test_pl, x = Sepal.Length, .after = missing_col),
    error = TRUE
  )

  expect_snapshot_lazy(
    mutate(
      test_pl,
      x = Sepal.Length,
      .before = Sepal.Width,
      .after = Species
    ),
    error = TRUE
  )

  expect_snapshot_lazy(
    mutate(test_pl, Sepal.Width = Sepal.Width * 2, .before = missing_col),
    error = TRUE
  )
})

test_that("works with a local variable defined in a function", {
  foobar <- function(x) {
    local_var <- "a"
    x |> mutate(foo = local_var)
  }

  test_df <- tibble(chars = letters[1:3])
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    foobar(test_pl),
    foobar(test_df)
  )
})

test_that("ranges use local variables from the calling environment", {
  mutate_in_range <- function(data, lower, upper) {
    data |> mutate(in_range = x %in% lower:upper)
  }

  test_df <- tibble(x = 1:5)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate_in_range(test_df, 2, 4),
    mutate_in_range(test_pl, 2, 4)
  )
})

test_that("works with external data.frame/list elements", {
  test_df <- tibble(x = 1:3)
  test_pl <- as_polars_lf(test_df)
  external_df <- tibble(x = 1:2)

  expect_equal_lazy(
    test_pl |> mutate(foo = x %in% external_df$x),
    test_df |> mutate(foo = x %in% external_df$x)
  )

  expect_equal_lazy(
    test_pl |> mutate(foo = x %in% external_df[["x"]]),
    test_df |> mutate(foo = x %in% external_df[["x"]])
  )
})

test_that("empty expressions", {
  test_df <- tibble(grp = 1, x = 1)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(),
    test_df |> mutate()
  )
  expect_equal_lazy(
    test_pl |> mutate(.by = grp),
    test_df |> mutate(.by = grp)
  )
})

test_that("expressions can be unnamed, #425", {
  test_df <- tibble(x = 1, y = 2)
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    mutate(test_pl, mean(y)),
    mutate(test_df, mean(y))
  )
  expect_equal_lazy(
    mutate(test_pl, z = 3, mean(y)),
    mutate(test_df, z = 3, mean(y))
  )
  expect_equal_lazy(
    mutate(test_pl, mean(y), z = 3),
    mutate(test_df, mean(y), z = 3)
  )
})

Sys.setenv('TIDYPOLARS_TEST' = FALSE)
