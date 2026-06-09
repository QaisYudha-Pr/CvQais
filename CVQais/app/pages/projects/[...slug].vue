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

const { data: relatedProjects } = await useAsyncData('related-projects-' + slug, async () => {
  if (!project.value) return []
  
  const { data } = await client
    .from('projects')
    .select('*')
    .neq('id', project.value.id)
    .limit(3)
  return data || []
})
</script>

<template>
  <div v-if="project">
    <!-- Hero Section -->
    <div v-if="project.image" class="w-full h-96 overflow-hidden">
      <img :src="project.image" :alt="project.title" class="w-full h-full object-cover" />
    </div>

    <!-- Content -->
    <UContainer class="py-10 max-w-4xl">
      <UButton to="/projects" variant="ghost" icon="i-heroicons-arrow-left" class="mb-8">
        Kembali ke Daftar Project
      </UButton>

      <header class="mb-10">
        <h1 class="text-5xl font-extrabold mb-4">{{ project.title }}</h1>
        <p class="text-xl text-gray-600 dark:text-gray-400 mb-4">{{ project.description }}</p>
        
        <!-- Tags -->
        <div v-if="project.tags?.length" class="flex flex-wrap gap-2 mb-6">
          <UBadge v-for="tag in project.tags" :key="tag" variant="soft">
            {{ tag }}
          </UBadge>
        </div>

        <!-- Action Buttons -->
        <div class="flex gap-4">
          <UButton
            v-if="project.link"
            :to="project.link"
            target="_blank"
            color="primary"
            icon="i-heroicons-arrow-top-right-on-square"
          >
            Kunjungi Project
          </UButton>
          <UButton
            to="/projects"
            variant="outline"
            icon="i-heroicons-arrow-left"
          >
            Lihat Proyek Lain
          </UButton>
        </div>
      </header>

      <!-- Content -->
      <UCard class="mb-12">
        <div class="prose prose-invert max-w-none dark:prose-invert">
          <p v-if="project.content" class="whitespace-pre-wrap">{{ project.content }}</p>
          <div v-else class="text-gray-500">Belum ada deskripsi detail untuk project ini.</div>
        </div>
      </UCard>

      <!-- Related Projects -->
      <div v-if="relatedProjects?.length">
        <h2 class="text-3xl font-bold mb-8">Proyek Lainnya</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <NuxtLink
            v-for="related in relatedProjects"
            :key="related.id"
            :to="`/projects/${related.slug}`"
            class="group"
          >
            <UCard class="h-full hover:shadow-lg transition">
              <div v-if="related.image" class="mb-4 -m-4 mb-4 overflow-hidden rounded-t-lg">
                <img
                  :src="related.image"
                  :alt="related.title"
                  class="w-full h-40 object-cover group-hover:scale-105 transition"
                />
              </div>
              <h3 class="font-bold mb-2 group-hover:text-primary transition">{{ related.title }}</h3>
              <p class="text-sm text-gray-600 dark:text-gray-400">{{ related.description }}</p>
            </UCard>
          </NuxtLink>
        </div>
      </div>
    </UContainer>
  </div>

  <div v-else class="py-20 text-center">
    <UIcon name="i-heroicons-exclamation-triangle" class="w-16 h-16 mx-auto text-yellow-500 mb-4" />
    <h1 class="text-2xl font-bold">Project Tidak Ditemukan</h1>
    <p class="text-gray-500 mb-6">Pastikan slug "{{ slug }}" sudah ada di tabel 'projects' Supabase.</p>
    <UButton to="/projects" color="black">Lihat Daftar Project</UButton>
  </div>
</template>
