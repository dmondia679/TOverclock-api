-- 1. LIMPIEZA DE DATOS
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE producto_especificaciones;
TRUNCATE TABLE productos;
TRUNCATE TABLE atributos;
TRUNCATE TABLE categorias;
TRUNCATE TABLE marcas;
TRUNCATE TABLE proveedores;
SET FOREIGN_KEY_CHECKS = 1;

-- 2. TABLAS MAESTRAS
INSERT INTO marcas (id_marca, nombre, pais_origen) VALUES 
(1, 'ASUS', 'Taiwán'), (2, 'NVIDIA', 'EE. UU.'), (3, 'AMD', 'EE. UU.'),
(4, 'Intel', 'EE. UU.'), (5, 'Corsair', 'EE. UU.'), (6, 'Samsung', 'Corea del Sur'),
(7, 'MSI', 'Taiwán'), (8, 'Seasonic', 'Taiwán'), (9, 'Western Digital', 'EE. UU.'),
(10, 'G.Skill', 'Taiwán'), (11, 'Crucial', 'EE. UU.'), (12, 'NZXT', 'EE. UU.'),
(13, 'Lian Li', 'Taiwán');

INSERT INTO categorias (id_categoria, nombre) VALUES 
(1, 'GPU'), (2, 'CPU'), (3, 'RAM'), (4, 'SSD'), (5, 'Motherboard'), (6, 'PSU'), (7, 'Cooling');

INSERT INTO proveedores (id_proveedor, nombre, contacto_email) VALUES 
(1, 'TechDistribuidora', 'contacto@tech.com');

-- 3. DEFINICIÓN DE ATRIBUTOS
INSERT INTO atributos (id_atributo, nombre_atributo, tipo_dato, unidad_medida) VALUES 
(1, 'Arquitectura', 'string', NULL),
(2, 'Núcleos / CUDA', 'int', NULL),
(3, 'VRAM', 'int', 'GB'),
(4, 'Tipo Memoria', 'string', NULL),
(5, 'TGP / Consumo', 'int', 'W'),
(6, 'Núcleos Físicos', 'int', NULL),
(7, 'Hilos / Threads', 'int', NULL),
(8, 'Socket', 'string', NULL),
(9, 'Frecuencia Boost', 'decimal', 'GHz'),
(10, 'Capacidad', 'int', 'GB'),
(11, 'Velocidad', 'int', 'MHz'),
(12, 'Tecnología', 'string', NULL),
(13, 'Certificación', 'string', NULL),
(14, 'Modularidad', 'string', NULL),
(15, 'Tamaño Radiador', 'int', 'mm'),
(16, 'Fases de Poder', 'int', NULL),
(17, 'Versión PCIe', 'string', NULL),
(18, 'Dimensiones', 'string', 'mm'),
(19, 'Iluminación', 'string', NULL),
(20, 'Escritura', 'int', 'MB/s'),
(21, 'Latencia CL', 'int', NULL),
(22, 'Caché L3', 'int', 'MB');

-- 4. PRODUCTOS (MANTENIENDO TUS VALORES DE IMAGEN)
INSERT INTO productos (id_producto, nombre, serie, id_marca, id_proveedor, id_categoria, precio, stock, image) VALUES 
(1, 'GeForce RTX 5090 Founders Edition', '50-Series', 2, 1, 1, 2499.99, 2, 'rtx5090.png'),
(2, 'Ryzen 9 9950X', 'Zen 5', 3, 1, 2, 649.00, 10, 'ryzen9k.png'),
(3, 'Corsair AX1600i Digital', 'AX-Series', 5, 1, 6, 609.99, 5, 'ax1600i.png'),
(4, 'Trident Z5 RGB 64GB Kit', 'DDR5-8000', 10, 1, 3, 385.00, 15, 'tridentz5.png'),
(5, 'Samsung 990 Pro 4TB', '990 Pro', 6, 1, 4, 345.00, 25, '990pro.png'),
(6, 'Intel Core Ultra 9 285K', 'Arrow Lake', 4, 1, 2, 629.00, 8, 'ultra9_285k.png'),
(7, 'Radeon RX 7900 XTX Nitro+', 'RDNA 3', 3, 1, 1, 1049.99, 4, 'rx7900xtx.png'),
(8, 'ROG Maximus Z890 Hero', 'ROG Series', 1, 1, 5, 799.00, 6, 'z890hero.png'),
(9, 'MSI MEG X870E GODLIKE', 'MEG Series', 7, 1, 5, 1199.00, 3, 'x870godlike.png'),
(10, 'Crucial T705 2TB Gen5', 'T-Series', 11, 1, 4, 315.00, 10, 't705.png'),
(11, 'Corsair Vengeance RGB 32GB', 'DDR5', 5, 1, 3, 125.00, 40, 'Vengeance-RGB-DDR5-2UP-32GB-GRAY_01.png'),
(12, 'NZXT Kraken Elite 360 RGB', 'Kraken', 12, 1, 7, 299.99, 12, 'nzxtkrakenelite.png'),
(13, 'Lian Li Galahad II LCD', 'Galahad', 13, 1, 7, 260.00, 15, 'galahad2.png'),
(14, 'Seasonic Prime TX-1300', 'Prime', 8, 1, 6, 520.00, 7, 'prime_tx1300.png'),
(15, 'MSI MPG A1000G PCIE5', 'MPG', 7, 1, 6, 199.00, 20, 'a1000g.png');

-- 5. ESPECIFICACIONES TÉCNICAS
INSERT INTO producto_especificaciones (id_producto, id_atributo, valor_texto, valor_numerico) VALUES 
(1, 1, 'Blackwell', NULL), (1, 3, NULL, 32), (1, 5, NULL, 600), (1, 18, '336x140x61', NULL), (1, 19, 'ARGB', NULL),
(2, 6, NULL, 16), (2, 8, 'AM5', NULL), (2, 9, NULL, 5.7), (2, 22, NULL, 64),
(3, 5, NULL, 1600), (3, 13, '80+ Titanium', NULL), (3, 14, 'Full Modular', NULL),
(4, 10, NULL, 64), (4, 11, NULL, 8000), (4, 21, NULL, 34), (4, 19, 'RGB Sync', NULL),
(5, 10, NULL, 4000), (5, 11, NULL, 7450), (5, 20, NULL, 6900), (5, 17, 'Gen4 x4', NULL),
(6, 6, NULL, 24), (6, 8, 'LGA1851', NULL), (6, 22, NULL, 36), (6, 5, NULL, 125),
(7, 3, NULL, 24), (7, 5, NULL, 355), (7, 18, '320x135x71', NULL), (7, 19, 'Nitro Glow', NULL),
(8, 8, 'LGA1851', NULL), (8, 16, NULL, 22), (8, 17, 'PCIe 5.0', NULL), (8, 4, 'DDR5', NULL),
(9, 8, 'AM5', NULL), (9, 16, NULL, 24), (9, 17, 'PCIe 5.0', NULL), (9, 19, 'M-Vision Dashboard', NULL),
(10, 10, NULL, 2000), (10, 11, NULL, 14500), (10, 20, NULL, 12700), (10, 17, 'Gen5 x4', NULL),
(11, 10, NULL, 32), (11, 11, NULL, 6000), (11, 21, NULL, 30), (11, 19, 'RGB', NULL),
(12, 15, NULL, 360), (12, 19, '2.36" LCD', NULL), (12, 12, 'Asetek 7th Gen', NULL),
(13, 15, NULL, 360), (13, 19, '2.8" LCD', NULL), (13, 12, 'Dual Chamber', NULL),
(14, 5, NULL, 1300), (14, 13, '80+ Titanium', NULL), (14, 17, 'ATX 3.0', NULL),
(15, 5, NULL, 1000), (15, 13, '80+ Gold', NULL), (15, 17, 'ATX 3.0', NULL);