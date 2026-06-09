<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const client = useSupabaseClient()
const router = useRouter()
const loading = ref(false)

const form = ref({
  title: '',
  slug: '',
  description: '',
  content: '',
  image: '',
  tags: '',
  link: ''
})

const handleSubmit = async () => {
  try {
    loading.value = true
    const { error } = await client.from('projects').insert([
      {
        ...form.value,
        tags: form.value.tags.split(',').map(t => t.trim()).filter(t => t)
      }
    ])
    
    if (error) throw error
    router.push('/admin')
  } catch (e: any) {
    alert(e.message)
  } finally {
    loading.value = false
  }
}

// Auto-generate slug from title
watch(() => form.value.title, (newTitle) => {
  form.value.slug = newTitle.toLowerCase().replace(/ /g, '-').replace(/[^\w-]+/g, '')
})
</script>

<template>
  <UContainer class="py-10 max-w-6xl">
    <div class="mb-10">
      <UButton to="/admin" variant="ghost" icon="i-heroicons-arrow-left" class="mb-4">Kembali ke Dashboard</UButton>
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
        <div>
          <h1 class="text-4xl font-black tracking-tight">Project Baru</h1>
          <p class="text-gray-500 mt-2 text-lg">Buat entry karya terbaik Anda untuk dipamerkan di portfolio.</p>
        </div>
        <UButton @click="handleSubmit" color="primary" :loading="loading" size="xl" icon="i-heroicons-paper-airplane" class="px-8 shadow-lg shadow-primary/20">
          Publikasikan Sekarang
        </UButton>
      </div>
    </div>

    <form @submit.prevent="handleSubmit" class="grid grid-cols-1 lg:grid-cols-12 gap-8">
      <!-- Main Content -->
      <div class="lg:col-span-8 space-y-6">
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-xs text-gray-500">
              <UIcon name="i-heroicons-document-text" class="w-4 h-4" />
              Konten Utama
            </div>
          </template>
          
          <div class="space-y-6">
            <UFormField label="Judul Project" required help="Gunakan judul yang menarik dan deskriptif">
              <UInput v-model="form.title" placeholder="Contoh: E-Commerce Modern with Nuxt 3" class="w-full" size="xl" />
            </UFormField>

            <UFormField label="Slug (URL)" required help="URL unik untuk project ini">
              <template #label>
                <div class="flex items-center gap-2">
                  <span>Slug (URL)</span>
                  <UBadge variant="soft" size="xs" color="gray">Auto-generated</UBadge>
                </div>
              </template>
              <UInput v-model="form.slug" placeholder="e-commerce-modern" class="w-full font-mono text-sm bg-gray-50 dark:bg-gray-800" />
            </UFormField>

            <UFormField label="Ringkasan (Excerpt)">
              <UInput v-model="form.description" placeholder="Penjelasan singkat project dalam 1 kalimat" class="w-full" size="lg" />
            </UFormField>

            <UFormField label="Konten Detail (Markdown)">
              <UTextarea v-model="form.content" :rows="18" placeholder="# Story behind the project...
## Challenges
## Results" class="w-full font-mono text-base" />
            </UFormField>
          </div>
        </UCard>
      </div>

      <!-- Sidebar -->
      <div class="lg:col-span-4 space-y-6">
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-xs text-gray-500">
              <UIcon name="i-heroicons-identification" class="w-4 h-4" />
              Meta & Link
            </div>
          </template>
          
          <div class="space-y-5">
            <UFormField label="Thumbnail Link">
              <UInput v-model="form.image" placeholder="https://image-url.com/..." icon="i-heroicons-photo" class="w-full" />
            </UFormField>

            <UFormField label="Live Preview Link">
              <UInput v-model="form.link" placeholder="https://project-demo.com" icon="i-heroicons-link" class="w-full" />
            </UFormField>

            <UFormField label="Tags / Tech Stack" help="Pisahkan dengan koma">
              <UInput v-model="form.tags" placeholder="Nuxt, Tailwind, Supabase" icon="i-heroicons-tag" class="w-full" />
            </UFormField>
          </div>
        </UCard>

        <UCard shadow="md" class="bg-primary/5 border-primary/10">
          <h4 class="font-bold text-sm mb-2">Checklist Publikasi:</h4>
          <ul class="text-xs space-y-2 text-gray-600 dark:text-gray-400">
            <li class="flex items-center gap-2">
              <UIcon name="i-heroicons-check-circle" class="text-green-500" /> Judul Terisi
            </li>
            <li class="flex items-center gap-2">
              <UIcon name="i-heroicons-check-circle" class="text-green-500" /> Slug Valid
            </li>
            <li class="flex items-center gap-2">
              <UIcon name="i-heroicons-check-circle" class="text-green-500" /> Gambar Thumbnail
            </li>
          </ul>
        </UCard>
      </div>
    </form>
  </UContainer>
</template>
