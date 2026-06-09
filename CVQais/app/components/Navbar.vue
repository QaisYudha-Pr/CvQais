<script setup lang="ts">
const user = useSupabaseUser()
const client = useSupabaseClient()
const router = useRouter()

const { data: settings } = await useAsyncData('site-settings-nav', async () => {
  const { data } = await client.from('site_settings').select('*').eq('id', 1).single()
  return data
})

const logout = async () => {
  await client.auth.signOut()
  router.push('/')
}
</script>

<template>
  <nav class="sticky top-0 z-50 border-b border-black/5 dark:border-white/10 bg-white/75 dark:bg-black/60 backdrop-blur-xl shadow-[0_1px_0_rgba(255,255,255,0.04)] dark:shadow-[0_1px_0_rgba(255,255,255,0.02)]">
    <UContainer>
      <div class="flex h-16 items-center justify-between">
        <NuxtLink to="/" class="text-xl font-bold bg-clip-text text-transparent bg-linear-to-r from-primary to-blue-600">
          {{ settings?.site_name || 'CVQais' }}
        </NuxtLink>
        <div class="flex items-center gap-4">
          <NuxtLink to="/" class="text-sm font-medium text-gray-700 dark:text-gray-200 hover:text-primary transition-colors">Home</NuxtLink>
          <NuxtLink to="/projects" class="text-sm font-medium text-gray-700 dark:text-gray-200 hover:text-primary transition-colors">Projects</NuxtLink>
          <NuxtLink to="/about" class="text-sm font-medium text-gray-700 dark:text-gray-200 hover:text-primary transition-colors">About</NuxtLink>
          
          <template v-if="user">
            <NuxtLink to="/admin" class="text-sm font-medium text-primary hover:text-primary/80 transition-colors">Admin</NuxtLink>
            <UButton size="xs" color="red" variant="ghost" @click="logout" icon="i-heroicons-arrow-right-on-rectangle">Logout</UButton>
          </template>
          <template v-else>
            <NuxtLink to="/login" class="text-sm font-medium text-gray-700 dark:text-gray-200 hover:text-primary transition-colors">Login</NuxtLink>
          </template>
          
          <UColorModeButton />
        </div>
      </div>
    </UContainer>
  </nav>
</template>
