<script setup lang="ts">
const client = useSupabaseClient()

const { data: projects } = await useAsyncData('projects-supabase', async () => {
  const { data } = await client
    .from('projects')
    .select('*')
    .order('created_at', { ascending: false })
  return data
})
</script>

<template>
  <UContainer class="py-10">
    <header class="mb-10">
      <h1 class="text-4xl font-bold mb-4">Portofolio Saya (Supabase)</h1>
      <p class="text-gray-600 dark:text-gray-400">Daftar project yang diambil langsung dari database Supabase.</p>
    </header>

    <div v-if="projects && projects.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <UCard v-for="project in projects" :key="project.id" class="overflow-hidden">
        <template #header>
           <img v-if="project.image" :src="project.image" :alt="project.title" class="w-full h-48 object-cover -m-4 mb-0" />
        </template>
        
        <h3 class="text-xl font-bold mb-2">{{ project.title }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm mb-4 truncate">{{ project.description }}</p>
        
        <div class="flex flex-wrap gap-2 mb-4">
          <UBadge v-for="tag in project.tags" :key="tag" variant="subtle" color="primary">
            {{ tag }}
          </UBadge>
        </div>

        <template #footer>
          <UButton :to="`/projects/${project.slug}`" color="black" variant="solid" block>
            Lihat Detail
          </UButton>
        </template>
      </UCard>
    </div>
    
    <div v-else class="text-center py-20 bg-gray-50 dark:bg-gray-900 rounded-xl border-2 border-dashed border-gray-200 dark:border-gray-800">
      <UIcon name="i-heroicons-database" class="w-12 h-12 mx-auto text-gray-400 mb-4" />
      <p class="text-gray-500">Belum ada project di database Supabase atau koneksi belum diatur.</p>
      <UButton to="https://supabase.com" target="_blank" variant="link" class="mt-2">Cek Dashboard Supabase</UButton>
    </div>
  </UContainer>
</template>
