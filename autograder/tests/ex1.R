test = list(
  name = "ex1",
  cases = list(
    ottr::TestCase$new(
      name = "Ex1a: 'adelies' object exists",
      code = {
        testthat::expect_true(
          exists("adelies", envir = .GlobalEnv),
          label = "'adelies' not found — assign your result to 'adelies'"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex1b: adelies is a data frame with only Adelie penguins",
      code = {
        adelies <- get0("adelies", envir = .GlobalEnv)
        testthat::expect_s3_class(adelies, "data.frame")
        testthat::expect_equal(
          unique(as.character(adelies$species)),
          "Adelie",
          label = "All rows should be Adelie penguins"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex1c: adelies contains only penguins over 4 kg with correct row count",
      code = {
        adelies <- get0("adelies", envir = .GlobalEnv)
        testthat::expect_true(
          all(adelies$body_mass_g > 4000),
          label = "All rows should have body_mass_g > 4000 (more than 4 kg)"
        )
        testthat::expect_equal(
          nrow(adelies),
          nrow(dplyr::filter(palmerpenguins::penguins, species == "Adelie", body_mass_g > 4000)),
          label = "Unexpected number of rows — check your filter conditions"
        )
      }
    )
  )
)
