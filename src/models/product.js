import pool from "../config/db.js";

export class Product {
    static async findAllProducts({ marca, precioMin, precioMax, vram, interfaz } = {}) {
        let query = `
            SELECT 
                p.*, 
                m.nombre AS marca_nombre,
                c.nombre AS categoria_nombre,
                (
                    SELECT JSON_ARRAYAGG(
                        JSON_OBJECT(
                            'nombre', a.nombre_atributo,
                            'valor', COALESCE(pe.valor_texto, CAST(pe.valor_numerico AS CHAR)),
                            'unidad', COALESCE(a.unidad_medida, '')
                        )
                    )
                    FROM producto_especificaciones pe
                    JOIN atributos a ON pe.id_atributo = a.id_atributo
                    WHERE pe.id_producto = p.id_producto
                ) AS especificaciones
            FROM productos p
            INNER JOIN marcas m ON p.id_marca = m.id_marca
            INNER JOIN categorias c ON p.id_categoria = c.id_categoria
            WHERE 1=1
        `;
        const params = [];

        // Filtros directos (Columnas de la tabla productos)
        if (marca) {
            query += " AND m.nombre = ?";
            params.push(marca);
        }

        if (precioMin) {
            query += " AND p.precio >= ?";
            params.push(precioMin);
        }

        if (precioMax) {
            query += " AND p.precio <= ?";
            params.push(precioMax);
        }

        // Filtro de VRAM (Atributo ID 3)
        if (vram) {
            query += ` AND EXISTS (
            SELECT 1 FROM producto_especificaciones 
            WHERE id_producto = p.id_producto 
            AND id_atributo = 3 
            AND valor_numerico = ?
        )`;
            params.push(vram);
        }

        if (interfaz) {
            query += ` AND EXISTS (
            SELECT 1 FROM producto_especificaciones 
            WHERE id_producto = p.id_producto 
            AND id_atributo = 17 
            AND valor_texto LIKE ?
        )`;
            params.push(`%${interfaz}%`);
        }

        const rows = await pool.query(query, params);
        return rows;
    }

    static async findProduct(id) {
        const query = `
            SELECT 
                p.*, 
                m.nombre AS marca_nombre,
                (
                    SELECT JSON_ARRAYAGG(
                        JSON_OBJECT(
                            'nombre', a.nombre_atributo,
                            'valor', COALESCE(pe.valor_texto, CAST(pe.valor_numerico AS CHAR)),
                            'unidad', COALESCE(a.unidad_medida, '')
                        )
                    )
                    FROM producto_especificaciones pe
                    JOIN atributos a ON pe.id_atributo = a.id_atributo
                    WHERE pe.id_producto = p.id_producto
                ) AS especificaciones
            FROM productos p
            LEFT JOIN marcas m ON p.id_marca = m.id_marca
            WHERE p.id_producto = ?
        `;
        const rows = await pool.query(query, [id]);
        return rows[0];
    }
}



