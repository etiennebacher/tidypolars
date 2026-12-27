# forcats functions error if input isn't an Enum

    Code
      mutate(test_pl, x = forcats::fct_rev(x))
    Condition
      Error in `mutate()`:
      ! `fct_rev()` only works on Polars Enum variables, not on type "cat".

---

    Code
      mutate(test_pl, x = forcats::fct_collapse(x, b = "a"))
    Condition
      Error in `mutate()`:
      ! `fct_collapse()` only works on Polars Enum variables, not on type "cat".

---

    Code
      mutate(test_pl, chr = forcats::fct_rev(chr))
    Condition
      Error in `mutate()`:
      ! `fct_rev()` only works on Polars Enum variables, not on type "str".

# forcats functions error on variables created in the same call

    Code
      mutate(test_pl, y = x, z = forcats::fct_rev(y))
    Condition
      Error in `mutate()`:
      ! Can't find the factor levels to use in `fct_rev()`.

