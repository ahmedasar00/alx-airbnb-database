-- Use the newly created database
USE airbnb;

-- 1. User Table
-- Stores information about all users (guests, hosts, admins).
CREATE TABLE `User` (
    user_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    `role` ENUM('guest', 'host', 'admin') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Property Table
-- Stores information about the listings.
CREATE TABLE Property (
    property_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    host_id CHAR(36) NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (host_id) REFERENCES `User` (user_id) ON DELETE CASCADE
);

-- 3. Review Table
-- Stores reviews left by users for properties.
CREATE TABLE Review (
    review_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    property_id CHAR(36) NOT NULL,
    user_id CHAR(36) NOT NULL,
    rating INT NOT NULL,
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES Property (property_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES `User` (user_id) ON DELETE CASCADE
);

-- 4. Booking Table
-- Stores booking information made by users.
CREATE TABLE Booking (
    booking_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    property_id CHAR(36) NOT NULL,
    user_id CHAR(36) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    `status` ENUM(
        'pending',
        'confirmed',
        'cancelled'
    ) NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES Property (property_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES `User` (user_id) ON DELETE CASCADE
);

-- 5. Payment Table
-- Stores payment details for each booking.
CREATE TABLE Payment (
    payment_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    booking_id CHAR(36) NOT NULL,
    recipient_id CHAR(36) NOT NULL, -- The host who receives the payment
    amount DECIMAL(10, 2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method ENUM(
        'credit_card',
        'bank_transfer',
        'paypal'
    ) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking (booking_id) ON DELETE RESTRICT,
    FOREIGN KEY (recipient_id) REFERENCES `User` (user_id) ON DELETE RESTRICT
);

-- 6. Message Table
-- Stores messages exchanged between users.
CREATE TABLE Message (
    message_id CHAR(36) PRIMARY KEY DEFAULT(UUID()),
    sender_id CHAR(36) NOT NULL,
    recipient_id CHAR(36) NOT NULL,
    message_body TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES `User` (user_id) ON DELETE CASCADE,
    FOREIGN KEY (recipient_id) REFERENCES `User` (user_id) ON DELETE CASCADE
);