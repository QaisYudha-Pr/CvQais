<script setup lang="ts">
const client = useSupabaseClient()

const { data: settings } = await useAsyncData('site-settings-footer', async () => {
  const { data } = await client.from('site_settings').select('*').eq('id', 1).single()
  return data
})
</script>

<template>
  <footer class="border-t border-gray-200/80 dark:border-white/10 bg-white/90 dark:bg-black/60 backdrop-blur-xl py-12 mt-20 transition-colors duration-300">
    <UContainer>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-12 mb-8">
        <!-- Brand -->
        <div>
          <h3 class="text-xl font-bold bg-clip-text text-transparent bg-linear-to-r from-primary to-blue-600 mb-2">
            {{ settings?.site_name || 'CVQais' }}
          </h3>
          <p class="text-gray-600 dark:text-gray-400 text-sm">
            Portfolio berbasis CMS dengan Supabase
          </p>
        </div>

        <!-- Links -->
        <div>
          <h4 class="font-semibold mb-4 text-gray-900 dark:text-white">Menu</h4>
          <ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
            <li><NuxtLink to="/" class="hover:text-primary transition">Home</NuxtLink></li>
            <li><NuxtLink to="/projects" class="hover:text-primary transition">Projects</NuxtLink></li>
            <li><NuxtLink to="/about" class="hover:text-primary transition">About</NuxtLink></li>
          </ul>
        </div>

        <!-- Social -->
        <div>
          <h4 class="font-semibold mb-4 text-gray-900 dark:text-white">Follow</h4>
          <div class="flex gap-4">
            <UButton
              v-if="settings?.github_url"
              :to="settings.github_url"
              target="_blank"
              icon="i-heroicons-link"
              variant="ghost"
              size="sm"
              color="gray"
            >
              GitHub
            </UButton>
            <UButton
              v-if="settings?.linkedin_url"
              :to="settings.linkedin_url"
              target="_blank"
              icon="i-heroicons-link"
              variant="ghost"
              size="sm"
              color="gray"
            >
              LinkedIn
            </UButton>
          </div>
        </div>
      </div>

      <div class="border-t border-gray-200/80 dark:border-white/10 pt-8 text-center text-sm text-gray-600 dark:text-gray-400">
        <p>&copy; {{ new Date().getFullYear() }} {{ settings?.site_name || 'CVQais' }}. All rights reserved.</p>
      </div>
    </UContainer>
  </footer>
</template>
