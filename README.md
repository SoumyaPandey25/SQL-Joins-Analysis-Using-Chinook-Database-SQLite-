# 📊 SQL Joins Analysis Using Chinook Database (SQLite)

## 📝 Overview
This task focuses on practicing **SQL JOIN operations** and understanding how multiple tables can be combined to answer real-world business questions.  
The analysis is performed using the **Chinook SQLite database**, which represents a digital music store 🎵.

The goal of this task is to demonstrate practical usage of **INNER JOIN**, **LEFT JOIN**, and aggregation functions in SQL.

---

## 🛠️ Tools & Dataset
- **Database:** Chinook SQLite Database  
- **Tool Used:** DB Browser for SQLite  
- **SQL Dialect:** SQLite (ANSI SQL)

---

## 🗂️ Tables Used
- `Customer`
- `Invoice` (acts as Orders table)
- `InvoiceLine`
- `Track`
- `Genre`

---

## 🎯 Task Objectives
- Combine customer and order data using **INNER JOIN**
- Identify customers who never placed any orders using **LEFT JOIN**
- Calculate total revenue per product
- Analyze revenue distribution across product categories (genres)
- Apply filters on joined tables to answer business-related questions
- Export joined query results for further analysis 📈

---

## 💻 Work Performed
- Used **INNER JOIN** to link invoices with customer details.
- Used **LEFT JOIN** to find customers without any purchase history.
- Calculated **total revenue per track** using aggregation functions.
- Performed **category-wise revenue analysis** by joining multiple tables.
- Applied **WHERE conditions** to filter sales by country and date range.
- Exported a joined query result into a CSV file.

---

## 📁 Files in This Repository
- `joins_queries.sql` – Contains all final SQL queries with comments  
- `joined_output.csv` – Exported output of a joined SQL query  
- `insights.txt` – Business insights derived from the analysis  
- `README.md` – Project overview and explanation  

---

## 📚 Key Learnings
- Clear understanding of the difference between **INNER JOIN** and **LEFT JOIN**
- Importance of foreign keys in relational databases
- How to validate join results using row counts and NULL checks
- Using SQL joins to answer business-focused questions, not just retrieve data

---

## 📝 Notes
The SQL queries written in this project follow standard SQL practices and can be easily adapted for **MySQL** or **PostgreSQL** with minor syntax changes.

---

## ✅ Conclusion
This task helped strengthen my understanding of SQL joins and their role in data analysis. It also provided hands-on experience in extracting meaningful insights from relational data using SQL.
