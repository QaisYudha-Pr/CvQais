<script setup lang="ts">
const client = useSupabaseClient()
const searchQuery = ref('')
const selectedTags = ref<string[]>([])

const { data: projects } = await useAsyncData('projects-supabase', async () => {
  const { data } = await client
    .from('projects')
    .select('*')
    .order('created_at', { ascending: false })
  return data
})

const allTags = computed(() => {
  const tags = new Set<string>()
  projects.value?.forEach(p => {
    p.tags?.forEach(t => tags.add(t))
  })
  return Array.from(tags).sort()
})

const filteredProjects = computed(() => {
  if (!projects.value) return []
  
  return projects.value.filter(project => {
    const matchesSearch = !searchQuery.value || 
      project.title.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
      project.description?.toLowerCase().includes(searchQuery.value.toLowerCase())
    
    const matchesTags = selectedTags.value.length === 0 || 
      selectedTags.value.some(tag => project.tags?.includes(tag))
    
    return matchesSearch && matchesTags
  })
})
</script>

<template>
  <UContainer class="py-10">
    <header class="mb-10">
      <h1 class="text-4xl font-bold mb-4">Portofolio Saya</h1>
      <p class="text-gray-600 dark:text-gray-400">Daftar project yang dikelola melalui CMS Supabase.</p>
    </header>

    <!-- Search & Filter -->
    <div class="mb-8 space-y-4">
      <UInput
        v-model="searchQuery"
        placeholder="Cari project..."
        icon="i-heroicons-magnifying-glass"
        class="w-full"
      />
      
      <div v-if="allTags.length > 0" class="flex flex-wrap gap-2">
        <UButton
          v-for="tag in allTags"
          :key="tag"
          :color="selectedTags.includes(tag) ? 'primary' : 'gray'"
          :variant="selectedTags.includes(tag) ? 'solid' : 'outline'"
          size="sm"
          @click="selectedTags.includes(tag) ? selectedTags.splice(selectedTags.indexOf(tag), 1) : selectedTags.push(tag)"
        >
          {{ tag }}
        </UButton>
      </div>
    </div>

    <div v-if="filteredProjects && filteredProjects.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <UCard v-for="project in filteredProjects" :key="project.id" class="overflow-hidden hover:shadow-lg transition-shadow">
        <template #header>
           <img v-if="project.image" :src="project.image" :alt="project.title" class="w-full h-48 object-cover -m-4 mb-0" />
           <div v-else class="w-full h-48 bg-gradient-to-br from-gray-200 to-gray-300 -m-4 mb-0 flex items-center justify-center">
             <UIcon name="i-heroicons-image" class="w-12 h-12 text-gray-400" />
           </div>
        </template>
        
        <h3 class="text-xl font-bold mb-2">{{ project.title }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm mb-4 line-clamp-2">{{ project.description }}</p>
        
        <div class="flex flex-wrap gap-2 mb-4">
          <UBadge v-for="tag in project.tags" :key="tag" variant="subtle" color="primary" class="text-xs">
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
      <UIcon name="i-heroicons-magnifying-glass" class="w-12 h-12 mx-auto text-gray-400 mb-4" />
      <p class="text-gray-500">Tidak ada project yang cocok dengan filter Anda.</p>
    </div>
  </UContainer>
</template>
