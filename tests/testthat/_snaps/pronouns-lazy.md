# using dollar sign works

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! object 'bar' not found

---

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! not found: unable to find column "bar"; valid columns: ["x", "y", "z"]
      Resolved plan until failure:
      ---> FAILED HERE RESOLVING 'with_columns' <---
      DF ["x", "y", "z"]; PROJECT */3 COLUMNS

# using [[ sign works

    Code
      compute(current)
    Condition
      Error in `mutate()`:
      ! object 'bar' not found

---

    Code
      compute(current)
    Condition
      Error in `compute()`:
      ! not found: unable to find column "bar"; valid columns: ["x", "y", "z"]
      Resolved plan until failure:
      ---> FAILED HERE RESOLVING 'with_columns' <---
      DF ["x", "y", "z"]; PROJECT */3 COLUMNS

