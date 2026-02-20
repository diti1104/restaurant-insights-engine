# 🍽 Restaurant Insights Engine

### Data Exploration & Analysis using SQL Server

Zomato is an Indian multinational restaurant aggregator and food delivery company.
The objective of analyzing this restaurant dataset is to understand operational patterns, customer service features, and geographic distribution trends within the food service industry.

The dataset contains **9,000+ restaurant records** with attributes such as:

* Restaurant ID & Name
* City & Location
* C
  uisines Offered
* Ratings & Votes
* Delivery & Booking Options
* Cost & Price Range

---

## 🔍 Data Exploration & Preparation

During the data exploration phase, the following tasks were performed:

1. Examined table structure including column names, data types, and constraints.
2. Identified duplicate values in the `RestaurantID` column.
3. Removed unnecessary columns to improve dataset efficiency.
4. Merged lookup tables to append **Country Name** using the `CountryCode` primary key.
5. Detected and corrected misspelled city names.
6. Calculated rolling restaurant counts using window functions.
7. Evaluated minimum, maximum, and average values for votes, ratings, and currency fields.
8. Created a rating category column for improved interpretation.

---

## 📊 Business Analysis & Insights

After cleaning and preparing the data, further analysis revealed the following insights:

1. Approximately **90.67%** of restaurants in the dataset are located in **India**, followed by the **USA (4.45%)**.

2. Out of 15 countries, only **two countries provide online delivery services**:

   * India → **28.01%**
   * UAE → **46.67%**

3. Since the dataset is predominantly India-focused, deeper insights were derived for Indian restaurants.

4. **Connaught Place, New Delhi** has the highest number of listed restaurants (**122**), followed by:

   * Rajouri Garden (**99**)
   * Shahdara (**87**)

5. The most popular cuisine in Connaught Place is **North Indian food**.

6. Out of 122 restaurants in Connaught Place, only **54 offer table booking** facilities.

7. Restaurants offering table booking have slightly higher customer satisfaction:

   * With booking → **3.9 / 5**
   * Without booking → **3.7 / 5**

8. A high-quality moderately priced restaurant meeting the following criteria:

   * cost for two < ₹1000
   * rating > 4
   * high customer votes
   * offers table booking & online delivery
   * serves Indian cuisine

   was identified in **Kolkata, India** — *“India Restaurant” (RestaurantID: 20747)*.

---

## 🛠 Tools & Technologies Used

* SQL Server
* SQL (Window Functions, Joins, Aggregations)
* Data Cleaning & Transformation Techniques

---

## 🎯 Key Skills Demonstrated

✔ Data Cleaning & Preprocessing
✔ SQL Joins & Window Functions
✔ Business Insight Generation
✔ Feature Engineering
✔ Analytical Thinking

---

## 🚀 Project Purpose

This project demonstrates how structured data exploration and SQL-based analysis can uncover meaningful insights to support business decisions in the restaurant and food delivery ecosystem.

---

## 👩‍💻 Author

**Srishti Raj**
B.Tech CSE | Data Analytics Enthusiast
