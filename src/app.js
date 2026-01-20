import express, { json, text } from 'express'
import path from 'path'
import pool, { initializeDatabase } from './config/db.js'
import { corsMiddleware } from './middlewares/cors.js'
import { FILTER_DEFAULTS } from './filterConfig.js'
import './config/db.js'
import { productsRouter } from './routes/productsRouter.js'

const PORT = process.env.port ?? 1234
const app = express()

app.use(corsMiddleware())
app.use(express.json())
app.use('/media', express.static(path.resolve('media')))
app.use('/products', productsRouter)

initializeDatabase()

app.listen(PORT, () => {
    console.log(`Servidor levantado en http://localhost:${PORT}`)
})

app.get('/health', (req, res) => {
    return res.json({
        status: 'ok',
        uptime: process.uptime()
    })
})
