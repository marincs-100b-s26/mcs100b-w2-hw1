test = list(
  name = "ex3",
  cases = list(
    ottr::TestCase$new(
      name = "Ex3a: 'penguin_flippers' object exists",
      code = {
        testthat::expect_true(
          exists("penguin_flippers", envir = .GlobalEnv),
          label = "'penguin_flippers' not found — assign your result to 'penguin_flippers'"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex3b: penguin_flippers has required columns and no missing sex",
      code = {
        pf <- get0("penguin_flippers", envir = .GlobalEnv)
        testthat::expect_s3_class(pf, "data.frame")
        testthat::expect_equivalent(
          c("mean_flipper_length_cm", "sex", "species"),
          sort(names(pf)),
          label = "Expected columns: species, sex, mean_flipper_length_cm"
        )
        testthat::expect_equal(
          sum(is.na(pf$sex)),
          0L,
          label = "'sex' contains NA — exclude penguins with unknown sex"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex3c: mean_flipper_length_cm values are in centimeters with correct results",
      code = {
        pf <- get0("penguin_flippers", envir = .GlobalEnv)
        testthat::expect_equal(
          sum(pf$mean_flipper_length_cm > 100),
          0L,
          label = "Some mean flipper lengths are greater than 100 cm - check your conversion from mm (did you multiply by 10?)"
        )
        expected <- palmerpenguins::penguins |>
          dplyr::mutate(flipper_length_cm = flipper_length_mm / 10) |>
          dplyr::filter(!is.na(sex)) |>
          dplyr::group_by(species, sex) |>
          dplyr::summarize(
            mean_flipper_length_cm = mean(flipper_length_cm, na.rm = TRUE),
            .groups = "drop"
          )
        testthat::expect_equal(
          pf$mean_flipper_length_cm,
          expected$mean_flipper_length_cm,
          label = "Values in 'penguin_flippers' do not match expected means"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex3d: output is ungrouped",
      code = {
        pf <- get0("penguin_flippers", envir = .GlobalEnv)
        testthat::expect_false(
          dplyr::is_grouped_df(pf),
          label = "penguin_flippers is grouped - did you set .groups to 'drop'?"
        )
      }
    )
  )
)
