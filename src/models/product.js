import pool from "../config/db.js";

export class Product {
    static async findAllProducts() {
        return await pool.query("SELECT * FROM productos")
    }

    static async findProduct(id) {
        const rows = await pool.query("SELECT * FROM productos WHERE id_producto = ?", [id]);
        return rows[0];
    }

    static async findFiltered({ marca, precioMax, vram }) {
        let query = "SELECT * FROM productos WHERE 1=1";
        const params = [];

        if (marca) {
            query += " AND marca = ?";
            params.push(marca);
        }
        if (precioMax) {
            query += " AND precio <= ?";
            params.push(precioMax);
        }
        if (vram) {
            query += " AND vram = ?";
            params.push(vram);
        }

        return await pool.query(query, params);
    }
}

