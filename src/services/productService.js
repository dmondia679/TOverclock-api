import { Product } from "../models/product.js";

export class ProductService {

    static async getAllProducts(filters) {
        if (filters.precioMax && filters.precioMax < 0) { filters.precioMax = 0 };
        return await Product.findAllProducts(filters);
    }

    static async getProduct(id) {
        return await Product.findProduct(id)
    }
}

