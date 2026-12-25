# Global_Export_Import_and_Tariff_Analysis__1988_2021

A data analysis project on 34 years of world trade, using Python, SQL and Power BI.

World Trade Dashboard

# Objective
How did world trade grow?
Who are the top partner countries?
How did tariffs change?
In which years did exports fall?

# Tools
Tool	Use
Python (Pandas, Matplotlib)	Data cleaning and analysis
MySQL	Business questions
Power BI (DAX)	Dashboard

# Data Cleaning
 - Removed extra spaces from names.
 - Checked for duplicate rows (none found).
 - Removed four columns with only one value, and one duplicate growth column.
 - Filled the few missing tariff values with the column median.
 - Kept missing World Growth (%) values empty.
 - Added a Type column (Country, Region, World, Other) to avoid double counting.
 - Added export, import and trade balance columns in billion US$.

# SQL Analysis

Top partners, yearly fall in exports, number one partner of each year, country share and trade gaps. Concepts used: GROUP BY, HAVING, CTE, LAG, RANK, subquery and CASE.

# Key Insights

 - World exports grew from about US$785 billion (1988) to US$24.2 trillion (2021).
 - The biggest falls were in 2009 (-21.6%), 2015 (-12.6%) and 2020 (-6.5%).
 - In 2021, the top partner countries were the United States, China and Germany.
 - The applied tariff (AHS weighted average) fell from 14.1% (1990) to 3.8% (2021).
