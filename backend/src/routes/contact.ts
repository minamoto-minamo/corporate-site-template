import { Router, Request, Response } from 'express'
import { getPool } from '../config/database'

const router = Router()

// POST /api/contact - お問い合わせ送信
router.post('/', async (req: Request, res: Response) => {
  try {
    const { name, email, phone, subject, message } = req.body

    if (!name || !email || !subject || !message) {
      res.status(400).json({ error: '必須項目を入力してください' })
      return
    }

    const pool = await getPool()
    await pool.request()
      .input('name', name)
      .input('email', email)
      .input('phone', phone || null)
      .input('subject', subject)
      .input('message', message)
      .query(`
        INSERT INTO contacts (name, email, phone, subject, message, created_at)
        VALUES (@name, @email, @phone, @subject, @message, GETDATE())
      `)

    res.status(201).json({ message: 'お問い合わせを受け付けました' })
  } catch (err) {
    console.error('Error saving contact:', err)
    res.status(500).json({ error: 'お問い合わせの送信に失敗しました' })
  }
})

export default router
