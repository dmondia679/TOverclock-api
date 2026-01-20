import { Router } from 'express';
import { ProductsController } from '../controllers/productController.js';

export const productsRouter = Router()

productsRouter.get('/', ProductsController.getProducts)
productsRouter.get('/:id', ProductsController.getProduct)
