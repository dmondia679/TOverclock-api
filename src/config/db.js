import mariadb from 'mariadb'
import fs from 'fs'
import path from 'path'

const pool = mariadb.createPool({
    host: '127.0.0.1',
    user: 'user',
    password: 'password',
    database: 'TOverclockDB',
    multipleStatements: true
})

const testConnection = async () => {
    let conn;
    try {
        conn = await pool.getConnection()
        console.log("Conectado a MariaDB")
    } catch (err) {
        console.error('Error:', err)
    } finally {
        if (conn) conn.release()
    }
}

export const initializeDatabase = async () => {
    let conn;
    try {
        conn = await pool.getConnection()
        
        const schemaSQL = fs.readFileSync(path.resolve('resources/schema.sql'), 'utf-8')
        const dataSQL = fs.readFileSync(path.resolve('resources/data.sql'), 'utf-8')

        await conn.query(schemaSQL)
        console.log("Esquema cargado.")

        await conn.query(dataSQL)
        console.log("Datos cargados")
    } catch (e) {
        console.error("Error", e)
        process.exit(1)
    }
    finally {
        if (conn)
            conn.release()
    }
}

export default pool;