<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, RouterLink } from 'vue-router'

interface NewsDetail {
  id: number
  title: string
  content: string
  published_at: string
  category: string
}

const route = useRoute()
const article = ref<NewsDetail | null>(null)
const loading = ref(true)
const error = ref(false)

function formatDate(dateStr: string): string {
  return new Date(dateStr).toLocaleDateString('ja-JP')
}

onMounted(async () => {
  try {
    const res = await fetch(`/api/news/${route.params.id}`)
    if (!res.ok) throw new Error('Not found')
    article.value = await res.json()
  } catch {
    error.value = true
  } finally {
    loading.value = false
  }
})
</script>

<template>
  <section class="section">
    <div class="container">
      <div v-if="loading" class="loading">読み込み中...</div>

      <div v-else-if="error" class="error-state">
        <h2>記事が見つかりません</h2>
        <p>お探しの記事は存在しないか、削除された可能性があります。</p>
        <RouterLink to="/news" class="btn btn-outline">ニュース一覧に戻る</RouterLink>
      </div>

      <article v-else-if="article" class="article">
        <div class="article-meta">
          <span class="article-date">{{ formatDate(article.published_at) }}</span>
          <span class="article-category">{{ article.category }}</span>
        </div>
        <h1 class="article-title">{{ article.title }}</h1>
        <div class="article-content" v-html="article.content"></div>
        <div class="article-footer">
          <RouterLink to="/news" class="btn btn-outline">ニュース一覧に戻る</RouterLink>
        </div>
      </article>
    </div>
  </section>
</template>

<style scoped>
.article {
  max-width: 800px;
  margin: 0 auto;
}

.article-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.article-date {
  font-size: 0.9rem;
  color: var(--color-text-light);
}

.article-category {
  font-size: 0.75rem;
  background: var(--color-primary);
  color: #fff;
  padding: 2px 10px;
  border-radius: 3px;
}

.article-title {
  font-size: 2rem;
  font-weight: 800;
  margin-bottom: 40px;
  line-height: 1.4;
}

.article-content {
  font-size: 1rem;
  line-height: 2;
}

.article-content :deep(p) {
  margin-bottom: 1.5em;
}

.article-content :deep(h2) {
  font-size: 1.3rem;
  margin-top: 2em;
  margin-bottom: 1em;
}

.article-footer {
  margin-top: 64px;
  padding-top: 32px;
  border-top: 1px solid var(--color-border);
}

.error-state {
  text-align: center;
  padding: 64px 0;
}

.error-state h2 {
  margin-bottom: 12px;
}

.error-state p {
  color: var(--color-text-light);
  margin-bottom: 32px;
}

@media (max-width: 768px) {
  .article-title {
    font-size: 1.5rem;
  }
}
</style>
