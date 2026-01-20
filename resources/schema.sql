SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS especificaciones_almacenamiento, especificaciones_psu, especificaciones_gabinete, 
                     especificaciones_mobo, especificaciones_ram, especificaciones_cpu, 
                     especificaciones_gpu, especificaciones_refrigeracion, productos, marcas, proveedores, categorias;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE marcas (
    id_marca INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    pais_origen VARCHAR(50) -- Añadida la columna que faltaba
) ENGINE=InnoDB;

CREATE TABLE proveedores (
    id_proveedor INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    contacto_email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE categorias (
    id_categoria INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE productos (
    id_producto INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    serie VARCHAR(100),
    id_marca INT UNSIGNED,
    id_proveedor INT UNSIGNED,
    id_categoria INT UNSIGNED,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    image VARCHAR(255),
    CONSTRAINT fk_producto_marca FOREIGN KEY (id_marca) REFERENCES marcas(id_marca),
    CONSTRAINT fk_producto_prov FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor),
    CONSTRAINT fk_producto_cat FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
) ENGINE=InnoDB;

-- Tablas de especificaciones detalladas
CREATE TABLE especificaciones_gpu (
    id_gpu INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    id_producto INT UNSIGNED NOT NULL,
    vram_gb INT,
    tipo_memoria VARCHAR(20),
    frecuencia_mhz INT,
    CONSTRAINT fk_gpu_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE especificaciones_cpu (
    id_cpu INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    id_producto INT UNSIGNED NOT NULL,
    nucleos INT,
    hilos INT,
    socket VARCHAR(20),
    CONSTRAINT fk_cpu_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE especificaciones_ram (
    id_ram INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    id_producto INT UNSIGNED NOT NULL,
    capacidad_gb INT,
    tecnologia VARCHAR(10),
    velocidad_mhz INT,
    CONSTRAINT fk_ram_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE especificaciones_almacenamiento (
    id_storage INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    id_producto INT UNSIGNED NOT NULL,
    tipo VARCHAR(50), -- NVMe, SATA SSD, HDD
    capacidad_gb INT,
    CONSTRAINT fk_storage_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
) ENGINE=InnoDB;