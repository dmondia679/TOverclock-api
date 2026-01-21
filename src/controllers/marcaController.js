import { MarcaService } from "../services/marcaService";

export class MarcaController {

    static async getMarcas(req, res) {
        try {
            const marcas = await MarcaService.getAll()
            res.status(200).json(marcas)
        }
        catch (e) {
            res.status(500).json({ message: "Error al obtener marcas", error: e })
        }
    }

    static async get(req, res) {
        const { id } = req.params
        try {
            const marca = await MarcaService.get(id)
            if (!marca) { return res.status(404).json({ message: `Marca no encontrada con id: ${id}` }) }

            res.status(200).json(marca)
        } catch (e) {
            res.status(500).json({ message: `Error al obtener la marca: ${id}`, error: e })
        }
    }
}

