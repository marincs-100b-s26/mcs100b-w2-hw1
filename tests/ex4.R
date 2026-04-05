test = list(
  name = "ex4",
  cases = list(
    ottr::TestCase$new(
      name = "Ex4: fig1 value",
      code = {
        fig1 <- get0("fig1", envir = .GlobalEnv)
        testthat::expect_true(
          exists("fig1", envir = .GlobalEnv),
          label = "'fig1' not found — assign your answer to 'fig1'"
        )
        testthat::expect_equal(
          fig1, "distribution",
          label = "Hint: a histogram shows the spread of a single variable"
        )
      }
    )
  )
)
