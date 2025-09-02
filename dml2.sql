
-- Script para gestionar datos de feria
-- Creación de tabla (por si no existe)
CREATE TABLE IF NOT EXISTS feria (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    descripcion VARCHAR(255),
    precio DECIMAL(10,2)
);

-- INSERTS
INSERT INTO feria (nombre, descripcion, precio) VALUES 
('Chocobomba', 'Postre de chocolate artesanal', 3500),
('Algodón de Azúcar', 'Algodón en colores variados', 2000),
('Perro Caliente', 'Con salsa y papas ripio', 8000),
('Hamburguesa', 'Carne de res, queso y vegetales', 12000),
('Jugo Natural', 'De frutas de temporada', 5000);

-- UPDATES (ejemplos)
UPDATE feria SET precio = 4000 WHERE nombre = 'Chocobomba';
UPDATE feria SET descripcion = 'Algodón de colores (rosa, azul, amarillo)' WHERE nombre = 'Algodón de Azúcar';
UPDATE feria SET precio = precio * 1.1 WHERE nombre = 'Perro Caliente';

-- DELETES (ejemplos)
DELETE FROM feria WHERE nombre = 'Hamburguesa';
DELETE FROM feria WHERE precio < 3000;
