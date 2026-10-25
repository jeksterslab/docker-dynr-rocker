#!/bin/bash

set -e

# dynr from GitHub (built from source). Its R
# dependencies, Suggests included, come from its DESCRIPTION; its system
# libraries from apt.txt
git clone https://github.com/mhunter1/dynr.git

Rscript -e "remotes::install_deps('dynr', dependencies = TRUE, upgrade = 'never')"
cd dynr
./configure
make clean install
cd ..
rm -rf dynr

R -e "library(dynr)"

echo -e "\nInstall dynr, done!"
