<script setup lang="ts">
import { ref, onMounted } from 'vue'

interface Service {
  id: number
  title: string
  description: string
  detail: string
  icon: string
}

const services = ref<Service[]>([])
const loading = ref(true)

onMounted(async () => {
  try {
    const res = await fetch('/api/services')
    services.value = await res.json()
  } catch {
    services.value = []
  } finally {
    loading.value = false
  }
})
</script>

<template>
  <section class="page-hero">
    <div class="container">
      <h1>サービス</h1>
      <p>お客様のビジネスを支えるソリューション</p>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <div v-if="loading" class="loading">読み込み中...</div>
      <div v-else class="services-list">
        <div v-for="service in services" :key="service.id" class="service-block">
          <div class="service-icon">{{ service.icon }}</div>
          <div class="service-body">
            <h2>{{ service.title }}</h2>
            <p class="service-desc">{{ service.description }}</p>
            <p class="service-detail">{{ service.detail }}</p>
          </div>
        </div>
      </div>

      <div v-if="!loading && services.length === 0" class="empty-state">
        <p>サービス情報は準備中です。</p>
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

.services-list {
  display: flex;
  flex-direction: column;
  gap: 48px;
}

.service-block {
  display: flex;
  gap: 32px;
  align-items: flex-start;
  padding: 40px;
  background: #fff;
  border: 1px solid var(--color-border);
  border-radius: 8px;
}

.service-block:hover {
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
}

.service-icon {
  font-size: 3rem;
  flex-shrink: 0;
}

.service-body h2 {
  font-size: 1.3rem;
  margin-bottom: 12px;
}

.service-desc {
  color: var(--color-text-light);
  margin-bottom: 12px;
}

.service-detail {
  font-size: 0.95rem;
  line-height: 1.8;
}

.empty-state {
  text-align: center;
  padding: 48px;
  color: var(--color-text-light);
}

@media (max-width: 768px) {
  .service-block {
    flex-direction: column;
    padding: 24px;
    gap: 16px;
  }

  .page-hero h1 {
    font-size: 1.8rem;
  }
}
</style>
