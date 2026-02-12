<script setup lang="ts">
import ContactForm from '../components/ContactForm.vue'
</script>

<template>
  <section class="page-hero">
    <div class="container">
      <h1>お問い合わせ</h1>
      <p>お気軽にご相談ください</p>
    </div>
  </section>

  <section class="section">
    <div class="container contact-layout">
      <div class="contact-info">
        <h2>お問い合わせ先</h2>
        <div class="info-item">
          <h3>電話でのお問い合わせ</h3>
          <p class="info-value">03-1234-5678</p>
          <p class="info-note">受付時間: 平日 9:00〜18:00</p>
        </div>
        <div class="info-item">
          <h3>メールでのお問い合わせ</h3>
          <p class="info-value">info@example.com</p>
        </div>
        <div class="info-item">
          <h3>所在地</h3>
          <p>〒100-0001</p>
          <p>東京都千代田区千代田1-1-1</p>
        </div>
      </div>

      <div class="contact-form-wrapper">
        <h2>フォームでのお問い合わせ</h2>
        <p class="form-note"><span class="required">*</span> は必須項目です</p>
        <ContactForm />
      </div>
    </div>
  </section>
</template>

<style scoped>
.page-hero {
  background: linear-gradient(135deg, var(--color-bg-dark) 0%, #16213e 100%);
  color: #fff;
  padding: 80px 0;
  text-align: center;
}

.page-hero h1 {
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 12px;
}

.page-hero p {
  color: #ccc;
  font-size: 1.1rem;
}

.contact-layout {
  display: grid;
  grid-template-columns: 1fr 2fr;
  gap: 64px;
}

.contact-info h2,
.contact-form-wrapper h2 {
  font-size: 1.3rem;
  margin-bottom: 24px;
}

.info-item {
  margin-bottom: 24px;
}

.info-item h3 {
  font-size: 0.9rem;
  color: var(--color-text-light);
  margin-bottom: 4px;
}

.info-value {
  font-size: 1.2rem;
  font-weight: 600;
}

.info-note {
  font-size: 0.85rem;
  color: var(--color-text-light);
}

.form-note {
  font-size: 0.85rem;
  color: var(--color-text-light);
  margin-bottom: 24px;
}

.required {
  color: #e53935;
}

@media (max-width: 768px) {
  .contact-layout {
    grid-template-columns: 1fr;
    gap: 48px;
  }

  .page-hero h1 {
    font-size: 1.8rem;
  }
}
</style>
