# =============================================================================
# install_packages.R
# 
# Content:  Package Installation for Advanced Topics in Spatial Data
#           Summer School for Women in Political Methodology 2026
# 
# Version:  July 24 2026
# =============================================================================

# --- Task ---------------------------------------------------------------------
# Please run this script in full before the course starts.
# If a package fails to install, note the error message and contact us.
# =============================================================================


# --- Notes on System Dependencies ---------------------------------------------
# terra / sf : these packages depend on C++ libraries (GDAL, GEOS, PROJ).
#              On Windows, CRAN ships pre-compiled binaries that bundle
#              those libraries, so no extra software is needed.
#              On macOS/Linux you may need to install them via Homebrew or
#              your system package manager.
# =============================================================================


# --- CRAN Packages ------------------------------------------------------------

if (!requireNamespace("easypackages", quietly = TRUE)) install.packages("easypackages")
library(easypackages)


# Geospatial core
easypackages::packages(
  "sf",             # Simple Features: vector data
  "terra",          # Raster data
  "tidyterra",      # tidyverse integration for terra
  "exactextractr"   # Fast raster extraction for polygons
)

# Spatial statistics
easypackages::packages(
  "spdep",          # Spatial dependence (weights, autocorrelation tests)
  "sfdep",          # tidyverse-compatible interface to spdep
  "spatialreg"      # Spatial regression models (SLX, SAR, SEM)
)

# Data manipulation
easypackages::packages(
  "dplyr",          # Data wrangling
  "tidyr",          # Data tidying (pivot_longer, unnest)
  "tibble",         # Modern data frames
  "readr",          # Fast data import
  "magrittr",       # Pipe operators (%$%)
  "glue"            # String interpolation for URLs
)

# Visualization
easypackages::packages(
  "ggplot2",        # Grammar of graphics
  "ggpattern"       # Patterned geoms (weight matrix illustration)
)
