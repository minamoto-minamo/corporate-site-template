<script setup lang="ts">
import { ref, reactive } from 'vue'

const form = reactive({
  name: '',
  email: '',
  phone: '',
  subject: '',
  message: '',
})

const isSubmitting = ref(false)
const submitResult = ref<{ success: boolean; message: string } | null>(null)

async function handleSubmit() {
  isSubmitting.value = true
  submitResult.value = null

  try {
    const response = await fetch('/api/contact', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form),
    })

    if (!response.ok) {
      throw new Error('送信に失敗しました')
    }

    submitResult.value = {
      success: true,
      message: 'お問い合わせを受け付けました。担当者より折り返しご連絡いたします。',
    }

    form.name = ''
    form.email = ''
    form.phone = ''
    form.subject = ''
    form.message = ''
  } catch {
    submitResult.value = {
      success: false,
      message: '送信に失敗しました。しばらく経ってから再度お試しください。',
    }
  } finally {
    isSubmitting.value = false
  }
}
</script>

<template>
  <form class="contact-form" @submit.prevent="handleSubmit">
    <div v-if="submitResult" class="form-result" :class="{ success: submitResult.success, error: !submitResult.success }">
      {{ submitResult.message }}
    </div>

    <div class="form-group">
      <label for="name">お名前 <span class="required">*</span></label>
      <input id="name" v-model="form.name" type="text" required placeholder="山田 太郎" />
    </div>

    <div class="form-group">
      <label for="email">メールアドレス <span class="required">*</span></label>
      <input id="email" v-model="form.email" type="email" required placeholder="info@example.com" />
    </div>

    <div class="form-group">
      <label for="phone">電話番号</label>
      <input id="phone" v-model="form.phone" type="tel" placeholder="03-1234-5678" />
    </div>

    <div class="form-group">
      <label for="subject">件名 <span class="required">*</span></label>
      <input id="subject" v-model="form.subject" type="text" required placeholder="お問い合わせ件名" />
    </div>

    <div class="form-group">
      <label for="message">お問い合わせ内容 <span class="required">*</span></label>
      <textarea id="message" v-model="form.message" required placeholder="お問い合わせ内容をご記入ください"></textarea>
    </div>

    <button type="submit" class="btn btn-primary" :disabled="isSubmitting">
      {{ isSubmitting ? '送信中...' : '送信する' }}
    </button>
  </form>
</template>

<style scoped>
.contact-form {
  max-width: 640px;
}

.required {
  color: #e53935;
}

.form-result {
  padding: 16px;
  border-radius: 4px;
  margin-bottom: 24px;
  font-weight: 500;
}

.form-result.success {
  background: #e8f5e9;
  color: #2e7d32;
  border: 1px solid #a5d6a7;
}

.form-result.error {
  background: #ffebee;
  color: #c62828;
  border: 1px solid #ef9a9a;
}
</style>
