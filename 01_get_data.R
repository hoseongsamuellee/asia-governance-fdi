# ============================================================
# 01_get_data.R
# Build the analysis panel: economic controls (World Bank API)
# + WGI governance estimates (Excel) joined on country-year
# ============================================================

library(tidyverse)
library(wbstats)
library(readxl)

# ----- Scope: 16 emerging/developing Asian economies, 2002-2022 -----
countries <- c("CHN","IND","IDN","MYS","THA","PHL","VNM","BGD",
               "PAK","LKA","KHM","MMR","MNG","NPL","LAO","KAZ")

# ----- 1. Economic controls + FDI from World Bank API -----
# (Governance codes removed: WGI is no longer served via the API after the
#  2025 reorganisation; wbstats was archived Aug 2025. Governance is read
#  from the WGI Excel file below instead.)
indicators <- c(
  fdi        = "BX.KLT.DINV.WD.GD.ZS",  # FDI net inflows, % of GDP (outcome)
  gdp_growth = "NY.GDP.MKTP.KD.ZG",     # GDP growth %
  gdp_pc     = "NY.GDP.PCAP.CD",        # GDP per capita (current US$)
  trade_open = "NE.TRD.GNFS.ZS",        # Trade, % of GDP
  gdp_total  = "NY.GDP.MKTP.CD"         # GDP (current US$) -> for log market size
)

raw <- wb_data(indicators,
               country = countries,
               start_date = 2002,
               end_date = 2022)

# ----- 2. Governance: read six WGI sheets, reshape to wide -----
sheets <- c("va", "pv", "ge", "rq", "rl", "cc")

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
  pivot_wider(names_from = dimension, values_from = estimate)

gov_scope <- gov_wide %>%
  filter(iso3c %in% countries, year >= 2002, year <= 2022)

# Integrity check: should be 16 countries
n_distinct(gov_scope$iso3c)

# ----- 3. Join governance onto economic controls (country-year) -----
panel <- raw %>%
  rename(year = date) %>%
  left_join(gov_scope, by = c("iso3c", "year"))

glimpse(panel)

# ----- 4. Save the assembled panel -----
write_csv(panel, "asia_governance_fdi_panel.csv")

