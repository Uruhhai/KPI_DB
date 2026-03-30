-- 1. Типи нерухомості
CREATE TABLE property_types (
                                id SERIAL PRIMARY KEY,
                                name VARCHAR(50) NOT NULL
);

-- 2. Агенти
CREATE TABLE agents (
                        id SERIAL PRIMARY KEY,
                        full_name VARCHAR(100) NOT NULL,
                        specialization VARCHAR(50),
                        phone VARCHAR(20),
                        email VARCHAR(100) UNIQUE
);

-- 3. Клієнти
CREATE TABLE clients (
                         id SERIAL PRIMARY KEY,
                         full_name VARCHAR(100) NOT NULL,
                         client_type VARCHAR(20) CHECK (client_type IN ('Buyer', 'Seller')),
                         phone VARCHAR(20),
                         email VARCHAR(100)
);

-- 4. Нерухомість
CREATE TABLE properties (
                            id SERIAL PRIMARY KEY,
                            address TEXT NOT NULL,
                            type_id INTEGER REFERENCES property_types(id),
                            agent_id INTEGER REFERENCES agents(id),
                            rooms INTEGER CHECK (rooms > 0),
                            price DECIMAL(12, 2) NOT NULL,
                            status VARCHAR(20) DEFAULT 'Available' CHECK (status IN ('Available', 'Sold', 'Reserved')),
                            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Огляди
CREATE TABLE viewings (
                          id SERIAL PRIMARY KEY,
                          property_id INTEGER REFERENCES properties(id) ON DELETE CASCADE,
                          client_id INTEGER REFERENCES clients(id),
                          viewing_date TIMESTAMP NOT NULL,
                          feedback TEXT
);

-- 6. Продажі
CREATE TABLE sales (
                       id SERIAL PRIMARY KEY,
                       property_id INTEGER UNIQUE REFERENCES properties(id),
                       agent_id INTEGER REFERENCES agents(id),
                       sale_price DECIMAL(12, 2) NOT NULL,
                       sale_date DATE DEFAULT CURRENT_DATE
);