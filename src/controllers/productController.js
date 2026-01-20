import { ProductService } from "../services/productService.js"

export class ProductsController {

    static async getProducts(req, res) {
        try {
            const products = await ProductService.getAllProducts()
            res.status(200).json(products)
        }
        catch (e) {
            res.status(500).json({ message: "Error al obtener productos", error: e })
        }
    }

    static async getProduct(req, res) {
        const { id } = req.params
        try {
            const product = await ProductService.getProduct(id)
            if (!product) { return res.status(404).json({ message: `Producto no encontrado con id: ${id}` }) }

            res.status(200).json(product)
        } catch (e) {
            res.status(500).json({ message: `Error al obtener el producto: ${id}`, error: e })
        }
    }

    static async getProducts(req, res) {
        try {
            const { marca, precioMax, vram } = req.query;
            const products = await ProductService.getFiltered({ marca, precioMax, vram });
            res.json(products);
        } catch (e) {
            res.status(500).json({ error: e.message });
        }
    }
}

