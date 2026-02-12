import express from 'express'
import cors from 'cors'
import dotenv from 'dotenv'
import newsRouter from './routes/news'
import servicesRouter from './routes/services'
import contactRouter from './routes/contact'
import { errorHandler } from './middleware/errorHandler'
import { closePool } from './config/database'

dotenv.config({ path: '../.env' })

const app = express()
const PORT = Number(process.env.PORT) || 4000

// Middleware
app.use(cors())
app.use(express.json())

// Routes
app.use('/api/news', newsRouter)
app.use('/api/services', servicesRouter)
app.use('/api/contact', contactRouter)

// Health check
app.get('/api/health', (_req, res) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() })
})

// Error handler
app.use(errorHandler)

// Start server
const server = app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`)
})

// Graceful shutdown
process.on('SIGTERM', async () => {
  console.log('SIGTERM received, shutting down...')
  server.close()
  await closePool()
  process.exit(0)
})

process.on('SIGINT', async () => {
  console.log('SIGINT received, shutting down...')
  server.close()
  await closePool()
  process.exit(0)
})
