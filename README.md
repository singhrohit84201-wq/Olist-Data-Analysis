# Brazilian E-Commerce Analytics: Olist Data Pipeline & Dashboard

## 📌 Project Overview
This project showcases an end-to-end data analytics pipeline, analyzing real-world e-commerce data from Olist, a major Brazilian marketplace. The objective was to transform over 100,000 rows of raw transactional data into a dynamic executive dashboard to track $14.1M in revenue, identify geographic hotspots, and analyze customer purchasing behaviors.

## 🛠️ Technology Stack
* **Database & Processing:** Google BigQuery, SQL
* **Data Transformation:** Power Query, DAX
* **Data Visualization:** Microsoft Power BI

## 🏗️ Data Architecture & Pipeline
The foundation of this analysis is a robust SQL pipeline built in Google BigQuery. The master script (`olist_master_pipeline.sql`) handles:
* **Complex Joins:** Integrating 5 separate relational tables (Orders, Customers, Items, Products, Payments) into a single optimized view.
* **Data Translation:** Mapping Portuguese product categories to English using a translation reference table.
* **Quality Assurance:** Filtering out canceled orders and undefined payment types discovered during initial data profiling.
* **Timestamp Handling:** Standardizing and splitting complex datetime structures for accurate time-series modeling.

## 📊 Key Business Insights
The resulting Power BI dashboard surfaces several critical KPIs for marketplace executives:
* **Top-Line Performance:** The platform processed **98K total orders**, generating **$14.11M** in gross revenue with an Average Order Value (AOV) of $143.66.
* **Product Leadership:** **Health & Beauty** is the top-performing category at $1.3M in revenue, closely followed by Watches & Gifts. 
* **Consumer Payment Preferences:** **Credit Cards** dominate the platform, accounting for **77.2%** of all transaction value, significantly outpacing standard cash vouchers (boletos).
* **Geographic Concentration:** **São Paulo (SP)** is the undisputed commercial center, representing the highest concentration of both order volume and revenue generation across Brazil.
<img width="1342" height="755" alt="OlistSalesDashboard" src="https://github.com/user-attachments/assets/966fe5fc-c5d7-4e52-8555-675958dbea52" />

## 📂 Repository Contents
* `olist_master_pipeline.sql` - The BigQuery SQL script used for data extraction, joining, and cleaning.
* `Olist_Executive_Dashboard.pbix` - The complete, interactive Power BI file.
* `Olist_Dashboard_Export.pdf` - A static PDF export of the final visualization.
* `Dashboard_Screenshot.png` - A high-resolution preview of the dashboard.

---
*Designed and built by Rohit Kumar Singh | [LinkedIn Profile](www.linkedin.com/in/rohit-singh-492231419)
