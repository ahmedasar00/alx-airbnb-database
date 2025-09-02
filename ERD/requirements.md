# AirBnB Database Schema Project

This project provides a comprehensive database schema for an AirBnB-style rental application. The design includes all core entities required for managing users, properties, bookings, payments, reviews, and messaging.

---

## Entity-Relationship Diagram (ERD)

The following ERD illustrates the database structure, including all entities, their attributes, and their relationships.

_To complete this section, place your ERD image file (e.g., `airbnb_erd.png`) inside the `/ERD` directory and the image will appear here._

## ![alt text](<Pasted image.png>)

## Schema Breakdown

The database consists of six core tables:

- **User**: Stores user account information for all roles (guests, hosts, and admins).
- **Property**: Contains all information about the properties available for rent, including location, price, and description.
- **Booking**: Manages reservations made by users for specific properties.
- **Payment**: Handles the financial transactions associated with each booking.
- **Review**: Stores user-submitted ratings and comments for properties.
- **Message**: Facilitates direct communication between users.

---

## Key Relationships

The logical structure of the application is defined by the following key relationships:

- **User ↔ Property**: A **one-to-many** relationship. One `User` (as a host) can own many `Properties`, but each `Property` belongs to only one `User`.

- **Booking (Junction Table)**: The `Booking` table connects `User` and `Property`.

  - **User → Booking**: A **one-to-many** relationship where one `User` can make many `Bookings`.
  - **Property → Booking**: A **one-to-many** relationship where one `Property` can have many `Bookings`.

- **Booking ↔ Payment**: A **one-to-one** relationship. Each `Booking` has exactly one corresponding `Payment`.

- **Review (Junction Table)**: The `Review` table also connects `User` and `Property`.

  - **User → Review**: A **one-to-many** relationship where one `User` can write many `Reviews`.
  - **Property → Review**: A **one-to-many** relationship where one `Property` can receive many `Reviews`.

- **User ↔ Message**: This is modeled using two distinct **one-to-many** relationships from the `User` table to the `Message` table to define the **sender** and the **recipient** of each message.
