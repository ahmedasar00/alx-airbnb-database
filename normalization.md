# Database Normalization Analysis for AirBnB Project

## Objective

The goal of this document is to analyze the database schema for the AirBnB project and verify that it adheres to the principles of normalization, specifically up to the Third Normal Form (3NF).

## Executive Summary

After a thorough review, the database schema is confirmed to be in **Third Normal Form (3NF)**. The initial design is well-structured, effectively minimizing data redundancy and preventing data modification anomalies. No adjustments to the schema are necessary.

The following sections provide a step-by-step analysis of the schema against each normal form.

---

## Step-by-Step Normalization Review

### 1. First Normal Form (1NF)

**Rule:**

- Each column must contain atomic (indivisible) values.
- Each record must be uniquely identifiable via a Primary Key.

**Analysis:**

- **Atomicity:** All columns in every table are atomic. For example, the `User` table has separate `first_name` and `last_name` columns instead of a single `full_name` column. There are no repeating groups or lists stored in any single column.
- **Unique Primary Key:** Every table (`User`, `Property`, `Booking`, etc.) has a dedicated primary key column (`user_id`, `property_id`, etc.) that ensures each record is unique.

**Conclusion:** ✅ The schema satisfies the requirements of 1NF.

### 2. Second Normal Form (2NF)

**Rule:**

- The schema must be in 1NF.
- All non-key attributes must be fully functionally dependent on the _entire_ primary key. (This rule primarily addresses partial dependencies in tables with composite primary keys).

**Analysis:**

- The schema is in 1NF.
- None of the tables in our design use a composite primary key (a primary key made of two or more columns). Each table uses a single column (e.g., `user_id`) as its primary key.
- Because the primary key is always a single column, it is impossible for a non-key attribute to depend on only a _part_ of the key. Therefore, no partial dependencies exist.

**Conclusion:** ✅ The schema satisfies the requirements of 2NF.

### 3. Third Normal Form (3NF)

**Rule:**

- The schema must be in 2NF.
- There must be no transitive dependencies. A transitive dependency occurs when a non-key attribute is dependent on another non-key attribute, rather than directly on the primary key.

**Analysis:**

- The schema is in 2NF.
- A review of each table shows that all non-key attributes are directly dependent on their respective primary keys and not on other non-key attributes.
  - **Example (User Table):** Attributes like `first_name`, `email`, and `role` all describe the user and depend solely on the `user_id`. The user's role does not depend on their email, nor does their name depend on their phone number.
  - **Example (Property Table):** Attributes like `name`, `location`, and `price_per_night` are all directly dependent on the `property_id`. The location of a property does not determine its price, for instance.
  - **Example (Booking Table):** The `total_price` is calculated at the time of booking and stored. While it depends on the property's price and the duration, it is functionally dependent on the `booking_id` as a snapshot of the transaction. It is not dependent on another non-key attribute _within the Booking table_.

**Conclusion:** ✅ The schema satisfies the requirements of 3NF, as no transitive dependencies were found.

---

## Final Result

The database design is robust and already normalized to 3NF. This structure ensures data integrity and prevents common database anomalies (Insertion, Update, and Deletion Anomalies), making it a solid foundation for the application.
