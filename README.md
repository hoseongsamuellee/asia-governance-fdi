# asia-governance-fdi
Does governance quality predict FDI inflows across emerging Asia?

# Governance Quality and Foreign Direct Investment Across Emerging Asia

An independent empirical project examining whether governance quality predicts foreign direct investment (FDI) across 16 Asian economies from 2002–2022.

## Research question

Does better governance attract more foreign direct investment? And if so, which factor matters the most: rule of law, control of corruption, government effectiveness, regulatory quality, democratic voice, or political stability?

## Data

The analysis uses a panel of 16 emerging and developing Asian economies over 2002–2022 (336 country-year observations). Variables are drawn from two World Bank sources:

*Outcome and economic controls (World Development Indicators):*

- FDI net inflows (% of GDP)
- GDP growth (annual %)
- GDP per capita (current US$)
- Trade openness (trade as % of GDP)
- Total GDP (current US$; logged in the models)

*Governance (Worldwide Governance Indicators, scale ≈ −2.5 to +2.5):*

- Voice & accountability
- Political stability & absence of violence
- Government effectiveness
- Regulatory quality
- Rule of law
- Control of corruption

Data were assembled, cleaned, and merged in R. The full pipeline is reproducible from `01_get_data.R`, which outputs the analysis dataset `asia_governance_fdi_panel.csv`.

## Method

Because the six WGI dimensions are highly collinear, I estimate six separate OLS regressions, one per governance dimension, each controlling for GDP growth, GDP per capita, trade openness, and log total GDP. This isolates each dimension's association with FDI and allows comparison across dimensions. Models are estimated on 304 complete observations (32 country-years dropped due to missing data).

## Data analysis

FDI-to-GDP varies widely across the sample. Cambodia, Laos, and Kazakhstan attract the highest inflows relative to GDP, while Nepal, Pakistan, and Bangladesh sit at the low end.

![FDI by country, 2002–2022, excluding Mongolia](figures/fdi_by_country_ordered.png)

Mongolia is an extreme outlier: its FDI ranges from +44% to −37% of GDP, largely reflecting the boom and bust of the Oyu Tolgoi copper mine and the resource-nationalism disputes surrounding it. Because these swings dominate the sample, the descriptive figures exclude Mongolia, though it is retained in the regressions.

## Findings

The results challenge the hypothesis that "good governance attracts investment":

- Political stability is the only governance dimension with a positive and highly significant association with FDI, and its model has the highest explanatory power (R² = 0.28).
- Control of corruption, government effectiveness, and regulatory quality are all significantly negatively associated with FDI — economies scoring higher on these dimensions tend to attract less investment.
- Rule of law and voice & accountability show no statistically significant association once economic controls are included.
- The economic controls behave as expected: GDP growth and trade openness are strong positive predictors of FDI throughout.


+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | Rule of Law | Control of Corruption | Govt Effectiveness | Regulatory Quality | Voice & Accountability | Political Stability |
+================+=============+=======================+====================+====================+========================+=====================+
| (Intercept)    | 12.812**    | 7.964                 | 4.833              | 9.562*             | 15.038***              | 13.571**            |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (4.553)     | (4.859)               | (5.961)            | (4.837)            | (4.247)                | (4.122)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| rl             | -0.840      |                       |                    |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (0.712)     |                       |                    |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| gdp_growth     | 0.431***    | 0.406***              | 0.404***           | 0.413***           | 0.462***               | 0.370***            |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (0.084)     | (0.083)               | (0.084)            | (0.084)            | (0.084)                | (0.082)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| gdp_pc         | 0.000**     | 0.000***              | 0.000***           | 0.000***           | 0.000**                | 0.000               |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (0.000)     | (0.000)               | (0.000)            | (0.000)            | (0.000)                | (0.000)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| trade_open     | 0.030***    | 0.035***              | 0.037***           | 0.036***           | 0.027***               | 0.012+              |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (0.007)     | (0.007)               | (0.008)            | (0.008)            | (0.007)                | (0.007)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| log(gdp_total) | -0.604***   | -0.476**              | -0.327             | -0.508**           | -0.661***              | -0.474**            |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                | (0.168)     | (0.173)               | (0.214)            | (0.175)            | (0.162)                | (0.163)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| cc             |             | -2.334**              |                    |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                |             | (0.841)               |                    |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| ge             |             |                       | -2.029*            |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                |             |                       | (0.861)            |                    |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| rq             |             |                       |                    | -1.944*            |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                |             |                       |                    | (0.886)            |                        |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| va             |             |                       |                    |                    | 0.411                  |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                |             |                       |                    |                    | (0.462)                |                     |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| pv             |             |                       |                    |                    |                        | 1.928***            |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
|                |             |                       |                    |                    |                        | (0.440)             |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| Num.Obs.       | 304         | 304                   | 304                | 304                | 304                    | 304                 |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| R2             | 0.241       | 0.257                 | 0.252              | 0.250              | 0.240                  | 0.284               |
+----------------+-------------+-----------------------+--------------------+--------------------+------------------------+---------------------+
| R2 Adj.        | 0.228       | 0.244                 | 0.239              | 0.237              | 0.227                  | 0.272               |
+================+=============+=======================+====================+====================+========================+=====================+
| + p < 0.1, * p < 0.05, ** p < 0.01, *** p < 0.001                                                                                             |
+================+=============+=======================+====================+====================+========================+=====================+
Table: Governance and FDI across 16 Asian economies, 2002–2022

## Interpretation

In this sample of emerging Asian economies, foreign investment appears drawn to political stability and predictability rather than institutional quality or democratic accountability. This is consistent with resource-driven and labour-seeking FDI flowing into more stable economies (e.g. Cambodia, Laos, Kazakhstan) that offer predictable and easy access without strong institutions. The data analysis reinforced this: the highest-FDI economies tend to be smaller, faster-growing, lower-governance destinations, and the apparent bivariate relationship between rule of law and FDI dissolves once economic drivers are controlled for.

## Limitations

These are pooled OLS associations, not causal estimates. Reverse causality and omitted variables (e.g. Chinese investment flows) are plausible. The analysis also retains Mongolia, whose resource-driven FDI swings make it a substantial outlier; re-estimating the models without it would be a useful robustness check. Adding country fixed effects to isolate within-country variation is a further natural extension.

## Repository

- `01_get_data.R` — data assembly pipeline
- `02_analysis.R` — descriptive plots and regressions
- `asia_governance_fdi_panel.csv` — the cleaned panel dataset
- `figures/` — plots and regression table
