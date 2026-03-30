# SQL Joins – Mock Interview Prep

## 🔹 What is a JOIN?

A JOIN combines data from multiple tables based on a related column, allowing you to retrieve meaningful relationships between datasets.

---

## 🔸 Types of Joins

### 1. INNER JOIN

![Image](https://i.sstatic.net/UI25E.jpg)

![Image](https://learnsql.com/blog/sql-joins/sql-joins-venn-diagrams-inner-join.png)

**Definition:**
Returns only the rows where there is a match in both tables.

**How it works:**
If a row exists in one table but not in the other, it is ignored.

**When to use:**

* When you only care about matching data
* When both tables must have valid corresponding records

**Example situations:**

* Getting customers who have placed orders
* Fetching students who are enrolled in courses

---

### 2. LEFT JOIN (LEFT OUTER JOIN)

![Image](https://i.sstatic.net/UI25E.jpg)

![Image](https://learnsql.com/blog/sql-joins/sql-joins-venn-diagrams-left-excluding-join.png)

**Definition:**
Returns all rows from the left table and matching rows from the right table.

**How it works:**
If no match exists, NULL values are returned for the right table.

**When to use:**

* When you need complete data from one table regardless of matches

**Example situations:**

* Listing all customers, including those with no orders
* Showing all employees, even if they are not assigned to a project

---

### 3. RIGHT JOIN (RIGHT OUTER JOIN)

![Image](https://i.sstatic.net/UI25E.jpg)

![Image](https://learnsql.com/blog/sql-joins/sql-joins-venn-diagrams-right-outer-join.png)

**Definition:**
Returns all rows from the right table and matching rows from the left table.

**How it works:**
If no match exists, NULL values are returned for the left table.

**When to use:**

* When the right table is more important for the analysis

**Example situations:**

* Listing all orders, including those without customer details
* Showing all products, even if no sales exist

---

### 4. FULL JOIN (FULL OUTER JOIN)

![Image](https://learnsql.com/blog/sql-joins/sql-joins-venn-diagrams-full-outer-join.png)

![Image](https://i.sstatic.net/UI25E.jpg)

**Definition:**
Returns all rows from both tables, with NULLs where no match exists.

**How it works:**
Combines LEFT JOIN and RIGHT JOIN behavior.

**When to use:**

* When you want a complete view of both tables

**Example situations:**

* Comparing two datasets to find matches and mismatches
* Merging records from two systems

---

### 5. SELF JOIN

![Image](https://www.tutorialspoint.com/sql/images/selfjoin_1.jpg)

![Image](https://www.devart.com/dbforge/sql/sqlcomplete/images/self-join-sql-employee-manager.png)

**Definition:**
A table joined with itself.

**How it works:**
Used to compare rows within the same table.

**When to use:**

* When a table contains hierarchical or related data

**Example situations:**

* Employee–manager relationships
* Finding duplicate or related records

---

## 🔥 Key Insight (What Interviewers Actually Test)

* INNER JOIN → strict matching
* LEFT JOIN → keep everything from main table
* RIGHT JOIN → rarely used (can replace with LEFT JOIN)
* FULL JOIN → useful for comparisons
* SELF JOIN → used for hierarchy problems

---

## ⚠️ Common Mistakes

* Confusing LEFT JOIN with INNER JOIN
* Not understanding NULL results
* Using RIGHT JOIN unnecessarily
* Not knowing WHEN to use each join

---

## 🧠 Final Takeaway

Knowing syntax is basic.
Understanding **which JOIN to use and why** is what actually gets you selected.
