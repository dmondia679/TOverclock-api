SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS producto_especificaciones, atributos, categorias, productos, marcas, proveedores;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. TABLAS MAESTRAS
CREATE TABLE marcas (
    id_marca INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    pais_origen VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE proveedores (
    id_proveedor INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    contacto_email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE categorias (
    id_categoria INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL -- Ej: 'Gráficas', 'CPUs', 'Fuentes'
) ENGINE=InnoDB;

-- 2. PRODUCTOS (Estructura base)
CREATE TABLE productos (
    id_producto INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    serie VARCHAR(100), -- Ej: 'Blackwell', 'Zen 5'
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

-- 3. DICCIONARIO DE ATRIBUTOS (El "catálogo" de specs posibles)
CREATE TABLE atributos (
    id_atributo INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre_atributo VARCHAR(100) NOT NULL,
    tipo_dato ENUM('decimal', 'int', 'string', 'boolean') DEFAULT 'string',
    unidad_medida VARCHAR(20), -- Ej: 'GB', 'MHz', 'W', 'GHz'
    id_categoria INT UNSIGNED, -- Opcional: Para saber qué atributos sugerir por categoría
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
) ENGINE=InnoDB;

-- 4. VALORES DE ESPECIFICACIONES (Aquí vive la potencia del sistema)
CREATE TABLE producto_especificaciones (
    id_producto INT UNSIGNED,
    id_atributo INT UNSIGNED,
    valor_texto VARCHAR(255),    -- Para 'GDDR7', 'PCIe 5.0'
    valor_numerico DECIMAL(10,2), -- Para 32, 600, 2.90
    PRIMARY KEY (id_producto, id_atributo),
    CONSTRAINT fk_espec_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE,
    CONSTRAINT fk_espec_atrib FOREIGN KEY (id_atributo) REFERENCES atributos(id_atributo) ON DELETE CASCADE
) ENGINE=InnoDB;