import { ProductService } from "../services/productService.js"

export class ProductsController {

    static async getProducts(req, res) {
        try {
            const { marca, precioMin, precioMax, vram } = req.query;
            const products = await ProductService.getAllProducts({ marca, precioMin, precioMax, vram })

            const productosFormateados = products.map(row => ({
                id_producto: row.id_producto,
                nombre: row.nombre,
                precio: row.precio,
                stock: row.stock,
                image: row.image,
                serie: row.serie,
                // Agrupamos la info de marca
                marca: {
                    id: row.id_marca,
                    nombre: row.marca_nombre,
                    pais: row.pais_origen
                },
                // Agrupamos la info de categoría
                categoria: {
                    id: row.id_categoria,
                    nombre: row.categoria_nombre
                },
                especificaciones: typeof row.especificaciones === 'string'
                    ? JSON.parse(row.especificaciones)
                    : row.especificaciones
            }));
            res.status(200).json(productosFormateados)
        }
        catch (e) {
            res.status(500).json({ message: "Error al obtener productos", error: e })
        }
    }

    static async getProduct(req, res) {
        const { id } = req.params
        try {
            const row = await ProductService.getProduct(id)
            if (!row) { return res.status(404).json({ message: `Producto no encontrado con id: ${id}` }) }

            const productoFormateado = {
                id_producto: row.id_producto,
                nombre: row.nombre,
                precio: row.precio,
                stock: row.stock,
                image: row.image,
                serie: row.serie,
                marca: {
                    id: row.id_marca,
                    nombre: row.marca_nombre
                },
                categoria: {
                    id: row.id_categoria,
                    nombre: row.categoria_nombre
                },
                especificaciones: typeof row.especificaciones === 'string'
                    ? JSON.parse(row.especificaciones)
                    : row.especificaciones
            };

            res.status(200).json(productoFormateado)
        } catch (e) {
            res.status(500).json({ message: `Error al obtener el producto: ${id}`, error: e })
        }
    }
}

