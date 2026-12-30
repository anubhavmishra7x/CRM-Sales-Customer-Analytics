CRM capstone - RAW data for the ETL course (Salesforce export)
==============================================================
These are the files exactly as Salesforce exported them. Do NOT edit them.

Account.csv              3,052 rows x  59 columns
Lead.csv                10,000 rows x  93 columns
Opportunity.csv          4,646 rows x  88 columns
Opportunity_Product.csv 10,000 rows x  23 columns
User.csv                    98 rows x 143 columns
country_region_map.csv     159 rows (lookup made by Sales Ops: raw country spelling -> standard country + region)

IMPORTANT
- The CSV files are saved in Windows-1252 (Western European) encoding, not UTF-8.
  In Power Query choose File Origin = 1252: Western European (Windows), or names like "Sheriff's Office" break.
- Dates are US format (month/day/year, e.g. 7/22/2015 2:31). Use Locale = English (United States) when you set the Date type.
- Money is text with $ and commas (e.g. "$1,234.00 "). Negative credit lines are in brackets, e.g. "($1,834.00)".


Project Site Link 

Copy this link and bookmark in broswer 

https://crm-ruddy-xi-99.vercel.app/
