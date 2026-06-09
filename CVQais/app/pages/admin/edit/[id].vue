<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const route = useRoute()
const router = useRouter()
const client = useSupabaseClient()
const loading = ref(false)
const projectId = parseInt(route.params.id as string)

const { data: project } = await useAsyncData('project-' + projectId, async () => {
  const { data } = await client.from('projects').select('*').eq('id', projectId).single()
  return data
})

const form = ref({
  title: '',
  slug: '',
  description: '',
  content: '',
  image: '',
  tags: '',
  link: ''
})

watch(project, (newProject) => {
  if (newProject) {
    form.value = {
      title: newProject.title,
      slug: newProject.slug,
      description: newProject.description || '',
      content: newProject.content || '',
      image: newProject.image || '',
      tags: (newProject.tags || []).join(', '),
      link: newProject.link || ''
    }
  }
})

const handleSubmit = async () => {
  try {
    loading.value = true
    const { error } = await client.from('projects').update({
      ...form.value,
      tags: form.value.tags.split(',').map(t => t.trim()).filter(t => t)
    }).eq('id', projectId)
    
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
    <div class="mb-10 text-center lg:text-left">
      <UButton to="/admin" variant="ghost" icon="i-heroicons-arrow-left" class="mb-4">Kembali ke Dashboard</UButton>
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-6">
        <div>
          <h1 class="text-4xl font-black tracking-tight">Edit: {{ project?.title || 'Loading...' }}</h1>
          <p class="text-gray-500 mt-2 text-lg">Sesuaikan detail project agar tetap relevan dengan update terbaru.</p>
        </div>
        <div class="flex gap-4">
          <UButton @click="handleSubmit" color="primary" :loading="loading" size="xl" icon="i-heroicons-check-circle" class="px-10 shadow-lg shadow-primary/20">
            Simpan Perubahan
          </UButton>
        </div>
      </div>
    </div>

    <form @submit.prevent="handleSubmit" class="grid grid-cols-1 lg:grid-cols-12 gap-8">
      <!-- Main Content -->
      <div class="lg:col-span-8 space-y-6">
        <UCard shadow="md">
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-xs text-gray-500">
              <UIcon name="i-heroicons-document-text" class="w-4 h-4" />
              Konten Project
            </div>
          </template>
          
          <div class="space-y-6">
            <UFormField label="Judul Project" required>
              <UInput v-model="form.title" placeholder="Contoh: My Awesome App" class="w-full" size="xl" />
            </UFormField>

            <UFormField label="Slug (URL)" required help="Ganti slug dengan hati-hati jika project sudah dipublikasikan">
              <UInput v-model="form.slug" placeholder="my-awesome-app" class="w-full font-mono text-sm bg-gray-50 dark:bg-gray-800" />
            </UFormField>

            <UFormField label="Deskripsi Singkat">
              <UInput v-model="form.description" placeholder="Penjelasan singkat project" class="w-full" size="lg" />
            </UFormField>

            <UFormField label="Konten Detail (Markdown)">
              <UTextarea v-model="form.content" :rows="18" placeholder="# Detail Project..." class="w-full font-mono text-base" />
            </UFormField>
          </div>
        </UCard>
      </div>

      <!-- Sidebar -->
      <div class="lg:col-span-4 space-y-6">
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-xs text-gray-500 text">
              <UIcon name="i-heroicons-photo" class="w-4 h-4" />
              Aset & Media
            </div>
          </template>
          <div class="space-y-5">
            <UFormField label="URL Gambar (Link)">
              <UInput v-model="form.image" placeholder="https://..." icon="i-heroicons-photo" class="w-full" />
              <div v-if="form.image" class="mt-4 aspect-video rounded-xl overflow-hidden border border-gray-200 dark:border-gray-700 bg-gray-50">
                <img :src="form.image" class="w-full h-full object-cover" />
              </div>
            </UFormField>

            <UFormField label="URL Project (Link)">
              <UInput v-model="form.link" placeholder="https://..." icon="i-heroicons-link" class="w-full" />
            </UFormField>

            <UFormField label="Tags / Tech Stack">
              <UInput v-model="form.tags" placeholder="Nuxt, Vue, Supabase" icon="i-heroicons-tag" class="w-full" />
            </UFormField>
          </div>
        </UCard>

        <UButton to="/admin" block variant="ghost" color="gray" size="lg">
          Batalkan & Keluar
        </UButton>
      </div>
    </form>
  </UContainer>
</template>
