# Student Tech Spending and Career Preferences Analysis

Mini-project for the Applied Computing using R course (Academic Year 2026/2027).

## What it does
- Imports and merges two CSV datasets on `student_id`
- Handles missing values (`na.rm = TRUE`) and reports NA counts per column
- Descriptive statistics (mean, median, variance, SD, IQR, range, 5-number summary)
- Visualizations: histograms, boxplots and categorical bar charts
- Chi-square test of independence between preferred career track and internship completion, with expected counts and Cramer's V

## Key result
chi2(3, N = 99) = 4.58, p = .205, Cramer's V = .22. No statistically significant association between preferred career track and internship completion.

## Files
- `student_analysis.R`: full R script
- `Student_Tech_Spending_Numeric.csv`, `Student_Career_Preferences_Categorical.csv`: datasets
- `plots/`: generated figures

## How to run
1. Put the script and both CSV files in the same folder.
2. Set it as the working directory in RStudio.
3. Run the script (Ctrl + A, then Ctrl + Enter).

## Author
Yousef Farouk Abdelhalim Ebrahim
