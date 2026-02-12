import { Router, Request, Response } from 'express'
import { getPool } from '../config/database'

const router = Router()

// GET /api/services - サービス一覧
router.get('/', async (_req: Request, res: Response) => {
  try {
    const pool = await getPool()
    const result = await pool.request().query(`
      SELECT id, title, description, detail, icon
      FROM services
      WHERE is_active = 1
      ORDER BY sort_order ASC
    `)

    res.json(result.recordset)
  } catch (err) {
    console.error('Error fetching services:', err)
    res.status(500).json({ error: 'サービス情報の取得に失敗しました' })
  }
})

export default router
