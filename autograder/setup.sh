#!/usr/bin/env bash
set -e

apt-get update -qq

# System dependencies for R and tidyverse
apt-get install -y --no-install-recommends \
    r-base r-base-dev \
    libcurl4-openssl-dev libssl-dev libxml2-dev \
    libfontconfig1-dev libharfbuzz-dev libfribidi-dev \
    libfreetype6-dev libpng-dev libtiff5-dev libjpeg-dev

# Install R packages
Rscript -e "
options(repos = c(CRAN = 'https://cloud.r-project.org'))
install.packages(c('tidyverse', 'palmerpenguins', 'ottr', 'testthat', 'knitr', 'rlang'))
"
