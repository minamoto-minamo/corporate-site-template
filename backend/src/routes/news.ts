import { Router, Request, Response } from 'express'
import { getPool } from '../config/database'

const router = Router()

// GET /api/news - ニュース一覧
router.get('/', async (req: Request, res: Response) => {
  try {
    const page = Math.max(1, Number(req.query.page) || 1)
    const limit = Math.min(50, Math.max(1, Number(req.query.limit) || 10))
    const offset = (page - 1) * limit

    const pool = await getPool()

    const countResult = await pool.request().query(
      'SELECT COUNT(*) as total FROM news WHERE is_published = 1'
    )
    const total = countResult.recordset[0].total
    const totalPages = Math.ceil(total / limit)

    const result = await pool.request()
      .input('limit', limit)
      .input('offset', offset)
      .query(`
        SELECT id, title, summary, category, published_at
        FROM news
        WHERE is_published = 1
        ORDER BY published_at DESC
        OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY
      `)

    res.json({
      items: result.recordset,
      page,
      totalPages,
      total,
    })
  } catch (err) {
    console.error('Error fetching news:', err)
    res.status(500).json({ error: 'ニュースの取得に失敗しました' })
  }
})

// GET /api/news/:id - ニュース詳細
router.get('/:id', async (req: Request, res: Response) => {
  try {
    const pool = await getPool()
    const result = await pool.request()
      .input('id', Number(req.params.id))
      .query(`
        SELECT id, title, content, category, published_at
        FROM news
        WHERE id = @id AND is_published = 1
      `)

    if (result.recordset.length === 0) {
      res.status(404).json({ error: '記事が見つかりません' })
      return
    }

    res.json(result.recordset[0])
  } catch (err) {
    console.error('Error fetching news detail:', err)
    res.status(500).json({ error: 'ニュース詳細の取得に失敗しました' })
  }
})

export default router
