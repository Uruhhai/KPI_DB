-- Додаємо новий тип нерухомості
INSERT INTO property_types (name) VALUES ('Penthouse');

-- Додаємо нового клієнта-покупця
INSERT INTO clients (full_name, client_type, phone, email)
VALUES ('Дмитро Бондаренко', 'Buyer', '+380631112233', 'dima.b@kpi.ua');

-- Оновлюємо ціну на конкретний об'єкт (знижка)
UPDATE properties
SET price = price * 0.95
WHERE address = 'Kyiv, Khreshchatyk 1';

-- Змінюємо статус нерухомості на "Зарезервовано"
UPDATE properties
SET status = 'Reserved'
WHERE id = 3;

-- Видаляємо огляд, який було скасовано
DELETE FROM viewings
WHERE id = 1;

-- Видаляємо застарілий тип нерухомості
DELETE FROM property_types
WHERE name = 'Commercial' AND id NOT IN (SELECT type_id FROM properties);

-- 1. Знайти всю нерухомість, яку веде конкретний агент (наприклад, Олексій Петренко - ID 1)
SELECT * FROM properties
WHERE agent_id = 1;

-- 2. Знайти список усіх оглядів для конкретної нерухомості (наприклад, ID 1)
SELECT v.viewing_date, c.full_name as client_name, v.feedback
FROM viewings v
         JOIN clients c ON v.client_id = c.id
WHERE v.property_id = 1;