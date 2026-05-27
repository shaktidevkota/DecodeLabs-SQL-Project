# DecodeLabs Data Analytics — Project 3
## SQL Data Analysis

![SQL](https://img.shields.io/badge/MySQL-8.0-blue) ![Status](https://img.shields.io/badge/Status-Completed-green) ![Batch](https://img.shields.io/badge/Batch-2026-orange)

---

## 📌 Project Overview

This project is part of the **DecodeLabs Data Analytics Industrial Training Kit (Batch 2026)**. The goal is to use SQL queries to extract meaningful business insights from a real-world e-commerce orders dataset containing **1,200 records**.

---

## 📁 Project Structure

```
DecodeLabs-SQL-Project/
│
├── Dataset/
│   └── Dataset_for_Data_Analytics_-_Sheet1.csv
│
├── Screenshots/
│   ├── Result1_SELECT.png
│   ├── Result3_WHERE.png
│   ├── Result7_ORDERBY.png
│   ├── Result9_COUNT.png
│   ├── Result10_SUM.png
│   ├── Result13_GROUPBY.png
│   ├── Result17_HAVING.png
│   └── Result21_Percentage.png
│
├── DecodeLabs_SQL_Project3.sql
└── README.md
```

---

## 🗃️ Dataset

| Column | Description |
|---|---|
| OrderID | Unique order identifier |
| OrderDate | Date of the order |
| CustomerID | Unique customer identifier |
| Product | Product name |
| Quantity | Number of items ordered |
| UnitPrice | Price per unit |
| ShippingAddress | Delivery address |
| PaymentMethod | Mode of payment |
| OrderStatus | Current status of order |
| TrackingNumber | Shipment tracking number |
| ItemsInCart | Total items in cart |
| CouponCode | Discount coupon used |
| ReferralSource | Marketing channel |
| TotalPrice | Total order value |

---

## 🔍 SQL Queries Covered

### Basic Queries
- `SELECT *` — View all orders
- `SELECT` specific columns

### Filtering
- `WHERE` — Filter by order status
- `WHERE + AND` — High value delivered orders
- `WHERE + OR` — Cancelled or returned orders
- `WHERE + LIKE` — Filter by payment method

### Sorting
- `ORDER BY DESC` — Top 10 most expensive orders
- `ORDER BY ASC` — Cheapest orders first

### Aggregations
- `COUNT` — Total number of orders
- `SUM` — Total revenue generated
- `AVG` — Average order value
- `MIN / MAX` — Price range

### Grouping
- `GROUP BY` — Revenue by product
- `GROUP BY` — Orders by status
- `GROUP BY` — Revenue by payment method
- `GROUP BY` — Orders by referral source

### Advanced
- `HAVING` — Products with revenue > 50,000
- `HAVING` — Payment methods used > 200 times
- `WHERE + GROUP BY` — Revenue by product for delivered orders
- Coupon usage analysis
- Revenue percentage contribution by product
- Monthly revenue trend

---

## 💡 Key Insights

- Dataset contains **1,200 orders** across multiple product categories
- Products analyzed: Laptop, Monitor, Phone, Tablet, Printer, Chair, Desk
- Payment methods: Credit Card, Debit Card, Cash, Online, Gift Card
- Referral sources: Instagram, Facebook, Google, Email, Referral

---

## 🛠️ Tools Used

- **MySQL 8.0**
- **MySQL Workbench**

---

## 👤 Author

**Shakti Devkota**
DecodeLabs Industrial Training | Batch 2026
