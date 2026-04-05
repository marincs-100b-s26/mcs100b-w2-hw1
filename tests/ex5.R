test = list(
  name = "ex5",
  cases = list(
    ottr::TestCase$new(
      name = "Ex5: fig2 value",
      code = {
        fig2 <- get0("fig2", envir = .GlobalEnv)
        testthat::expect_true(
          exists("fig2", envir = .GlobalEnv),
          label = "'fig2' not found — assign your answer to 'fig2'"
        )
        testthat::expect_equal(
          fig2, "relationship",
          label = "Hint: a scatter plot shows how one continuous variable changes relative to another continuous variable"
        )
      }
    )
  )
)
