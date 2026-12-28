# forcats functions error if input isn't an Enum

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! `fct_rev()` only works on Polars Enum variables, not on type "cat".

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! `fct_collapse()` only works on Polars Enum variables, not on type "cat".

---

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! `fct_rev()` only works on Polars Enum variables, not on type "str".

# forcats functions error on variables created in the same call

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! Can't find the factor levels to use in `fct_rev()`.

