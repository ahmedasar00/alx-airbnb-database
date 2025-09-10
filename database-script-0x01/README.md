<div align="center">

# 🌊 DataScape: Mastering Database Design for an Airbnb Clone

**A comprehensive database project focusing on schema design, normalization, and implementation for a real-world, scalable application.**

</div>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/Database%20Design-00758F?style=for-the-badge" alt="Database Design">
  <img src="https://img.shields.io/badge/Normalization-3NF-9B2C2C?style=for-the-badge" alt="Normalization">
</p>

---

## 📖 About The Project

This project is a deep dive into designing and building a robust relational database from scratch for an **Airbnb-like application**. The main goal was to create a scalable and efficient database structure that simulates a real-world production environment, focusing on best practices in data modeling and integrity.

---

## ✨ Key Achievements & Concepts Applied

This project wasn't just about writing code; it was about the entire database design lifecycle. Here's what was accomplished:

- 🏛️ **Full Database Architecture:** Designed a complete relational database schema from concept to a fully functional structure.
- 📊 **Visual Modeling (ERD):** Created a detailed Entity-Relationship Diagram to visualize table structures and relationships before implementation.
- 🔗 **Data Normalization (3NF):** Applied normalization principles up to the Third Normal Form (3NF) to eliminate data redundancy and enhance data integrity.
- 🚀 **Performance-Oriented Schema:** Implemented Primary and Foreign Keys, constraints, and chose appropriate data types (like UUID for scalability) to ensure optimal query performance.

---

## 🗄️ Database Structure & Relationships

The final database consists of **6 core tables** designed to work together seamlessly. Below is a summary of each table and how they are all connected.

### Tables Created:

- 👤 **User:** The central table for storing all user information, whether they are guests, hosts, or admins.
- 🏠 **Property:** Contains all details about the listings (properties) that hosts add to the platform.
- ⭐ **Review:** Stores the ratings and comments left by guests for properties they've visited.
- 📅 **Booking:** Manages all booking records, including dates, prices, and status.
- 💳 **Payment:** Tracks all financial transactions related to a booking.
- 💬 **Message:** Handles direct communication between users (typically between a guest and a host).

### Core Relationships:

The power of the database comes from how these tables are linked:

- A `User` (host) can own multiple `Properties`.
- A `User` (guest) can make multiple `Bookings` and write multiple `Reviews`.
- A `Property` can have many `Bookings` and receive many `Reviews`.
- Each `Booking` is linked to exactly one `User` and one `Property`.
- Each `Payment` is directly tied to a specific `Booking`.
- `Messages` are sent between two `Users` (sender and recipient).

This structure ensures that the data is organized, consistent, and easy to query efficiently.

---

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

1.  **Clone the repo**
    ```sh
    git clone [https://github.com/your-username/alx-airbnb-database.git](https://github.com/your-username/alx-airbnb-database.git)
    ```
2.  **Navigate to the script directory**
    ```sh
    cd alx-airbnb-database/database-script-0x01
    ```
3.  **Run the Schema Script**
    Execute the `schema.sql` file in your MySQL client to create all the tables.
    ```sh
    mysql -u your-username -p your-database-name < schema.sql
    ```
