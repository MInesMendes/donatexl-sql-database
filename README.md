# DonateXL — Relational Database & T-SQL Business Rules

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Data Modeling](https://img.shields.io/badge/Data%20Modeling-PowerDesigner-2E8B57?style=for-the-badge)

## Project Overview

**DonateXL** is a relational database project designed to manage the end-to-end operations of a second-hand clothing donation and retail network. The system covers donation containers, warehouses, item categorization and pricing, physical retail stores (Regular and Premium), promotional campaigns, and customer/follower interactions.

The project is divided into two main phases:
1. **Part I — Data Modeling:** Designing the Conceptual Data Model (CDM), Physical Data Model (PDM), and generating the corresponding DDL script from scratch based on business requirements.
2. **Part II — T-SQL Business Rules:** Implementing complex data integrity constraints and automated business logic using SQL Server triggers capable of handling both single-row and multi-row (batch) operations.

---

## Repository Structure

```text
donatexl-sql-database/
├── part-1-data-modeling/
│   ├── diagrams/
│   │   ├── conceptual_data_model.png     # Exported CDM diagram
│   │   └── physical_data_model.png       # Exported PDM diagram
│   ├── models/
│   │   ├── donatexl_cdm.cdm              # PowerDesigner Conceptual Data Model
│   │   └── donatexl_pdm.pdm              # PowerDesigner Physical Data Model
│   └── 01_custom_schema.sql              # DDL script generated from the custom PDM
├── part-2-tsql-triggers/
│   ├── setup/
│   │   ├── 01_create_reference_db.sql    # Base reference schema (provided for Part II)
│   │   └── 02_seed_test_data.sql         # Sample dataset for testing triggers
│   └── 03_business_rules_triggers.sql    # Custom T-SQL triggers implementing business rules
└── README.md
```

---

## Part I: Data Modeling

In the first phase, the business domain was translated into a normalized relational schema using **SAP PowerDesigner**.

* **Conceptual Data Model (CDM):** Defines core entities (Containers, Warehouses, Stores, Items, Promotions, Followers, Sales) and their cardinalities.
* **Physical Data Model (PDM):** Translates the conceptual model into SQL Server tables, primary/foreign keys, data types, and constraints.
* **Custom Schema (`01_custom_schema.sql`):** Executable DDL script to deploy the designed database.


### Conceptual Data Model
![Conceptual Data Model](part-1-data-modeling/diagrams/conceptual_data_model.png)

### Physical Data Model
![Physical Data Model](part-1-data-modeling/diagrams/physical_data_model.png)


---

## Part II: T-SQL Triggers & Business Rules

To ensure standardized testing across the business logic phase, Part II runs on a reference database schema (`01_create_reference_db.sql`) and seed dataset (`02_seed_test_data.sql`) provided as the project baseline.

The file `03_business_rules_triggers.sql` implements custom T-SQL `AFTER` and `INSTEAD OF` triggers to enforce complex operational rules, including:
* **Promotional Integrity:** Preventing overlapping promotions and enforcing pricing/sales rules during active campaigns (e.g., *Countdown* promotions).
* **Inventory & Store Allocation:** Enforcing item placement rules between warehouses, regular stores, and premium stores (e.g., restricting *Premium* items to eligible locations).
* **Batch-Safe Execution:** Designed using `INSERTED` and `DELETED` virtual tables to handle both single-record and multi-row transactions reliably.

---

## How to Run

### Prerequisites
* **Microsoft SQL Server** (2019 or later recommended)
* **SQL Server Management Studio (SSMS)** or **Azure Data Studio**

### Running Part I (Custom Schema)
1. Create a new database in SQL Server (e.g., `DonateXL_Custom`).
2. Execute `part-1-data-modeling/01_custom_schema.sql` against the new database.

### Running Part II (Triggers & Test Environment)
Run the scripts in `part-2-tsql-triggers/` in the exact order below:

1. **Create the reference schema:**
   Create a new database (e.g., `DonateXL_Triggers`) and execute:
   ```sql
   part-2-tsql-triggers/setup/01_create_reference_db.sql
   ```
2. **Populate with test data:**
   Execute the seed script to insert countries, cities, containers, warehouses, stores, followers, and items:
   ```sql
   part-2-tsql-triggers/setup/02_seed_test_data.sql
   ```
3. **Deploy the business rule triggers:**
   Execute the triggers script:
   ```sql
   part-2-tsql-triggers/03_business_rules_triggers.sql
   ```

---

## Key Skills Demonstrated

* Relational Database Design & Normalization (CDM / PDM)
* SQL Server DDL & Referential Integrity
* Advanced T-SQL Programming (Triggers, `INSERTED`/`DELETED` tables, Error Handling)
* Set-based logic and batch transaction validation
