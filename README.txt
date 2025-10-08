# Beauty Online Shop Analysis 
This project explores customer purchase behavior using SQL, Pandas, and Seaborn.
The dataset combines order, product, and customer data with performance metrics to reveal insights on sales trends, returns, and platform performance.

• This analysis was requested by management to identify:
- The most profitable products and platforms.
- Customer purchase behavior and product bundling trends.
- Seasonal patterns and return rates across Etsy, Amazon, and eBay.

• Questions
- Which products and platforms generate the most revenue and profit?
- When do sales peak (by weekday and month)?
- What product combinations are commonly bought together?
- Which platforms have higher fees or return rates?
- What trends suggest customer behavior patterns or bundling opportunities?

• Tools
- We used SQL to perform the main data analysis — aggregating orders, categories, and platforms.
- The same logic was then replicated in Pandas to reproduce the results for visualization in Seaborn.


• Results
- Most sales occur during mid-week and peak in summer.
- Customers frequently bundle Soap + Candle and Soap + Lotion together.
- The Amazon platform has the highest return rate.

• How to Run
1. Open `sql/Fugazi_scents.sql` in any SQL client and run queries.
2. Open `notebooks/fugazi_scents.ipynb` in Jupyter Notebook to run the Pandas analysis.