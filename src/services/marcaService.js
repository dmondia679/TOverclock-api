import { Marca } from "../models/marca";

export class MarcaService {

    static async getAll() {
        return await Marca.findAllMarcas()
    }

    static async get(id) {
        return await Marca.find(id)
    }
}

