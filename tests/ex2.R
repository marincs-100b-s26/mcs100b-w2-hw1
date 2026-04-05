test = list(
  name = "ex2",
  cases = list(
    ottr::TestCase$new(
      name = "Ex2a: 'adelie_bill_by_island' object exists",
      code = {
        testthat::expect_true(
          exists("adelie_bill_by_island", envir = .GlobalEnv),
          label = "'adelie_bill_by_island' not found — assign your result to 'adelie_bill_by_island'"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex2b: adelie_bill_by_island has required columns with no missing values",
      code = {
        abbi <- get0("adelie_bill_by_island", envir = .GlobalEnv)
        testthat::expect_s3_class(abbi, "data.frame")
        testthat::expect_true(
          "island" %in% names(abbi),
          label = "Expected a column named 'island'"
        )
        testthat::expect_true(
          "mean_bill_length_mm" %in% names(abbi),
          label = "Expected a column named 'mean_bill_length_mm'"
        )
        testthat::expect_true(
          "max_bill_length_mm" %in% names(abbi),
          label = "Expected a column named 'max_bill_length_mm'"
        )
        testthat::expect_equal(
          sum(is.na(abbi$mean_bill_length_mm)),
          0L,
          label = "'mean_bill_length_mm' contains NA — use na.rm = TRUE"
        )
        testthat::expect_equal(
          sum(is.na(abbi$max_bill_length_mm)),
          0L,
          label = "'mean_bill_length_mm' contains NA — use na.rm = TRUE"
        )
      }
    ),
    ottr::TestCase$new(
      name = "Ex2c: adelie_bill_by_island has correct values",
      code = {
        abbi <- get0("adelie_bill_by_island", envir = .GlobalEnv)
        adelies <- get0("adelies", envir = .GlobalEnv)
        expected <- adelies |>
          dplyr::group_by(island) |>
          dplyr::summarize(
            mean_bill_length_mm = mean(bill_length_mm, na.rm = TRUE),
            max_bill_length_mm  = max(bill_length_mm,  na.rm = TRUE)
          )
        testthat::expect_equal(
          dplyr::arrange(abbi, island),
          dplyr::arrange(expected, island),
          label = "Values in 'adelie_bill_by_island' do not match expected means and maxima"
        )
      }
    )
  )
)
