<script setup lang="ts">
import { RouterLink } from 'vue-router'

const currentYear = new Date().getFullYear()
</script>

<template>
  <footer class="footer">
    <div class="footer-inner container">
      <div class="footer-grid">
        <div class="footer-brand">
          <div class="footer-logo">Corporate<span>Site</span></div>
          <p class="footer-desc">
            お客様のビジネスの成長を支援する<br />
            トータルソリューションを提供します。
          </p>
        </div>

        <div class="footer-links">
          <h4>ページ</h4>
          <ul>
            <li><RouterLink to="/">ホーム</RouterLink></li>
            <li><RouterLink to="/about">会社概要</RouterLink></li>
            <li><RouterLink to="/services">サービス</RouterLink></li>
            <li><RouterLink to="/news">ニュース</RouterLink></li>
            <li><RouterLink to="/contact">お問い合わせ</RouterLink></li>
          </ul>
        </div>

        <div class="footer-contact">
          <h4>お問い合わせ</h4>
          <ul>
            <li>〒100-0001</li>
            <li>東京都千代田区千代田1-1-1</li>
            <li>TEL: 03-1234-5678</li>
            <li>Email: info@example.com</li>
          </ul>
        </div>
      </div>

      <div class="footer-bottom">
        <p>&copy; {{ currentYear }} CorporateSite. All rights reserved.</p>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.footer {
  background: var(--color-bg-dark);
  color: #ccc;
  padding: 64px 0 0;
}

.footer-grid {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr;
  gap: 48px;
}

.footer-logo {
  font-size: 1.5rem;
  font-weight: 700;
  color: #fff;
  margin-bottom: 16px;
}

.footer-logo span {
  color: var(--color-primary);
}

.footer-desc {
  font-size: 0.9rem;
  line-height: 1.8;
}

.footer-links h4,
.footer-contact h4 {
  color: #fff;
  font-size: 1rem;
  margin-bottom: 16px;
}

.footer-links ul,
.footer-contact ul {
  list-style: none;
}

.footer-links li,
.footer-contact li {
  margin-bottom: 8px;
  font-size: 0.9rem;
}

.footer-links a {
  color: #ccc;
}

.footer-links a:hover {
  color: #fff;
}

.footer-bottom {
  margin-top: 48px;
  padding: 24px 0;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  text-align: center;
  font-size: 0.85rem;
}

@media (max-width: 768px) {
  .footer-grid {
    grid-template-columns: 1fr;
    gap: 32px;
  }
}
</style>
