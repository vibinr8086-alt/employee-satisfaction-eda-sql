# Employee Satisfaction EDA with SQL

An exploratory analysis of employee satisfaction using MySQL. The project checks the data, summarizes satisfaction scores, and compares them across departments, job roles, tenure groups, overtime status, and attrition status.

## Files

- `employee_satisfaction_eda.sql` — ordered MySQL queries with comments explaining each step.
- The source CSV is not included. Load the dataset into a table named `hr_data` before running the queries.

## Analysis steps

1. Check row count and unique employee IDs.
2. Inspect imported columns and validate the four satisfaction score fields.
3. Summarize score counts and percentages.
4. Compare satisfaction across departments, job roles, tenure groups, and overtime status.
5. Compare attrition percentages and satisfaction patterns across employee groups.

## Selected findings

- The dataset contains 1,470 employee records with 1,470 unique employee IDs.
- Employees marked `Yes` for attrition had lower average scores across all four measures. The largest average gaps were in job satisfaction and environment satisfaction (0.31 points each).
- The percentage marked `Yes` for attrition was 30.5% in the overtime group and 10.4% in the non-overtime group.
- Sales Representatives had the highest observed job-role attrition percentage (39.8%; 33 of 83 employees). Research Directors had the lowest (2.5%; 2 of 80 employees).
- Employees marked `Yes` for attrition had a higher share of score-1 responses across all four satisfaction measures. The largest difference was in environment satisfaction (30.4% versus 17.2%).

These are descriptive patterns in this dataset. They do not prove that satisfaction, overtime, or job role caused attrition. Interpret percentages alongside group sizes, especially for smaller groups. Satisfaction values are treated as scores from 1 to 4 because the source file does not include labels explaining each score.

