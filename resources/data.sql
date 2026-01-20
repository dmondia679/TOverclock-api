-- Marcas
INSERT INTO marcas (nombre, pais_origen) VALUES 
('ASUS', 'Taiwán'),
('NVIDIA', 'EE. UU.'),
('AMD', 'EE. UU.'),
('Intel', 'EE. UU.'),
('Corsair', 'EE. UU.'),
('Samsung', 'Corea del Sur'),
('MSI', 'Taiwán'),
('Seasonic', 'Taiwán'),
('Western Digital', 'EE. UU.');

-- Categorías
INSERT INTO categorias (nombre) VALUES ('GPU'), ('CPU'), ('RAM'), ('SSD'), ('Motherboard'), ('PSU');

-- Proveedores
INSERT INTO proveedores (nombre, contacto_email) VALUES ('TechDistribuidora', 'contacto@tech.com');

-- --- PRODUCTOS ---

-- 1. GPU
INSERT INTO productos (nombre, serie, id_marca, id_proveedor, id_categoria, precio, stock, image) 
VALUES ('GeForce RTX 4090 ROG Strix', '40-Series', 1, 1, 1, 1999.99, 5, 'rogstrix_4090rtx.png');
INSERT INTO especificaciones_gpu (id_producto, vram_gb, tipo_memoria, frecuencia_mhz) VALUES (1, 24, 'GDDR6X', 2610);

-- 2. CPU
INSERT INTO productos (nombre, serie, id_marca, id_proveedor, id_categoria, precio, stock, image) 
VALUES ('Core i9-14900K', '14th Gen', 4, 1, 2, 589.00, 12, 'i914900k.png');
INSERT INTO especificaciones_cpu (id_producto, nucleos, hilos, socket) VALUES (2, 24, 32, 'LGA1700');

-- 3. RAM
INSERT INTO productos (nombre, serie, id_marca, id_proveedor, id_categoria, precio, stock, image) 
VALUES ('Dominator Platinum RGB', 'DDR5', 5, 1, 3, 210.50, 20, 'dominatorplatinumrgbddr5.png');
INSERT INTO especificaciones_ram (id_producto, capacidad_gb, tecnologia, velocidad_mhz) VALUES (3, 32, 'DDR5', 6200);

-- 4. Almacenamiento
INSERT INTO productos (nombre, serie, id_marca, id_proveedor, id_categoria, precio, stock, image) 
VALUES ('Black SN850X 2TB', 'SN850', 9, 1, 4, 155.00, 30, 'sn850xsn850.png');
INSERT INTO especificaciones_almacenamiento (id_producto, tipo, capacidad_gb) VALUES (4, 'NVMe M.2 SSD', 2000);