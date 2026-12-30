import pandas as pd
from db_utils import get_connection

# Connect to database
conn = get_connection()

try:
    query = """
    SELECT
        contract,
        COUNT(*) AS total_customers,
        AVG(monthly_charges) AS average_monthly_charges,
        SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
    FROM customers
    GROUP BY contract;
    """

    # Extract data
    df = pd.read_sql_query(query, conn)

    # Save extracted data
    output_path = "data/processed/customer_summary.csv"
    df.to_csv(output_path, index=False)

    print("Customer summary extracted successfully!")
    print(df)

finally:
    conn.close()