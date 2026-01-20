import { Product } from "../models/product.js";

export class ProductService {

    static async getAllProducts() {
        const products = await Product.findAllProducts();
        return products;
    }

    static async getProduct(id) {
        return await Product.findProduct(id)
    }
}

