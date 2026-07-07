library(tidyverse)
library(modelsummary)

# Scatterplot of FDI vs Rule of Law — INCLUDING Mongolia
panel <- read_csv("asia_governance_fdi_panel.csv")
glimpse(panel)
ggplot(panel, aes(x = rl, y = fdi)) +
  geom_point() +
  geom_smooth(method = "lm")

ggsave("figures/fdi_vs_rule_of_law_with_mongolia.png", width = 8, height = 5, dpi = 300)

# Ten HIGHEST FDI country-years
panel |>
  arrange(desc(fdi)) |>
  select(iso3c, year, fdi, rl) |>
  head(10)

# Ten LOWEST FDI country-years
panel |>
  arrange(fdi) |>
  select(iso3c, year, fdi, rl) |>
  head(10)

# Scatterplot of FDI vs Rule of Law — WITHOUT Mongolia
panel |>
  filter(iso3c != "MNG") |>
  ggplot(aes(x = rl, y = fdi)) +
  geom_point() +
  geom_smooth(method = "lm")

ggsave("figures/fdi_vs_rule_of_law_no_mongolia.png", width = 8, height = 5, dpi = 300)


# Boxplot of FDI by country — INCLUDING Mongolia
ggplot(panel, aes(x = iso3c, y = fdi)) +
  geom_boxplot()

ggsave("figures/fdi_by_country_with_mongolia.png", width = 10, height = 6, dpi = 300)


# Boxplot of FDI by country — EXCLUDING Mongolia
panel |>
  filter(iso3c != "MNG") |>
  ggplot(aes(x = iso3c, y = fdi)) +
  geom_boxplot()

ggsave("figures/fdi_by_country_no_mongolia.png", width = 10, height = 6, dpi = 300)


# Boxplot of FDI by country — EXCLUDING Mongolia, ordered by median FDI
panel |>
  filter(iso3c != "MNG") |>
  ggplot(aes(x = reorder(iso3c, fdi, FUN = median), y = fdi)) +
  geom_boxplot() +
  labs(
    x = "Country (ISO3 code)",
    y = "FDI (% of GDP)",
    title = "FDI inflows by country, 2002–2022 (excluding Mongolia)"
  )

ggsave("figures/fdi_by_country_ordered.png", width = 10, height = 6, dpi = 300)

# Regression 1: Rule of Law
model_rl <- lm(fdi ~ rl + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)

summary(model_rl)

# Regression 2: Control of Corruption
model_cc <- lm(fdi ~ cc + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)
summary(model_cc)

# Regression 3: Government Effectiveness
model_ge <- lm(fdi ~ ge + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)
summary(model_ge)

# Regression 4: Regulatory Quality
model_rq <- lm(fdi ~ rq + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)
summary(model_rq)

# Regression 5: Voice and Accountability
model_va <- lm(fdi ~ va + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)
summary(model_va)

# Regression 6: Political Stability
model_pv <- lm(fdi ~ pv + gdp_growth + gdp_pc + trade_open + log(gdp_total),
               data = panel)
summary(model_pv)

# Regression Table

models <- list(
  "Rule of Law"            = model_rl,
  "Control of Corruption"  = model_cc,
  "Govt Effectiveness"     = model_ge,
  "Regulatory Quality"     = model_rq,
  "Voice & Accountability" = model_va,
  "Political Stability"    = model_pv
)

modelsummary(
  models,
  stars = TRUE,
  gof_map = c("nobs", "r.squared", "adj.r.squared"),
  title = "Governance and FDI across 16 Asian economies, 2002–2022",
  output = "figures/regression_table.md"
)

