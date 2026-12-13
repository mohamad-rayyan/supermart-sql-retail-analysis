/* Created by
 Mohamad Rayyan
 13/12/2026
 Supermart Retail Sales & Profitability Analysis (SQLite)
*/

--Which categories and sub-categories make real profit, and which ones are high-sales 'profit traps'
SELECT
 Category,
 "Sub Category",
 sum(sales) as [Total Sales],
 sum(profit) as [Total Profit],
 round(sum(profit)/sum(sales)*100,2) as [Profit Margin %]
FROM
 Supermart_sales
GROUP BY
 Category,
 "Sub Category"
ORDER BY
 [Profit Margin %] DESC;
-- Insights: Noodles and Fish Lead profitability with 26.34% & 26.27% respectively. Spices & Chicken are least in terms of profitability.


--Are high discounts bleeding us dry or actually boosting order value?
SELECT
 count(*) as [total orders],
 round(avg(sales),2) as [Average Sales],
 round(avg(profit),2) as [Average Profit],
 CASE
 WHEN Discount <= 0.15 THEN 'Low Discount'
 WHEN Discount <= 0.25 THEN 'Medium Discount'
 WHEN Discount <= 0.50 THEN 'High Discount'
 ELSE 'clearance Discount'
 END as [Discount tiers]
FROM
 Supermart_sales 
GROUP BY
 [Discount tiers]
ORDER BY
 [total orders];
 -- Insight: Average order value (~1,491–1,502) and average profit (~373–377) remain flat across Low, Medium, and High discount tiers, showing heavy discounts do not increase basket size.
 
 
 --Give me a leaderboard of our top 3 cities in each of our 4 regions, and flag weak cities
SELECT
 City,
 Region,
 count(*) as [total orders],
 sum(sales) as [total sales],
 round(sum(profit),2) as [total profit]
FROM
 Supermart_sales
GROUP BY
 City,
 Region
ORDER BY
  Region ASC,
  [total profit] DESC ;
  --Insight: Across 5 regions (Central, East, North, South, West), Vellore, Coimbatore and Krishnagiri lead the Central region. Dharmapuri being the least performer.
  --Kanyakumari,Cumbum and Pudukottai lead the east Region. Trichy is the lowest.
  --Vellore being the only city from north Region.
  --Kanyakumari,Krishnagiri and Cumbum are top 3 from the south region. Dindigul is the weak link from south.
  --Bodi,Perambalur and Vellore lead overall orders in the west. Ooty is the least in terms of orders.
  -- Note: Several cities (such as Vellore and Krishnagiri) appear across multiple regions in this synthetic dataset (97 City-Region pairs across ~24 unique cities), so grouping by both City and Region is necessary to evaluate each region's performance accurately.


--Segment our customers by how often they buy and how much they spend—loyal repeat buyers vs. one-timers.  

--This was a rough query to look into the range of orders to segment customers.
SELECT
 [Customer Name] as c,
 count(*) as [total orders],
 sum(sales) as [total sales]
FROM
 Supermart_sales
GROUP BY
 c
ORDER By
 [total orders] DESC;

-- Customer segmentation 
SELECT
 [Customer Name],
 count(*) as orders,
 sum(sales) as [total sales],
 round(avg(sales),2) as [average order value],
 CASE
 WHEN count(*) <= 170 then 'occasional'
 when count(*) between 171 and 200 then 'regular'
 else 'VIP'
 END as [Customer tiers]
FROM
 Supermart_sales
group by
 [Customer Name]
ORDER by
orders desc;
-- Insight: Amrish placed the highest number of orders (227), while Krithika generated the highest total sales (334,361) due to a higher average order value (1,492.68 vs. 1,468.51).


-- Show year based Growth and orders.
SELECT
 substr([Order Date],-4) as [Order Year],
 count(*) as orders,
 sum(sales) as [sales],
 round(sum(profit),2) as [profit]
 
FROM
 Supermart_sales
GROUP by
 [ORDER Year]
Order By
 [Order Year];
 -- Insight: Orders grew steadily from 1,993 in 2015 to 3,312 in 2018, driving +67% revenue growth (2.98M to 4.98M) and +65% profit growth (752.5K to 1.24M).
 
 




 

 







