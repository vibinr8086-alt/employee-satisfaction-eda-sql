# Employee Satisfaction EDA with MySQL

This project uses ordered MySQL queries to explore satisfaction-score distributions and compare observed patterns across department, role, tenure, overtime, and attrition groups.

## Data and findings

The analysis describes 1,470 employee records and 1,470 unique employee IDs. The recorded attrition share is 30.5% among employees with overtime and 10.4% among employees without overtime. Sales Representatives have the highest observed role-level attrition share (33 of 83, 39.8%). These are descriptive associations; they do not show that overtime, role, or satisfaction caused attrition.

The source CSV is not included. The four satisfaction fields are treated as scores from 1 to 4 because source labels were unavailable.

## Run the SQL

1. Load the source dataset into MySQL as `hr_data`.
2. Open `employee_satisfaction_eda.sql` in MySQL Workbench or another MySQL client.
3. Execute the statements in order and review the comments, counts, and group denominators.

## Files

- `employee_satisfaction_eda.sql` — documented MySQL analysis.
- `query preview/` — screenshots of selected query results.
