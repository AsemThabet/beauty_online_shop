
-- Identify the best-selling products vs. slow movers (by units and by revenue).
select product_name, sum(quantity - units_returned), sum(unit_price * (quantity - units_returned)) as net_sales
from fugazi_scents
group by product_name;

-- Compare platform performance: 
-- total revenue, average margin per unit, and return rates. 
select 
	platform, 
	SUM(net_revenue - unit_price * units_returned) AS total_net_revenue,
	round(sum(net_revenue - unit_price * units_returned) / SUM(quantity - units_returned), 2) AS avg_net_revenue_per_unit,
	concat('%', 100 * round(sum(units_returned) / sum(quantity),2)) as return_rates
from fugazi_scents
group by platform
order by return_rates desc;

-- Highlight revenue insights: 
-- Which platform + product combinations bring in the highest net revenue?
select platform, product_name, SUM(net_revenue - unit_price * units_returned) AS total_net_revenue
from fugazi_scents
group by product_name, platform
order by total_net_revenue desc
limit 10;

-- Where are we losing margin due to high fees?
select 
    platform,
	round(100.0 * SUM(total_fees) / SUM(unit_price * quantity),2) AS fee_percentage
from beauty_shop
group by platform
order by fee_percentage desc;

-- How often do customers buy more than one unit
SELECT 
CONCAT('%', ROUND(100.0 * SUM(CASE WHEN quantity > 1 THEN 1 ELSE 0 END) 
/ COUNT(*), 2)) AS ratio_multi_vs_all
FROM beauty_shop;
	
-- which shipped–kept patterns repeat most often
select 
	quantity as units_shipped,
	quantity - units_returned as units_kipt,
	count(*) as amount
from beauty_shop
group by quantity, quantity - units_returned
having count(*) > 1
order by amount desc;

-- How often do customers buy multiple product types in a single order
select count(*)
from (select
	customer_id,
	dates,
	count(*) as multi_orders
from beauty_shop
group by customer_id, dates
having count(*) > 1);


-- Identify if certain products or platforms peak at specific times 
SELECT TO_CHAR(dates, 'Day') AS weekday_name, COUNT(*) AS orders_count
FROM beauty_shop
GROUP BY weekday_name, EXTRACT(DOW FROM dates)
ORDER BY EXTRACT(DOW FROM dates);

SELECT TO_CHAR(dates, 'Month') AS month_name, COUNT(*) AS orders_count
FROM beauty_shop
GROUP BY month_name, EXTRACT(MONTH FROM dates)
ORDER BY EXTRACT(MONTH FROM dates);

-- Are returns more frequent during certain periods?
SELECT 
	TO_CHAR(dates, 'Day') AS weekday_name,
	concat('%', 100 * sum(units_returned) / sum(quantity)) as return_rate
FROM beauty_shop
group by weekday_name, EXTRACT(DOW FROM dates)
order by EXTRACT(DOW FROM dates);

SELECT 
	TO_CHAR(dates, 'Month') AS month_name, 
	concat('%', 100 * sum(units_returned) / sum(quantity)) as return_rate
FROM beauty_shop
GROUP BY month_name, EXTRACT(MONTH FROM dates)
ORDER BY EXTRACT(MONTH FROM dates);

-- For multi-unit orders, what’s the average spend per order per platform?
select
	platform,
round(avg(case when quantity > 1 then gross_revenue
	else null 
	end), 2) as avg_multi_unit_spend
from beauty_shop
group by platform;