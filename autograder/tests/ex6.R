test = list(
  name = "ex6",
  cases = list(
    ottr::TestCase$new(
      name = "Ex6a: 'p_mass_flipper' is a ggplot object",
      code = {
        testthat::expect_true(
          exists("p_mass_flipper", envir = .GlobalEnv),
          label = "'p_mass_flipper' not found — assign your result to 'p_mass_flipper'"
        )
        p_mass_flipper <- get0("p_mass_flipper", envir = .GlobalEnv)
        testthat::expect_true(inherits(p_mass_flipper, "ggplot"))
      }
    ),
    ottr::TestCase$new(
      name = "Ex6b: p_mass_flipper maps both color and shape to species",
      code = {
        p_mass_flipper <- get0("p_mass_flipper", envir = .GlobalEnv)
        testthat::expect_false(is.null(p_mass_flipper),
                               label = "'p_mass_flipper' not found")
        aes_names <- names(p_mass_flipper$mapping)
        testthat::expect_true(
          "colour" %in% aes_names || "color" %in% aes_names,
          label = "p_mass_flipper should map color to species"
        )
        testthat::expect_true(
          "shape" %in% aes_names,
          label = "p_mass_flipper should map shape to species"
        )
        colour_var <- p_mass_flipper@mapping[["colour"]] |>
          rlang::as_name()
        shape_var  <- p_mass_flipper@mapping[["shape"]] |>
          rlang::as_name()
        testthat::expect_equal(
          colour_var, "species",
          label = "color aesthetic should be mapped to 'species'"
        )
        testthat::expect_equal(
          shape_var, "species",
          label = "shape aesthetic should be mapped to 'species'"
        )
      }
    )
  )
)
