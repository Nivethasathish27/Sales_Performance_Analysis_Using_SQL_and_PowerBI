🧾 README: Sales Performance Analysis Project
📘 Project Title

Sales Performance Analysis Using SQL and Power BI

🧩 Project Overview

This project focuses on analyzing and visualizing sales performance using data stored in a MySQL database.
The analysis identifies key business insights such as top-performing products, regional revenue distribution, and monthly sales trends.
Power BI is used to build an interactive dashboard connected directly to the SQL database.

⚙️ Tools & Technologies Used

1. MySQL Server – for data storage and SQL queries.

2. MySQL Workbench – for database design and query execution.

3. Power BI Desktop – for data visualization and dashboard creation.

4. ODBC Connector – to connect Power BI with MySQL database.

🧠 SQL Workflow

Database Creation:
Created a database Sales_DB with four main tables:

1. Customers.

2. Products.

3. Sales.

4. Salesperson.

Data Relationships:

Sales linked to Customers and Products via foreign keys.

Each customer and salesperson belongs to a specific region.

Key SQL Queries:

1. Regional sales performance.

2. Top products by revenue.

3. Category-wise sales.

4. Customer total spending.

📊 Power BI Dashboard
Visuals Included
Visual	Description
🗺️ Map Chart         	Regional sales performance using Region & Total Sales
📊 Bar Chart	       Top 5 products by revenue
🍩 Donut Chart	       Category-wise sales distribution
📈 Line Chart	       Monthly sales trend
💳 Card Visuals	       Total Sales, Total Quantity, Avg. Order Value.

Interactivity

1. Added Slicers for Month, Region, Category, and Product.

2. Implemented Bookmarks and Tooltips for detailed insights.

3. Created DAX measures for total sales and average order value.

💡 Key Insights

1. South region generated the highest revenue.

2. Electronics category leads in total sales.

3. Product “Laptop” is the top-selling item by revenue.

4. Consistent sales growth from January to April 2024.

🧾 Final Deliverables

1. SQL Script → Sales_Performance_Analysis_Project.sql.

2. Power BI Dashboard → Dashboard.pbix.

3. README Documentation → README.md

🏁 Conclusion

This project demonstrates end-to-end data analysis — from database design and SQL querying to Power BI visualization.
It highlights strong data modeling, DAX usage, and storytelling through interactive dashboards.