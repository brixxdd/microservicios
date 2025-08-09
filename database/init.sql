-- Script de inicialización de la base de datos
-- Se ejecuta automáticamente cuando el contenedor de PostgreSQL se inicia por primera vez

-- Crear la tabla de usuarios
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear índices para mejorar el rendimiento
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- Insertar datos de ejemplo
INSERT INTO users (email, name, password_hash) VALUES
    ('brian@example.com', 'Brian Flores', '$2a$10$hf22hk4tsQD4qo7nNwapz.h0O8Q8uQxuctUWa9AvcQzltoIo2pBka'),
    ('otro@example.com', 'Otro Usuario', '$2a$10$6shNHjBUbtJ5ah4CTKKvKupmh8A7lIY5.wO6/Iq4B6yPVYeqgAKh6')
ON CONFLICT (email) DO NOTHING;

-- Crear función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Crear trigger para actualizar updated_at
CREATE TRIGGER update_users_updated_at 
    BEFORE UPDATE ON users 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column(); 