# Load tidyverse and the palmer penguins dataset
library(tidyverse)
library(palmerpenguins)

# Create a data frame called big_adelies consisting of adelie penguins weighing
# more than 4kg

# SOLUTION
adelies <- filter(penguins,
                  species == "Adelie",
                  body_mass_g > 4000)

# Create a data frame called adelie_bill_by_island with the mean and maximum
# bill lengths of adelies within each island. Name the summary columns
# mean_bill_length_mm and max_bill_length_mm. Both summary columns should
# contain values (not missing).

# SOLUTION
adelie_bill_by_island <- adelies |>
  group_by(island) |>
  summarize(mean_bill_length_mm = mean(bill_length_mm, na.rm = TRUE),
            max_bill_length_mm = max(bill_length_mm, na.rm = TRUE))

# Create a data frame called penguin_flippers that COMPLETE THIS PROMPT

# SOLUTION
penguin_flippers <- penguins |>
  mutate(flipper_length_cm = flipper_length_mm / 10) |>
  filter(!is.na(sex)) |>
  group_by(species, sex) |>
  summarize(mean_flipper_length_cm = mean(flipper_length_cm, na.rm = TRUE),
            .groups = "drop")

# Does the following figure depict a _distribution_ or a _relationship_? Answer
# by creating a variable called fig1 that contains the value "distribution" or
# "relationship".
ggplot(penguins, aes(x = bill_depth_mm)) +
  geom_histogram(binwidth = 0.5) +
  theme_classic()

# Does the following figure depict a _distribution_ or a _relationship_?  Answer
# by creating a variable called fig2 that contains the value "distribution" or
# "relationship".
ggplot(penguins, aes(x = sex, y = flipper_length_mm)) +
  geom_boxplot() +
  theme_classic()

# Add an aesthetic to this figure to indicate the species using color and shape.
ggplot(penguins, aes(x = body_mass_g, y = flipper_length_mm)) +
  geom_point() +
  theme_classic()




