export class Marca {
    static async findAllMarcas() {
        const rows = await pool.query("SELECT * from marcas");
        return rows;
    }
    static async find(id) {
        const rows = await pool.query("SELECT * FROM marcas WHERE marcas = ?", [id]);
        return rows[0];
    }
}