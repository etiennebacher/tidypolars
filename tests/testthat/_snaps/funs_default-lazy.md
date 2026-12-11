# summary functions work without data arguments

    Code
      compute(current)
    Condition
      Warning:
      No non-missing arguments to `max()`; returning `-Inf`.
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
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `mean()` in Polars.
      x `na.rm` must be `TRUE` or `FALSE`, not a <polars_expr> object.

# var() doesn't work with `use = 'all.obs'`

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `var()` in Polars.
      x tidypolars doesn't support `use = "all.obs"`.

# unique() works

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! lengths don't match: zip node received non-equal length inputs

# trunc() works

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! truncation ('to_zero') operation not supported for dtype `str` (expected: numeric)

# trunc() in tidypolars doesn't support Date/datetime

    Code
      compute(current)
    Condition
      Warning:
      tidypolars doesn't know how to use some arguments of `trunc()`.
      i The following argument(s) will be ignored: "units".
      Error in `compute()`:
      ! truncation ('to_zero') operation not supported for dtype `date` (expected: numeric)

---

    Code
      compute(current)
    Condition
      Warning:
      tidypolars doesn't know how to use some arguments of `trunc()`.
      i The following argument(s) will be ignored: "units".
      Error in `compute()`:
      ! truncation ('to_zero') operation not supported for dtype `datetime[ms]` (expected: numeric)

# sample() validates size

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `sample()` in Polars.
      x `size` must be a positive integer.

# seq_len() works

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `seq_len()` in Polars.
      x `length.out` must be a non-negative integer.

# anyNA() works

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `anyNA()` in Polars.
      x Argument `recursive` is not supported by tidypolars.

# duplicated() validates fromLast

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not the number 1.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not the string "TRUE".

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `duplicated()` in Polars.
      x `fromLast` must be `TRUE` or `FALSE`, not a logical vector.

