# summary functions work without data arguments

    Code
      mutate(test_pl, maximum = max())
    Condition
      Warning:
      No non-missing arguments to `max()`; returning `-Inf`.
    Output
      shape: (3, 2)
      ┌─────┬─────────┐
      │ x   ┆ maximum │
      │ --- ┆ ---     │
      │ i32 ┆ f64     │
      ╞═════╪═════════╡
      │ 1   ┆ -inf    │
      │ 2   ┆ -inf    │
      │ 3   ┆ -inf    │
      └─────┴─────────┘
    Code
      mutate(test_pl, minimum = min())
    Condition
      Warning:
      No non-missing arguments to `min()`; returning `Inf`.
    Output
      shape: (3, 2)
      ┌─────┬─────────┐
      │ x   ┆ minimum │
      │ --- ┆ ---     │
      │ i32 ┆ f64     │
      ╞═════╪═════════╡
      │ 1   ┆ inf     │
      │ 2   ┆ inf     │
      │ 3   ┆ inf     │
      └─────┴─────────┘

# invalid na.rm arguments error

    Code
      summarize(test_pl, out = mean(x, na.rm = flag), .by = grp)
    Condition
      Error in `summarize()`:
      ! Error while running function `mean()` in Polars.
      x `na.rm` must be `TRUE` or `FALSE`, not a <polars_expr> object.

# var() doesn't work with `use = 'all.obs'`

    Code
      mutate(test_pl, foo = var(x, use = "all.obs"))
    Condition
      Error in `mutate()`:
      ! Error while running function `var()` in Polars.
      x tidypolars doesn't support `use = "all.obs"`.

# unique() works

    Code
      mutate(test_pl, foo = unique(y))
    Condition
      Error in `mutate()`:
      ! lengths don't match: can't broadcast Series 'foo' of length 4 to length 5

# trunc() works

    Code
      mutate(test_pl, foo = trunc("a"))
    Condition
      Error in `mutate()`:
      ! truncation ('to_zero') operation not supported for dtype `str` (expected: numeric)

# trunc() in tidypolars doesn't support Date/datetime

    Code
      mutate(test_pl, x = trunc(date, units = "secs"))
    Condition
      Warning:
      tidypolars doesn't know how to use some arguments of `trunc()`.
      i The following argument(s) will be ignored: "units".
      Error in `mutate()`:
      ! truncation ('to_zero') operation not supported for dtype `date` (expected: numeric)

---

    Code
      mutate(test_pl, x = trunc(datetime, units = "secs"))
    Condition
      Warning:
      tidypolars doesn't know how to use some arguments of `trunc()`.
      i The following argument(s) will be ignored: "units".
      Error in `mutate()`:
      ! truncation ('to_zero') operation not supported for dtype `datetime[ms]` (expected: numeric)

# sample() validates size

    Code
      mutate(test_pl, y = sample(x, size = 1.5))
    Condition
      Error in `mutate()`:
      ! Error while running function `sample()` in Polars.
      x `size` must be a positive integer.

# seq_len() works

    Code
      mutate(test_pl, y = seq_len(-1))
    Condition
      Error in `mutate()`:
      ! Error while running function `seq_len()` in Polars.
      x `length.out` must be a non-negative integer.

# anyNA() works

    Code
      mutate(test_pl, y = anyNA(x, recursive = TRUE))
    Condition
      Error in `mutate()`:
      ! Error while running function `anyNA()` in Polars.
      x Argument `recursive` is not supported by tidypolars.

# duplicated() validates fromLast

    Code
      mutate(test_pl, dup = duplicated(x, fromLast = 1))
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not the number 1.

---

    Code
      mutate(test_pl, dup = duplicated(x, fromLast = "TRUE"))
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not the string "TRUE".

---

    Code
      mutate(test_pl, dup = duplicated(x, fromLast = c(TRUE, FALSE)))
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not a logical vector.

