# ALX Airbnb Database Project: Seeding Script

This directory contains the necessary files to populate the `airbnb` database with realistic sample data. This process, known as "seeding," is crucial for testing the database schema, relationships, and application functionality.

## 📜 File Description

- **`seed.sql`**: This is the main SQL script responsible for seeding the database. It contains a series of `INSERT` statements that create sample users, properties, bookings, and other related interactions.
- **`README.md`**: This file, providing an overview and instructions for the seeding process.

## 🚀 How to Use

To populate your database using the provided script, follow these steps:

1.  **Prerequisite**: Ensure you have already created the `airbnb` database and executed the `schema.sql` script to define all the necessary tables and their relationships.
2.  **Execute the Script**: Run the following command in your terminal, replacing `your_user` with your MySQL username and `airbnb` with your database name if it's different. You will be prompted for your password.

    ```bash
    mysql -u your_user -p airbnb < seed.sql
    ```

After execution, the script will populate the tables and then run several `SELECT *` queries to display the newly inserted data, allowing you to immediately verify that the seeding was successful.

## ⚙️ Script Logic Explained

The `seed.sql` script is carefully structured to ensure data integrity and logical consistency. Here is a step-by-step breakdown of its operations:

1.  **Disabling Foreign Key Checks**: The script begins by temporarily disabling foreign key checks (`SET FOREIGN_KEY_CHECKS = 0;`). This is a necessary step to allow the clearing of data from all tables (`TRUNCATE TABLE`) without causing errors due to existing relationships between them.

2.  **Clearing Existing Data**: It uses the `TRUNCATE TABLE` command for each table. This efficiently deletes all existing rows, resetting the tables to a clean state before inserting new data. This makes the script reusable.

3.  **Inserting Sample Data**: The core of the script involves `INSERT INTO` statements for each of the following tables:

    - **`User`**: Creates several users with different roles (`guest`, `host`, `admin`) and diverse international details.
    - **`Property`**: Adds properties in various global locations (e.g., Japan, Norway), each linked to a `host` user.
    - **`Booking`**: Simulates the booking process by creating records that link a `guest` user to a `Property`. Each booking has a defined start/end date and status (`confirmed`, `pending`).
    - **`Review`**: Adds a sample review from a `guest` for a `Property` they booked, including a rating and a comment.
    - **`Payment`**: Creates payment records associated with confirmed bookings, specifying the amount, method, and recipient (`host`).
    - **`Message`**: Simulates communication by adding messages between users (e.g., a guest asking a host a question).

4.  **Re-enabling Foreign Key Checks**: After all data has been inserted successfully, the script re-enables foreign key checks (`SET FOREIGN_KEY_CHECKS = 1;`) to restore the database's relational integrity constraints.

5.  **Verification**: Finally, the script runs a `SELECT * FROM table_name;` query for each table to display the contents, providing immediate visual confirmation that the data has been seeded correctly.
