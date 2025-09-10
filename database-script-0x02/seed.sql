SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Payment;

TRUNCATE TABLE Message;

TRUNCATE TABLE Review;

TRUNCATE TABLE Booking;

TRUNCATE TABLE Property;

TRUNCATE TABLE `User`;

INSERT INTO
    `User` (
        user_id,
        first_name,
        last_name,
        email,
        password_hash,
        phone_number,
        `role`,
        created_at
    )
VALUES (
        'usr-kenji-host',
        'Kenji',
        'Tanaka',
        'kenji.host@email.com',
        'hash_kenji_123',
        '+819012345678',
        'host',
        '2024-02-10 08:00:00'
    ),
    (
        'usr-sofia-guest',
        'Sofia',
        'Rossi',
        'sofia.guest@email.com',
        'hash_sofia_456',
        '+393331234567',
        'guest',
        '2024-03-15 12:30:00'
    ),
    (
        'usr-lars-host',
        'Lars',
        'Johansen',
        'lars.host@email.com',
        'hash_lars_789',
        '+4712345678',
        'host',
        '2024-04-20 18:45:00'
    ),
    (
        'usr-fatima-guest',
        'Fatima',
        'Al-Fassi',
        'fatima.guest@email.com',
        'hash_fatima_101',
        '+212612345678',
        'guest',
        '2024-05-25 20:00:00'
    ),
    (
        'usr-chloe-guest',
        'Chloe',
        'Williams',
        'chloe.guest@email.com',
        'hash_chloe_202',
        '+14155552671',
        'guest',
        '2024-06-01 11:10:00'
    ),
    (
        'usr-maria-admin',
        'Maria',
        'Garcia',
        'maria.admin@email.com',
        'hash_maria_555',
        '+34912345678',
        'admin',
        '2024-01-01 09:00:00'
    );

INSERT INTO
    Property (
        property_id,
        host_id,
        name,
        description,
        location,
        price_per_night,
        created_at,
        updated_at
    )
VALUES (
        'prp-kyoto-machiya',
        'usr-kenji-host',
        'Traditional Machiya in Kyoto',
        'Experience authentic Japan in a beautifully restored wooden townhouse in Gion.',
        'Kyoto, Japan',
        350.00,
        '2024-07-01 10:00:00',
        '2025-08-15 14:20:00'
    ),
    (
        'prp-bergen-cabin',
        'usr-lars-host',
        'Modern Fjord-View Cabin',
        'Stunning cabin with panoramic views of the Norwegian fjords, complete with a sauna.',
        'Bergen, Norway',
        450.75,
        '2024-07-05 11:30:00',
        '2025-09-01 09:00:00'
    );

INSERT INTO
    Booking (
        booking_id,
        property_id,
        user_id,
        start_date,
        end_date,
        total_price,
        `status`,
        created_at
    )
VALUES (
        'bk-001',
        'prp-kyoto-machiya',
        'usr-sofia-guest',
        '2025-10-20',
        '2025-10-25',
        1750.00,
        'confirmed',
        '2025-08-01 19:00:00'
    ),
    (
        'bk-002',
        'prp-bergen-cabin',
        'usr-fatima-guest',
        '2025-11-15',
        '2025-11-20',
        2253.75,
        'confirmed',
        '2025-09-10 21:00:00'
    ),
    (
        'bk-003',
        'prp-kyoto-machiya',
        'usr-chloe-guest',
        '2025-12-01',
        '2025-12-05',
        1400.00,
        'pending',
        '2025-09-10 21:15:00'
    );

INSERT INTO
    Review (
        review_id,
        property_id,
        user_id,
        rating,
        comment,
        created_at
    )
VALUES (
        'rev-001',
        'prp-kyoto-machiya',
        'usr-sofia-guest',
        5,
        'Absolutely magical! Staying in this machiya was an unforgettable experience. So peaceful and beautiful.',
        '2025-10-26 11:00:00'
    );

INSERT INTO
    Payment (
        payment_id,
        booking_id,
        recipient_id,
        amount,
        payment_date,
        payment_method
    )
VALUES (
        'pay-001',
        'bk-001',
        'usr-kenji-host',
        1750.00,
        '2025-08-01 19:05:00',
        'credit_card'
    ),
    (
        'pay-002',
        'bk-002',
        'usr-lars-host',
        2253.75,
        '2025-09-10 21:05:00',
        'paypal'
    );

INSERT INTO
    Message (
        message_id,
        sender_id,
        recipient_id,
        message_body,
        sent_at
    )
VALUES (
        'msg-001',
        'usr-fatima-guest',
        'usr-lars-host',
        'Hello Lars, we are so excited for our stay! Is there a good place to see the Northern Lights nearby?',
        '2025-09-05 15:00:00'
    ),
    (
        'msg-002',
        'usr-lars-host',
        'usr-fatima-guest',
        'Hi Fatima! Yes, there are several great spots. I will leave a map for you in the cabin. Safe travels!',
        '2025-09-05 17:30:00'
    );

SET FOREIGN_KEY_CHECKS = 1;

SELECT * FROM `User`;

SELECT * FROM `Property`;

SELECT * FROM `Booking`;

SELECT * FROM `Review`;

SELECT * FROM `Payment`;

SELECT * FROM `Message`;