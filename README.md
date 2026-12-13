# Supermart Retail Sales & Profitability Analysis (SQLite)

An end-to-end SQL data analysis project examining **9,994 retail orders** across Tamil Nadu, India, using **DB Browser for SQLite**. Designed to answer five operational questions for store management around category margins, discount effectiveness, regional performance, customer loyalty tiers, and multi-year revenue growth.

---

## Project Files
* [`supermart_retail.sql`](supermart_retail.sql) — Full SQL script containing all 5 analytical queries, inline business questions, and key insights.

---

## SQL Skills Demonstrated
* **Aggregations & Grouping:** `SUM()`, `COUNT()`, `AVG()`, `ROUND()`, `GROUP BY`, `ORDER BY`
* **Conditional Logic & Segmentation:** Multi-tier `CASE WHEN ... THEN ... ELSE ... END` buckets
* **String Manipulation:** `SUBSTR()` to extract year values from inconsistent (`/` and `-`) date formats
* **Data Auditing & Exploratory Analysis:** Identifying multi-region city overlaps and analyzing customer order distributions before setting loyalty thresholds

---

## Key Business Findings

### 1. Category & Sub-Category Profitability
* **Top Margin Leaders:** **Noodles** (`26.34%` profit margin) and **Fish** (`26.27%`) generate the highest profitability relative to sales.
* **Low-Margin Traps:** **Spices** and **Chicken** rank lowest in profit margin despite steady sales volume.

![Category & Sub-Category Profitability](Categorywise_sales.png)

---

### 2. Discount Tier Impact Analysis
* **Flat Basket Size Across Tiers:** Average order value (`~₹1,491–₹1,502`) and average profit (`~₹373–₹377`) remain virtually unchanged across **Low** (`<= 15%`), **Medium** (`16%–25%`), and **High** (`> 25%`) discount tiers, showing that aggressive discounting does not boost basket size.

![Discount Tier Analysis](discount_analysis.png)

---

### 3. Regional & City Performance Leaderboard
* **Data Audit Note:** Several cities (such as Vellore and Krishnagiri) appear across multiple regions (`97` City-Region pairs across `~24` unique cities), making dual `City, Region` grouping essential.
* **Regional Leaders:**
  * **Central:** Vellore, Coimbatore, and Krishnagiri lead profit; Dharmapuri trails.
  * **East:** Kanyakumari, Cumbum, and Pudukottai lead; Trichy ranks lowest.
  * **South:** Kanyakumari, Krishnagiri, and Cumbum lead; Dindigul trails.
  * **West:** Bodi, Perambalur, and Vellore lead; Ooty records the lowest order volume.
  * **North:** Represented solely by Vellore.

![Regional & City Leaderboard](Regional_performers.png)

---

### 4. Customer Loyalty & Spend Segmentation
* **Volume vs. Revenue:** Segmented all 50 customers into **Occasional** (`<= 170` orders), **Regular** (`171–200` orders), and **VIP** (`> 200` orders) based on exploratory distribution checks.
* **Top Performers:** **Amrish** placed the most orders (`227`), whereas **Krithika** generated the highest lifetime revenue (`₹334,361`) due to a higher average order value (`₹1,492.68` vs. `₹1,468.51`).

![Customer Segmentation](Customer_segmentation.png)

---

### 5. Year-over-Year Sales & Profit Growth (2015–2018)
* **Consistent Expansion:** Annual order volume rose steadily from **1,993 orders** in 2015 to **3,312 orders** in 2018, driving **+67% revenue growth** (`₹2.98M` to `₹4.98M`) and **+65% profit growth** (`₹752.5K` to `₹1.24M`).
