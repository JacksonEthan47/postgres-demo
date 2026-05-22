import psycopg2
import pandas as pd

# Step 1: Connect to Postgres
conn = psycopg2.connect(
    host="localhost",
    port=5432,
    database="housing_demo",
    user="postgres",
    password="devpassword"
)

# Step 2: Define the query
query = """
SELECT city,
       AVG(price)::NUMERIC(10,2) AS avg_sale_price,
       COUNT(*) AS sale_count
FROM listings
WHERE listing_type = 'sale'
GROUP BY city
ORDER BY avg_sale_price DESC;
"""

# Step 3: Run the query and load results into a DataFrame
df = pd.read_sql(query, conn)

# Step 4: Show the result
print(df)

# Step 5: Clean up the connection
conn.close()