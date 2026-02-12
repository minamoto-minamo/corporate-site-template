<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import { RouterLink, useRoute, useRouter } from 'vue-router'

interface NewsItem {
  id: number
  title: string
  published_at: string
  category: string
  summary: string
}

const route = useRoute()
const router = useRouter()

const news = ref<NewsItem[]>([])
const loading = ref(true)
const currentPage = ref(1)
const totalPages = ref(1)
const perPage = 10

async function fetchNews(page: number) {
  loading.value = true
  try {
    const res = await fetch(`/api/news?page=${page}&limit=${perPage}`)
    const data = await res.json()
    news.value = data.items ?? []
    totalPages.value = data.totalPages ?? 1
    currentPage.value = page
  } catch {
    news.value = []
  } finally {
    loading.value = false
  }
}

function goToPage(page: number) {
  router.push({ query: { page: String(page) } })
}

function formatDate(dateStr: string): string {
  return new Date(dateStr).toLocaleDateString('ja-JP')
}

onMounted(() => {
  const page = Number(route.query.page) || 1
  fetchNews(page)
})

watch(
  () => route.query.page,
  (newPage) => {
    const page = Number(newPage) || 1
    fetchNews(page)
  }
)
</script>

<template>
  <section class="page-hero">
    <div class="container">
      <h1>ニュース</h1>
      <p>最新のお知らせ・プレスリリース</p>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <div v-if="loading" class="loading">読み込み中...</div>

      <div v-else>
        <div v-if="news.length === 0" class="empty-state">
          <p>ニュースはまだありません。</p>
        </div>

        <div v-else class="news-list">
          <RouterLink
            v-for="item in news"
            :key="item.id"
            :to="`/news/${item.id}`"
            class="news-card"
          >
            <div class="news-meta">
              <span class="news-date">{{ formatDate(item.published_at) }}</span>
              <span class="news-category">{{ item.category }}</span>
            </div>
            <h2 class="news-title">{{ item.title }}</h2>
            <p class="news-summary">{{ item.summary }}</p>
          </RouterLink>
        </div>

        <div v-if="totalPages > 1" class="pagination">
          <button :disabled="currentPage <= 1" @click="goToPage(currentPage - 1)">前へ</button>
          <button
            v-for="page in totalPages"
            :key="page"
            :class="{ active: page === currentPage }"
            @click="goToPage(page)"
          >
            {{ page }}
          </button>
          <button :disabled="currentPage >= totalPages" @click="goToPage(currentPage + 1)">次へ</button>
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

.news-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.news-card {
  display: block;
  padding: 24px;
  background: #fff;
  border: 1px solid var(--color-border);
  border-radius: 8px;
  color: var(--color-text);
  transition: box-shadow 0.2s;
}

.news-card:hover {
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
  color: var(--color-text);
}

.news-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 8px;
}

.news-date {
  font-size: 0.85rem;
  color: var(--color-text-light);
}

.news-category {
  font-size: 0.75rem;
  background: var(--color-primary);
  color: #fff;
  padding: 2px 10px;
  border-radius: 3px;
}

.news-title {
  font-size: 1.15rem;
  font-weight: 600;
  margin-bottom: 8px;
}

.news-card:hover .news-title {
  color: var(--color-primary);
}

.news-summary {
  font-size: 0.9rem;
  color: var(--color-text-light);
  line-height: 1.6;
}

.empty-state {
  text-align: center;
  padding: 48px;
  color: var(--color-text-light);
}

@media (max-width: 768px) {
  .page-hero h1 {
    font-size: 1.8rem;
  }
}
</style>
