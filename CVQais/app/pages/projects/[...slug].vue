<script setup lang="ts">
const route = useRoute()
const client = useSupabaseClient()
const slug = route.params.slug[0]

const { data: project } = await useAsyncData('project-' + slug, async () => {
  const { data } = await client
    .from('projects')
    .select('*')
    .eq('slug', slug)
    .single()
  return data
})

if (!project.value) {
  throw createError({ statusCode: 404, statusMessage: 'Project not found', fatal: true })
}
</script>

<template>
  <UContainer v-if="project" class="py-10 max-w-4xl">
    <UButton to="/projects" variant="ghost" icon="i-heroicons-arrow-left" class="mb-8">
      Kembali ke Daftar Project
    </UButton>

    <header class="mb-10">
      <img v-if="project.image" :src="project.image" :alt="project.title" class="w-full h-[400px] object-cover rounded-xl mb-8" />
      
      <div class="flex flex-wrap gap-2 mb-4">
        <UBadge v-for="tag in project.tags" :key="tag" variant="subtle" color="primary">
          {{ tag }}
        </UBadge>
      </div>

      <h1 class="text-4xl font-extrabold mb-4">{{ project.title }}</h1>
      <p class="text-xl text-gray-600 dark:text-gray-400 mb-6">{{ project.description }}</p>
      
      <div class="flex items-center gap-4 text-sm text-gray-500">
        <span>Dibuat pada: {{ new Date(project.created_at).toLocaleDateString('id-ID', { year: 'numeric', month: 'long', day: 'numeric' }) }}</span>
        <UButton v-if="project.link" :to="project.link" target="_blank" color="primary" variant="link" icon="i-heroicons-link">
          Lihat Live Project
        </UButton>
      </div>
    </header>

    <UDivider class="my-10" />

    <div class="prose prose-primary dark:prose-invert max-w-none">
      <!-- Menggunakan MDC untuk render markdown dari Supabase -->
      <MDC v-if="project.content" :value="project.content" />
      <p v-else>Tidak ada deskripsi detail.</p>
    </div>
  </UContainer>
</template>
