ApexPlanet Data Analytics Internship – Task 1



Foundational Setup \& Exploratory Data Analysis (EDA)



Project Overview



This project was completed as part of the ApexPlanet Software Pvt. Ltd. Data Analytics Internship.



The objective is to understand, clean, preprocess, and perform Exploratory Data Analysis (EDA) on the IBM Telco Customer Churn dataset using Python.



Dataset Information



\- Dataset: IBM Telco Customer Churn

\- Total Records: 7,043

\- Total Columns: 21

\- Target Variable: Churn

\- Tools: Python, Jupyter Notebook



Technologies and Libraries



\- Python

\- Pandas

\- NumPy

\- Matplotlib

\- Seaborn

\- Jupyter Notebook

\- Git and GitHub



Project Structure



apexplanet-data-analytics/

│

├── data/

│   ├── raw/

│   │   └── Telco-Customer-Churn.csv

│   │

│   └── processed/

│       └── cleaned\_telco\_churn.csv

│

├── notebooks/

│   ├── 01\_Data\_Understanding.ipynb

│   ├── 02\_Data\_Cleaning\_Preprocessing.ipynb

│   └── 03\_Exploratory\_Data\_Analysis.ipynb

│

├── README.md

└── .gitignore



Tasks Completed



1\. Environment Setup



\- Installed and configured Anaconda and Python.

\- Installed required data analytics libraries.

\- Set up Jupyter Notebook.

\- Created the project folder structure.

\- Initialized Git and connected the project to GitHub.



2\. Data Understanding



\- Loaded and explored the dataset using Pandas.

\- Examined dataset shape, columns, and data types.

\- Generated descriptive statistics.

\- Checked missing values and duplicates.



3\. Data Cleaning and Preprocessing



\- Handled 11 blank values in TotalCharges.

\- Converted TotalCharges into numeric format.

\- Filled the 11 missing values with 0 because those customers had zero tenure.

\- Checked and verified duplicate records.

\- Converted categorical columns into appropriate data types.

\- Renamed columns using snake\_case.

\- Saved the cleaned dataset.



4\. Exploratory Data Analysis



\- Generated statistical summaries.

\- Created histograms, boxplots, and bar charts.

\- Created scatter plots and a correlation heatmap.

\- Analyzed churn patterns based on contract type, internet service, and customer tenure.



Key Findings



1\. Contract Type: Month-to-month customers have the highest churn rate (42.71%), while two-year contract customers have the lowest (2.83%).



2\. Internet Service: Fiber optic customers have the highest churn rate (41.89%) compared with DSL (18.96%) and customers without internet service (7.40%).



3\. Customer Tenure: Customers who churned had an average tenure of 17.98 months, compared with 37.57 months for customers who stayed.



Conclusion



Exploratory Data Analysis revealed that contract type, internet service category, and customer tenure are important factors associated with customer churn.



This project provided practical experience in Python programming, data cleaning, data visualization, statistical analysis, and GitHub version control.



How to Run the Project



1\. Clone this repository:

&#x20;  "git clone https://github.com/manoj141005-sketch/apexplanet-data-analytics.git"



2\. Open the project folder.



3\. Install the required libraries:

&#x20;  "pip install pandas numpy matplotlib seaborn jupyter"



4\. Launch Jupyter Notebook:

&#x20;  "jupyter notebook"



5\. Open and execute the notebooks in numerical order.



\---



Internship: ApexPlanet Software Pvt. Ltd.

Task: Task 1 – Foundational Setup \& Exploratory Data Analysis (EDA)

Task 2: SQL & Data Extraction

Objective

Master SQL queries for data extraction, transformation, aggregation, and Python database integration.

Tools & Technologies

- Python
- SQLite
- SQL
- Pandas
- Jupyter Notebook

Work Completed

- Created an SQLite database and imported 7,043 customer records.
- Practised SELECT, WHERE, ORDER BY, LIMIT, GROUP BY and HAVING.
- Implemented INNER JOIN and LEFT JOIN.
- Practised subqueries and Common Table Expressions (CTEs).
- Used window functions: ROW_NUMBER, RANK, LAG and LEAD.
- Created SQL views and indexes.
- Analysed query execution using EXPLAIN QUERY PLAN.
- Connected Python to SQLite using sqlite3.
- Executed SQL queries using Pandas.
- Implemented parameterized queries to prevent SQL injection.
- Created reusable database connection utilities.
- Automated customer summary extraction into CSV.

Project Files

- "sql/task2_customer_analysis.sql"
- "scripts/db_utils.py"
- "scripts/extract_customer_summary.py"
- "notebooks/04_SQL_and_Data_Extraction.ipynb"
- "data/processed/customer_summary.csv"

Dataset

IBM Telco Customer Churn dataset containing 7,043 customer records and 21 columns.

Outcome

Successfully performed SQL-based customer analysis and integrated Python with SQLite for automated data extraction.