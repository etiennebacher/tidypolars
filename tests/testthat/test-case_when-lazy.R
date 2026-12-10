### [GENERATED AUTOMATICALLY] Update test-case_when.R instead.

Sys.setenv('TIDYPOLARS_TEST' = TRUE)

test_that("basic behavior works", {
  test_df <- tibble(
    x1 = c("a", "a", "b", "a", "c"),
    x2 = c(2, 1, 5, 3, 1),
    value = sample.int(5)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(x1 == 'a' ~ "foo", x2 == 3 ~ "bar", .default = "hi there")
      ),
    test_df |>
      mutate(
        y = case_when(x1 == 'a' ~ "foo", x2 == 3 ~ "bar", .default = "hi there")
      )
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = dplyr::case_when(
          x1 == 'a' ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      ),
    test_df |>
      mutate(
        y = dplyr::case_when(
          x1 == 'a' ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      )
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(
          x1 %in% 'a' ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      ),
    test_df |>
      mutate(
        y = case_when(
          x1 %in% 'a' ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      )
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(
          x1 %in% 'a' & x2 == 2 ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      ),
    test_df |>
      mutate(
        y = case_when(
          x1 %in% 'a' & x2 == 2 ~ "foo",
          x2 == 3 ~ "bar",
          .default = "hi there"
        )
      )
  )
})

test_that("if no .default, NA is used", {
  test_df <- tibble(
    x1 = c("a", "a", "b", "a", "c"),
    x2 = c(2, 1, 5, 3, 1),
    value = sample.int(5)
  )
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(x1 == 'a' ~ "foo", x2 == 3 ~ "bar")
      ),
    test_df |>
      mutate(
        y = case_when(x1 == 'a' ~ "foo", x2 == 3 ~ "bar")
      )
  )
})

test_that("evaluation of external objects works", {
  test_df <- tibble(
    x1 = c("a", "a", "b", "a", "c"),
    x2 = c(2, 1, 5, 3, 1),
    value = sample.int(5)
  )
  test_pl <- as_polars_lf(test_df)
  foo <- "a"
  foo2 <- "b"

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(x1 %in% foo ~ "foo", x1 %in% foo2 ~ "foo2", .default = x1)
      ),
    test_df |>
      mutate(
        y = case_when(x1 %in% foo ~ "foo", x1 %in% foo2 ~ "foo2", .default = x1)
      )
  )
})

test_that("missing values in %in% conditions work", {
  test_df <- tibble(x = c("a", NA_character_, "b"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    # jarl-ignore equals_na: Test intentional %in% expressions
    test_pl |> mutate(y = case_when(x %in% NA ~ 1L, .default = 2L)),
    # jarl-ignore equals_na: Test intentional %in% expressions
    test_df |> mutate(y = case_when(x %in% NA ~ 1L, .default = 2L))
  )

  expect_equal_lazy(
    test_pl |>
      mutate(
        y = case_when(x %in% c("a", NA_character_) ~ 1L, .default = 2L)
      ),
    test_df |>
      mutate(
        y = case_when(x %in% c("a", NA_character_) ~ 1L, .default = 2L)
      )
  )
})

test_that("NA_character_ can be used as a value", {
  test_df <- tibble(x = c("a", NA_character_, "b"))
  test_pl <- as_polars_lf(test_df)

  expect_equal_lazy(
    test_pl |> mutate(y = case_when(x == "a" ~ NA_character_, .default = x)),
    test_df |> mutate(y = case_when(x == "a" ~ NA_character_, .default = x))
  )
  expect_equal_lazy(
    test_pl |> mutate(y = case_when(x == "a" ~ "z", .default = NA_character_)),
    test_df |> mutate(y = case_when(x == "a" ~ "z", .default = NA_character_))
  )
})

test_that("some errors", {
  test_df <- tibble(
    x1 = c("a", "a", "b", "a", "c"),
    x2 = c(2, 1, 5, 3, 1),
    value = sample.int(5)
  )
  test_pl <- as_polars_lf(test_df)

  expect_both_error(
    test_pl |> mutate(y = case_when("a" ~ "b")),
    test_df |> mutate(y = case_when("a" ~ "b"))
  )
  expect_both_error(
    test_pl |> mutate(y = case_when(x1 == "a" ~ NULL)),
    test_df |> mutate(y = case_when(x1 == "a" ~ NULL))
  )
  expect_both_error(
    test_pl |> mutate(y = case_when(NULL ~ "a")),
    test_df |> mutate(y = case_when(NULL ~ "a"))
  )
  expect_both_error(
    test_pl |> mutate(y = case_when(x1 == "a" ~ character(0))),
    test_df |> mutate(y = case_when(x1 == "a" ~ character(0)))
  )
  expect_both_error(
    test_pl |> mutate(y = case_when(character(0) ~ "a")),
    test_df |> mutate(y = case_when(character(0) ~ "a"))
  )
})

Sys.setenv('TIDYPOLARS_TEST' = FALSE)
