# n_distinct() works

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `n_distinct()` in Polars.
      x `...` is absent, but must be supplied.

# nth() work

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `nth()` in Polars.
      x `n` must have size 1, not size 2.

---

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `nth()` in Polars.
      x `n` must be a whole number, not `NA`.

---

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `nth()` in Polars.
      x `n` must be a whole number, not the number 1.5.

# nth() validates optional argument sizes and flags

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `nth()` in Polars.
      x `default` must have size 1, not size 2.

---

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! Invalid operation: cannot reshape array of size 3 into shape (1)

---

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `first()` in Polars.
      x `order_by` must have the same size as `x`, not size 1.

---

    Code
      compute(current)
    Condition
      Error in `summarize()`:
      ! Error while running function `last()` in Polars.
      x `na_rm` must be `TRUE` or `FALSE`, not `NA`.

# na_if() works

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! lengths don't match: zip node received non-equal length inputs

# lag() and lead() validate arguments

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `dplyr::lag()` in Polars.
      x `n` must be a whole number larger than or equal to 0, not the number -1.

# lag() and lead() error when default can't be cast to the type of x

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! conversion from `str` to `i32` failed in column 'scalar' for 1 out of 1 values: ["a"]
      Resolved plan until failure:
      ---> FAILED HERE RESOLVING 'with_columns' failed <---
      WITH_COLUMNS:
      [col("int").shift_and_fill([1.0, "a".strict_cast(Int32)]).alias("y")]
      DF ["int", "fct"]; PROJECT */2 COLUMNS
      This error occurred with the following context stack:
      [1] 'with_columns' failed

---

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! conversion from `str` to `i32` failed in column 'scalar' for 1 out of 1 values: ["1.5"]
      Resolved plan until failure:
      ---> FAILED HERE RESOLVING 'with_columns' failed <---
      WITH_COLUMNS:
      [col("int").shift_and_fill([-1.0, "1.5".strict_cast(Int32)]).alias("y")]
      DF ["int", "fct"]; PROJECT */2 COLUMNS
      This error occurred with the following context stack:
      [1] 'with_columns' failed

---

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! casting from i32 to cat is not supported.
      Instead of `.cast(Categorical`, use `.cat.to(Categorical)`.
      Resolved plan until failure:
      ---> FAILED HERE RESOLVING 'with_columns' failed <---
      WITH_COLUMNS:
      [col("fct").shift_and_fill([1.0, 1.strict_cast(Categorical)]).alias("y")]
      DF ["int", "fct"]; PROJECT */2 COLUMNS
      This error occurred with the following context stack:
      [1] 'with_columns' failed

# near() works

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! lengths don't match: zip node received non-equal length inputs

#  when_all() and when_any() work

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `when_any()` in Polars.
      x Argument `na_rm` is not supported by tidypolars.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `when_any()` in Polars.
      x Argument `size` is not supported by tidypolars.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `when_all()` in Polars.
      x Argument `na_rm` is not supported by tidypolars.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `when_all()` in Polars.
      x Argument `size` is not supported by tidypolars.

# replace_values() - basic usage

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `replace_values()` in Polars.
      x Can't supply both `...` and `from` / `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `replace_values()` in Polars.
      x Can't supply both `...` and `from` / `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `replace_values()` in Polars.
      x Specified `from` but not `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `replace_values()` in Polars.
      x Specified `to` but not `from`.

# recode_values() - basic usage

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `recode_values()` in Polars.
      x Can't supply both `...` and `from` / `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `recode_values()` in Polars.
      x Can't supply both `...` and `from` / `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `recode_values()` in Polars.
      x Specified `from` but not `to`.

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Error while running function `recode_values()` in Polars.
      x Specified `to` but not `from`.

