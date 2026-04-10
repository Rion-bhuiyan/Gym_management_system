## 📖 Project Overview
The **Gym Management System (GMS)** is a robust database architecture designed to digitize the daily operations of a fitness center. It manages everything from member registration and shift scheduling to a complex subscription and payment ecosystem using a highly organized relational model.

---

## 🚀 Key Features
- ✅ **Member Lifecycle:** End-to-end tracking from registration to shift assignments (Morning/Evening).
- ✅ **Smart Billing:** Distinct logic for Standard and VIP subscriptions with automated pricing.
- ✅ **Financial Integrity:** Advanced check constraints to prevent payment conflicts and data entry errors.
- ✅ **Audit Trails:** Automatic log generation for every new member registration.
- ✅ **Optimized Performance:** Specialized indexing for sub-second data retrieval.

---

## 🛠️ Technical Toolkit
### 🏗️ Database Architecture
- **Schema:** 8+ Interconnected Tables with full Referential Integrity.
- **Constraints:** Primary Key, Foreign Key, Unique, and Check Constraints.

### ⚡ Programmability & Logic
- **Stored Procedures:** Comprehensive CRUD operations and business logic execution.
- **Functions:** - `Scalar`: Real-time age calculation.
  - `Table-Valued`: Dynamic active member filtering.
- **Triggers:** - `AFTER INSERT`: For automated audit logging.
  - `INSTEAD OF`: For complex data validation and preventing duplicate entries.

### 📊 Reporting & Analytics
- **Views:** Simplified member full-profile summaries for management.
- **Advanced Queries:** Utilization of `CTE`, `Ranking Functions`, and `Correlated Sub-queries`.
- **Aggregations:** Business intelligence insights using `ROLLUP`, `CUBE`, and `GROUPING SETS`.

---

## 📂 Project Structure
| File Name | Description |
| :--- | :--- |
| 📄 `GMS_DDL.sql` | Contains the database schema, tables, views, procedures, and triggers. |
| 📄 `GMS_DML.sql` | Contains dummy data population and analytical reporting queries. |

---

## ⚙️ Installation Guide
1. Open **SSMS** (SQL Server Management Studio).
2. Connect to your local SQL Server instance.
3. Open and execute `GMS_DDL.sql` to build the database infrastructure.
4. Execute `GMS_DML.sql` to populate the system and view generated reports.

---

## 👤 About the Author
**Al Arafat Bhuiyan** *ASP.NET & SQL Server Developer*
