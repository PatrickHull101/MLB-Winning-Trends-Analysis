# MLB Winning Metrics Analysis (2000–2025)

## Project Overview

This project examines the statistical characteristics of successful Major League Baseball teams from 2000 through 2025. The goal is to identify which offensive and pitching metrics are most strongly associated with winning and determine how these relationships have changed over time.

As a baseball fan, I wanted to go beyond traditional statistics and use data analytics to better understand what separates successful teams from the rest of the league. I also conducted a case study on the Detroit Tigers to apply the findings to a specific organization.

## Interactive Tableau Dashboards

[View the Interactive Tableau Project](https://public.tableau.com/app/profile/patrick.hull1066/viz/MLBWinningMetricsAnalysis20002025/MLBWinning)

## Research Questions

- Which offensive and pitching metrics are most strongly associated with winning?
- How have the statistical characteristics of successful MLB teams changed since 2000?
- Can a smaller regression model maintain similar performance while reducing multicollinearity?
- Which teams exceeded or fell short of their model-estimated winning performance?
- What statistical strengths and weaknesses have characterized the Detroit Tigers in recent seasons?

## Dataset

The project uses historical team-level data from the Lahman Baseball Database.

- Time period: 2000–2025
- Seasons analyzed: 26
- MLB teams per season: 30
- Total team-season observations: 780

Data source: [Lahman Baseball Database – SABR](https://sabr.org/lahman-database/)

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, transformation, and statistical analysis |
| Pandas | Data manipulation and feature engineering |
| Matplotlib | Exploratory data visualization |
| Scikit-learn | Feature standardization and model evaluation |
| Statsmodels | Regression analysis and statistical inference |
| SQL / SQLite | Data querying and comparative analysis |
| Tableau | Interactive dashboards and data storytelling |
| Google Colab | Python development environment |
| GitHub | Project documentation and version control |

## Methodology

### 1. Data Cleaning and Preparation

- Filtered historical MLB records to include seasons from 2000 through 2025.
- Selected relevant offensive, pitching, and team performance statistics.
- Checked selected variables for missing values.
- Calculated team winning percentages.
- Converted counting statistics into per-game metrics to account for differences in season length.
- Created season-adjusted metrics to compare teams against their respective league averages.

### 2. Exploratory Data Analysis

- Examined correlations between baseball statistics and winning percentage.
- Compared statistical relationships across three historical periods:
  - 2000–2009
  - 2010–2019
  - 2020–2025
- Investigated differences between elite and non-elite teams.
- Conducted a sensitivity analysis excluding the shortened 2020 season.

### 3. SQL Analysis

Used SQLite to explore and compare historical team performance through:

- Filtering and aggregation
- Conditional logic using CASE statements
- GROUP BY and aggregate functions
- Common table expressions (CTEs)
- Window functions
- Historical period comparisons
- Season-adjusted team performance calculations

### 4. Statistical Modeling

Developed and evaluated three multiple linear regression models using different combinations of offensive and pitching metrics.

The models were trained using data from 2000–2019 and evaluated using data from 2020–2025.

Variance Inflation Factor (VIF) was used to identify multicollinearity and guide feature selection. Standardized regression coefficients were used to compare the relative statistical associations of individual metrics.

## Model Evaluation

| Model | Features | Training R² | Evaluation R² | Mean Absolute Win Error* |
|---|---:|---:|---:|---:|
| Original | 4 | 73.53% | 77.74% | 4.94 |
| Expanded | 10 | 86.01% | 83.39% | 4.28 |
| Reduced | 7 | 85.91% | 83.15% | 4.30 |

*Win error is expressed as a 162-game season equivalent.

The seven-feature model was selected as the final model because it maintained nearly the same evaluation performance as the expanded model while substantially reducing multicollinearity.

- Reduced the number of features by 30%.
- Decreased the maximum VIF from approximately 9.17 to 1.57.
- Reduced evaluation R² by only 0.24 percentage points.

## Key Findings

### Metrics Most Strongly Associated with Winning

| Rank | Metric | Standardized Coefficient |
|---:|---|---:|
| 1 | Earned Run Average | 0.6343 |
| 2 | Hits | 0.2958 |
| 3 | Home Runs | 0.2502 |
| 4 | Bases on Balls | 0.1481 |
| 5 | Bases on Balls Allowed | 0.0799 |
| 6 | Stolen Bases | 0.0462 |
| 7 | Batting Strikeouts | 0.0455 |

Earned run average had the strongest association with winning after accounting for the other selected metrics.

Positive coefficients represent favorable performance, including lower ERA, fewer walks allowed, and fewer batting strikeouts.

### Historical Trends

- ERA remained the strongest associated metric across all three historical periods in the original four-feature model.
- Home runs maintained a positive association with winning, although their standardized regression coefficient declined slightly across the three periods.
- Pitching strikeouts showed a positive individual correlation with winning but did not demonstrate a consistent independent association after controlling for the other original model variables.
- The relationship between stolen bases and winning was relatively weak in the individual correlation analysis but positive in the final multivariable model.

### Team Performance Relative to Model Estimates

The final regression model was fitted to the complete dataset to compare actual team performance with model-estimated performance.

Notable examples include:

- 2021 Seattle Mariners: approximately 14.4 wins above their fitted total.
- 2016 Texas Rangers: approximately 14.3 wins above their fitted total.
- 2024 Chicago White Sox: approximately 13.2 wins below their fitted total.

These differences identify teams whose actual results differed substantially from their statistical profiles.

## Detroit Tigers Case Study

The Detroit Tigers were selected for a more detailed analysis of historical performance and recent statistical trends.

Key observations include:

- Detroit exceeded its fitted winning percentage in six consecutive seasons from 2020 through 2025.
- Pitching was a major statistical strength in 2024, particularly ERA and walks allowed.
- Home runs and hits improved to above-average levels in 2025.
- Stolen bases and batting strikeouts remained areas of weakness relative to league averages in 2025.

## Dashboard Previews

### Dashboard 1: MLB Winning Metrics

![MLB Winning Metrics](Images/MLB_Winning.png)

### Dashboard 2: MLB Historical Trends

![MLB Historical Trends](Images/MLB_Historical_Trends.png)

### Dashboard 3: Detroit Tigers Case Study

![Detroit Tigers Case Study](Images/Detroit_Tigers_Case_Study.png)

## Repository Structure

| Folder | Contents |
|---|---|
| [Data](Data/) | Original and processed baseball datasets |
| [Python](Python/) | Jupyter notebook containing the Python analysis and statistical models |
| [SQL](SQL/) | SQL queries and comparative team analysis |
| [Tableau](Tableau/) | Tableau workbook and visualizations |
| [Images](Images/) | Dashboard preview images |

## Reproducing the Analysis

1. Download or clone this repository.
2. Open the Jupyter notebook in the Python folder using Google Colab or Jupyter Notebook.
3. Install the required Python libraries: pandas, matplotlib, scikit-learn, and statsmodels.
4. Make the required CSV files from the Data folder available in the notebook's working directory.
5. Run the notebook cells in order.
6. Import the processed dataset into SQLite as the mlb_teams table and execute the provided SQL queries.
7. Open the Tableau workbook or access the published interactive dashboards.

## Project Limitations

- Statistical associations do not establish causation.
- The models use completed-season statistics and are not intended to forecast preseason winning percentages.
- The evaluation period was also used for model comparison and selection, so it is not a completely independent final test set.
- Team-level statistics do not capture every factor affecting performance, such as injuries, roster changes, defensive positioning, and situational performance.
- Historical coefficient comparisons may be influenced by differences in statistical distributions across eras.
- Actual win differences are not adjusted for season length.

## Future Improvements

- Incorporate advanced metrics such as WAR, wRC+, FIP, and OPS+.
- Explore additional machine learning models.
- Develop a separate preseason forecasting model.
- Include player-level performance and payroll data.
- Evaluate model performance on additional future seasons.

## Data Attribution

This project uses the Lahman Baseball Database, available through the Society for American Baseball Research (SABR).

This database is copyright 1996-2025 by SABR, via generious donation from Sean Lahman.

[Original Data Source](https://sabr.org/lahman-database/)

[Original Database Documentation](https://github.com/myceliumdata/lahman-seed/blob/main/lahman_1871-2025_csv/readme2025.txt)

The original database and adapted datasets are distributed under the Creative Commons Attribution-ShareAlike 3.0 Unported License.

[Creative Commons Attribution-ShareAlike 3.0 License](https://creativecommons.org/licenses/by-sa/3.0/)

Data transformations include filtering, per-game calculations, season adjustments, statistical modeling, and aggregation.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw data preparation and SQL exploration to statistical modeling, model evaluation, and interactive dashboard development.

The analysis highlights the importance of evaluating baseball metrics together rather than relying solely on individual correlations. It also demonstrates how statistical modeling can provide additional context when evaluating historical team performance.

## Author

Patrick Hull

Data Science undergraduate | U.S. Air Force | Aspiring Data Analyst
