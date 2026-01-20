import cors from 'cors'

const ACCEPTED_ORIGINS = [
    'http://localhost:5173', 'http://localhost:1234', '127.0.0.1', 'http://localhost'
]

export const corsMiddleware = ({ acceptedOrigins = ACCEPTED_ORIGINS } = {}) => {
    return cors({
        origin: (origin, callback) => {

            if (!origin) {
                return callback(null, true)
            }
            if (acceptedOrigins.includes(origin)) {
                return callback(null, true)
            }

            return callback(new Error('Origen no permitido'))
        }
    })
}