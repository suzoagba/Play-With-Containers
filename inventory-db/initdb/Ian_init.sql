-- inventory-db schema
CREATE TABLE IF NOT EXISTS ping (id SERIAL PRIMARY KEY, created_at TIMESTAMP DEFAULT NOW());
