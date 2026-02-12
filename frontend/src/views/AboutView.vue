<script setup lang="ts">
const companyInfo = {
  name: '株式会社コーポレートサイト',
  established: '2020年4月1日',
  capital: '1,000万円',
  ceo: '代表 太郎',
  employees: '50名',
  address: '〒100-0001 東京都千代田区千代田1-1-1',
  tel: '03-1234-5678',
  business: 'ITコンサルティング、システム開発、クラウドサービス',
}

const history = [
  { year: '2020年', event: '会社設立' },
  { year: '2021年', event: 'クラウドサービス事業開始' },
  { year: '2022年', event: '大阪オフィス開設' },
  { year: '2023年', event: '従業員数30名突破' },
  { year: '2024年', event: 'AI事業部新設' },
]
</script>

<template>
  <section class="page-hero">
    <div class="container">
      <h1>会社概要</h1>
      <p>私たちについてご紹介します</p>
    </div>
  </section>

  <!-- Company Info -->
  <section class="section">
    <div class="container">
      <h2 class="section-title">会社情報</h2>
      <table class="info-table">
        <tbody>
          <tr><th>会社名</th><td>{{ companyInfo.name }}</td></tr>
          <tr><th>設立</th><td>{{ companyInfo.established }}</td></tr>
          <tr><th>資本金</th><td>{{ companyInfo.capital }}</td></tr>
          <tr><th>代表者</th><td>{{ companyInfo.ceo }}</td></tr>
          <tr><th>従業員数</th><td>{{ companyInfo.employees }}</td></tr>
          <tr><th>所在地</th><td>{{ companyInfo.address }}</td></tr>
          <tr><th>電話番号</th><td>{{ companyInfo.tel }}</td></tr>
          <tr><th>事業内容</th><td>{{ companyInfo.business }}</td></tr>
        </tbody>
      </table>
    </div>
  </section>

  <!-- History -->
  <section class="section section-alt">
    <div class="container">
      <h2 class="section-title">沿革</h2>
      <div class="timeline">
        <div v-for="item in history" :key="item.year" class="timeline-item">
          <div class="timeline-year">{{ item.year }}</div>
          <div class="timeline-event">{{ item.event }}</div>
        </div>
      </div>
    </div>
  </section>

  <!-- Access -->
  <section class="section">
    <div class="container">
      <h2 class="section-title">アクセス</h2>
      <div class="access-info">
        <p><strong>所在地:</strong> {{ companyInfo.address }}</p>
        <p><strong>最寄り駅:</strong> 東京メトロ千代田線「二重橋前駅」より徒歩5分</p>
        <div class="map-placeholder">
          <p>※ Google Maps埋め込みエリア</p>
        </div>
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

.section-alt {
  background: var(--color-bg-light);
}

.info-table {
  width: 100%;
  max-width: 800px;
  margin: 0 auto;
  border-collapse: collapse;
}

.info-table th,
.info-table td {
  padding: 16px 24px;
  border-bottom: 1px solid var(--color-border);
  text-align: left;
}

.info-table th {
  width: 160px;
  font-weight: 600;
  color: var(--color-text);
  background: var(--color-bg-light);
}

.timeline {
  max-width: 600px;
  margin: 0 auto;
}

.timeline-item {
  display: flex;
  gap: 32px;
  padding: 20px 0;
  border-bottom: 1px solid var(--color-border);
}

.timeline-year {
  font-weight: 700;
  color: var(--color-primary);
  white-space: nowrap;
  min-width: 80px;
}

.access-info {
  max-width: 800px;
  margin: 0 auto;
}

.access-info p {
  margin-bottom: 12px;
}

.map-placeholder {
  margin-top: 24px;
  background: var(--color-bg-light);
  border: 2px dashed var(--color-border);
  border-radius: 8px;
  height: 300px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--color-text-light);
}

@media (max-width: 768px) {
  .page-hero h1 {
    font-size: 1.8rem;
  }

  .info-table th {
    width: 100px;
  }

  .info-table th,
  .info-table td {
    padding: 12px 16px;
    font-size: 0.9rem;
  }
}
</style>
