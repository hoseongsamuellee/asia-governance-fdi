library(tidyverse)
library(readxl)

# Read just the 'va' sheet first, to confirm it works
va <- read_excel("wgidataset_with_sourcedata-2025.xlsx", sheet = "va")
glimpse(va)

# The six sheet names (one per governance dimension)
sheets <- c("va", "pv", "ge", "rq", "rl", "cc")

# Read all six, keep only the 3 columns we need, stack into one long table
gov_long <- map_dfr(sheets, function(s) {
  read_excel("wgidataset_with_sourcedata-2025.xlsx", sheet = s) %>%
    select(
      iso3c     = `Economy (code)`,
      year      = Year,
      dimension = `Governance dimension`,
      estimate  = `Governance estimate (approx. -2.5 to +2.5)`
    )
})

gov_wide <- gov_long %>%
  pivot_wider(
    names_from  = dimension,   # take values in 'dimension' (va, pv, ge...) -> column names
    values_from = estimate     # fill those columns with the 'estimate' values
  )

glimpse(gov_wide)


# Your 16 countries and year range (same as the economic pull)
countries <- c("CHN","IND","IDN","MYS","THA","PHL","VNM","BGD",
               "PAK","LKA","KHM","MMR","MNG","NPL","LAO","KAZ")

gov_scope <- gov_wide %>%
  filter(iso3c %in% countries, year >= 2002, year <= 2022)

# Check: did we get all 16 countries?
n_distinct(gov_scope$iso3c)
sort(unique(gov_scope$iso3c))

write_csv(panel, "asia_governance_fdi_panel.csv")


