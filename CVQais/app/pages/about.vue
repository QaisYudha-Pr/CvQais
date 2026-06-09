<script setup lang="ts">
const client = useSupabaseClient()

const { data: settings } = await useAsyncData('site-settings-about', async () => {
  const { data } = await client.from('site_settings').select('*').eq('id', 1).single()
  return data
})

const { data: projects } = await useAsyncData('projects-about', async () => {
  const { data } = await client.from('projects').select('*').limit(3)
  return data || []
})
</script>

<template>
  <div class="min-h-screen flex flex-col">
    <!-- About Section -->
    <UContainer class="py-20 flex-1">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-12 items-center">
        <!-- Content -->
        <div>
          <h1 class="text-5xl font-bold mb-6">
            Tentang <span class="bg-clip-text text-transparent bg-gradient-to-r from-primary to-blue-600">Saya</span>
          </h1>
          <div class="prose prose-invert max-w-none">
            <p class="text-lg text-gray-600 dark:text-gray-400 mb-6">
              Saya adalah seorang developer yang passionate dalam membangun aplikasi web modern dengan teknologi terkini. 
              Spesialisasi saya adalah dalam ekosistem Vue.js dan Nuxt, dengan pengalaman dalam full-stack development.
            </p>
            
            <h3 class="text-2xl font-bold mt-8 mb-4">Keahlian</h3>
            <div class="grid grid-cols-2 gap-4">
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>Laravel</span>
              </div>
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>TypeScript</span>
              </div>
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>Tailwind CSS</span>
              </div>
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>Supabase</span>
              </div>
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>REST API</span>
              </div>
              <div class="flex items-center gap-2">
                <UIcon name="i-heroicons-check" class="text-primary" />
                <span>Database Design</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Image/Stats -->
        <div class="space-y-6">
          <UCard class="bg-gradient-to-br from-primary/10 to-blue-600/10">
            <div class="text-center py-8">
              <UIcon name="i-heroicons-code-bracket" class="text-6xl text-primary mx-auto mb-4" />
              <h4 class="text-2xl font-bold">Full Stack Developer</h4>
              <p class="text-gray-600 dark:text-gray-400 mt-2">Creating amazing web experiences</p>
            </div>
          </UCard>

          <div class="grid grid-cols-2 gap-4">
            <UCard>
              <div class="text-center">
                <div class="text-3xl font-bold text-primary">{{ projects?.length || 0 }}</div>
                <p class="text-sm text-gray-600 dark:text-gray-400 mt-2">Projects</p>
              </div>
            </UCard>
            <UCard>
              <div class="text-center">
                <div class="text-3xl font-bold text-purple-600">3+</div>
                <p class="text-sm text-gray-600 dark:text-gray-400 mt-2">Years Exp</p>
              </div>
            </UCard>
          </div>

          <div v-if="settings?.github_url || settings?.linkedin_url" class="flex gap-4">
            <UButton
              v-if="settings?.github_url"
              :to="settings.github_url"
              target="_blank"
              block
              color="gray"
              icon="i-heroicons-link"
            >
              GitHub
            </UButton>
            <UButton
              v-if="settings?.linkedin_url"
              :to="settings.linkedin_url"
              target="_blank"
              block
              color="gray"
              icon="i-heroicons-link"
            >
              LinkedIn
            </UButton>
          </div>
        </div>
      </div>

      <!-- Featured Projects -->
      <div class="mt-20">
        <h2 class="text-3xl font-bold mb-12 text-center">Featured Projects</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div v-for="project in projects" :key="project.id">
            <UCard class="h-full hover:shadow-lg transition cursor-pointer" :to="`/projects/${project.slug}`">
              <div v-if="project.image" class="mb-4 -m-4 mb-4">
                <img :src="project.image" :alt="project.title" class="w-full h-48 object-cover rounded-t-lg" />
              </div>
              <h3 class="font-bold mb-2">{{ project.title }}</h3>
              <p class="text-sm text-gray-600 dark:text-gray-400 mb-4">{{ project.description }}</p>
              <div class="flex flex-wrap gap-2">
                <UBadge v-for="tag in project.tags" :key="tag" variant="soft">
                  {{ tag }}
                </UBadge>
              </div>
            </UCard>
          </div>
        </div>
      </div>
    </UContainer>
  </div>
</template>

<style scoped>
.prose {
  color: #374151;
}

.dark .prose {
  color: #d1d5db;
}

h3 {
  color: #111827;
}

.dark h3 {
  color: #ffffff;
}
</style>
