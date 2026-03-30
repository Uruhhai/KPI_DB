-- Додаємо типи
INSERT INTO property_types (name) VALUES ('Apartment'), ('House'), ('Commercial');

-- Додаємо агентів
INSERT INTO agents (full_name, specialization, phone)
VALUES ('Олексій Петренко', 'Residential', '+380501112233'),
       ('Марія Сидоренко', 'Luxury', '+380674445566');

-- Додаємо клієнтів
INSERT INTO clients (full_name, client_type, phone)
VALUES ('Іван Іванов', 'Buyer', '+380930001122'),
       ('Ганна Коваленко', 'Seller', '+380959998877');

-- Додаємо нерухомість
INSERT INTO properties (address, type_id, agent_id, rooms, price, status)
VALUES ('Kyiv, Khreshchatyk 1', 1, 1, 3, 150000.00, 'Available'),
       ('Kyiv, Komfort Town, appt 42', 1, 1, 2, 85000.00, 'Sold'),
       ('Kyiv region, Kozyn, 12', 2, 2, 5, 450000.00, 'Available');

-- Додаємо огляди
INSERT INTO viewings (property_id, client_id, viewing_date)
VALUES (1, 1, '2026-04-01 10:00:00'),
       (1, 1, '2026-04-05 14:00:00'),
       (3, 1, '2026-04-10 12:00:00'),
       (3, 1, '2026-04-11 15:00:00');

-- Додаємо продаж
INSERT INTO sales (property_id, agent_id, sale_price, sale_date)
VALUES (2, 1, 82000.00, '2026-03-15');