<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { RouterLink } from 'vue-router'

interface NewsItem {
  id: number
  title: string
  published_at: string
  category: string
}

interface ServiceItem {
  id: number
  title: string
  description: string
  icon: string
}

const news = ref<NewsItem[]>([])
const services = ref<ServiceItem[]>([])
const loadingNews = ref(true)
const loadingServices = ref(true)

onMounted(async () => {
  try {
    const res = await fetch('/api/news?limit=3')
    const data = await res.json()
    news.value = data.items ?? []
  } catch {
    news.value = []
  } finally {
    loadingNews.value = false
  }

  try {
    const res = await fetch('/api/services')
    services.value = await res.json()
  } catch {
    services.value = []
  } finally {
    loadingServices.value = false
  }
})

function formatDate(dateStr: string): string {
  return new Date(dateStr).toLocaleDateString('ja-JP')
}
</script>

<template>
  <!-- Hero Section -->
  <section class="hero">
    <div class="container hero-content">
      <h1>ビジネスの未来を<br />共に創る</h1>
      <p>お客様の課題を解決し、成長を加速させる<br />トータルソリューションを提供します。</p>
      <div class="hero-actions">
        <RouterLink to="/services" class="btn btn-primary">サービスを見る</RouterLink>
        <RouterLink to="/contact" class="btn btn-outline">お問い合わせ</RouterLink>
      </div>
    </div>
  </section>

  <!-- Services Section -->
  <section class="section">
    <div class="container">
      <h2 class="section-title">サービス</h2>
      <div v-if="loadingServices" class="loading">読み込み中...</div>
      <div v-else class="grid grid-3">
        <div v-for="service in services" :key="service.id" class="card service-card">
          <div class="service-icon">{{ service.icon }}</div>
          <h3>{{ service.title }}</h3>
          <p>{{ service.description }}</p>
        </div>
      </div>
      <div class="section-more">
        <RouterLink to="/services" class="btn btn-outline">すべてのサービスを見る</RouterLink>
      </div>
    </div>
  </section>

  <!-- News Section -->
  <section class="section section-alt">
    <div class="container">
      <h2 class="section-title">ニュース</h2>
      <div v-if="loadingNews" class="loading">読み込み中...</div>
      <div v-else class="news-list">
        <RouterLink
          v-for="item in news"
          :key="item.id"
          :to="`/news/${item.id}`"
          class="news-item"
        >
          <span class="news-date">{{ formatDate(item.published_at) }}</span>
          <span class="news-category">{{ item.category }}</span>
          <span class="news-title">{{ item.title }}</span>
        </RouterLink>
      </div>
      <div class="section-more">
        <RouterLink to="/news" class="btn btn-outline">すべてのニュースを見る</RouterLink>
      </div>
    </div>
  </section>
</template>

<style scoped>
.hero {
  background: linear-gradient(135deg, var(--color-bg-dark) 0%, #16213e 100%);
  color: #fff;
  padding: 120px 0;
}

.hero-content {
  max-width: 640px;
}

.hero h1 {
  font-size: 3rem;
  font-weight: 800;
  line-height: 1.3;
  margin-bottom: 24px;
}

.hero p {
  font-size: 1.15rem;
  color: #ccc;
  margin-bottom: 40px;
  line-height: 1.8;
}

.hero-actions {
  display: flex;
  gap: 16px;
}

.service-card {
  text-align: center;
}

.service-icon {
  font-size: 2.5rem;
  margin-bottom: 16px;
}

.service-card h3 {
  font-size: 1.15rem;
  margin-bottom: 12px;
}

.service-card p {
  color: var(--color-text-light);
  font-size: 0.95rem;
}

.section-alt {
  background: var(--color-bg-light);
}

.section-more {
  text-align: center;
  margin-top: 40px;
}

.news-list {
  max-width: 800px;
  margin: 0 auto;
}

.news-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px 0;
  border-bottom: 1px solid var(--color-border);
  color: var(--color-text);
}

.news-item:hover .news-title {
  color: var(--color-primary);
}

.news-date {
  font-size: 0.85rem;
  color: var(--color-text-light);
  white-space: nowrap;
}

.news-category {
  font-size: 0.75rem;
  background: var(--color-primary);
  color: #fff;
  padding: 2px 10px;
  border-radius: 3px;
  white-space: nowrap;
}

.news-title {
  font-weight: 500;
  transition: color 0.2s;
}

@media (max-width: 768px) {
  .hero {
    padding: 80px 0;
  }

  .hero h1 {
    font-size: 2rem;
  }

  .hero-actions {
    flex-direction: column;
  }

  .news-item {
    flex-wrap: wrap;
    gap: 8px;
  }
}
</style>
