<script setup lang="ts">
type SiteSettings = {
  site_name?: string | null
  hero_title?: string | null
  hero_description?: string | null
  avatar_url?: string | null
  github_url?: string | null
  linkedin_url?: string | null
  twitter_url?: string | null
}

const client = useSupabaseClient()
const siteSettings = reactive<SiteSettings>({})

const { data } = await useAsyncData('site-settings', async () => {
  const { data } = await client.from('site_settings').select('*').eq('id', 1).single()
  return data as SiteSettings | null
})

watchEffect(() => {
  Object.assign(siteSettings, data.value ?? {})
})

const stats = [
  { label: 'Technology', value: 'Nuxt 4', color: 'text-primary' },
  { label: 'Database', value: 'Supabase', color: 'text-emerald-500' },
  { label: 'Styling', value: 'Tailwind 4', color: 'text-sky-500' },
  { label: 'Deployment', value: 'Vercel', color: 'text-white' }
]
</script>

<template>
  <div class="min-h-screen bg-white text-gray-900 dark:bg-[#020202] dark:text-white selection:bg-primary/30 selection:text-white font-sans transition-colors duration-300">
    <!-- Hero Section -->
    <section class="relative min-h-screen flex items-center pt-20 overflow-hidden">
      <!-- Background Effects -->
      <div class="absolute inset-0 z-0">
        <div class="absolute top-[-10%] left-[-10%] w-150 h-150 bg-primary/20 rounded-full blur-[120px] animate-pulse"></div>
        <div class="absolute bottom-[-10%] right-[-10%] w-125 h-125 bg-purple-600/10 rounded-full blur-[150px]"></div>
        <div class="absolute inset-0 bg-[url('https://grainy-gradients.vercel.app/noise.svg')] opacity-20 mix-blend-overlay pointer-events-none"></div>
        <div class="absolute inset-0 bg-linear-to-b from-white/70 via-white/30 to-transparent dark:from-black/40 dark:via-black/10 dark:to-transparent pointer-events-none"></div>
      </div>

      <UContainer class="relative z-10 w-full">
        <div class="grid lg:grid-cols-12 gap-12 items-center">
          <!-- Left side: Text -->
          <div class="lg:col-span-7 space-y-10">
            <div 
              class="inline-flex items-center gap-3 px-4 py-2 rounded-full bg-white/5 border border-white/10 backdrop-blur-xl text-primary-400 text-sm font-semibold tracking-wide"
            >
              <span class="flex h-2 w-2 relative">
                <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-primary opacity-75"></span>
                <span class="relative inline-flex rounded-full h-2 w-2 bg-primary"></span>
              </span>
              READY TO COLLABORATE
            </div>

            <h1 class="text-6xl md:text-8xl font-black leading-[0.9] tracking-tighter text-gray-950 dark:text-white">
              {{ siteSettings.hero_title || 'Crafting Digital' }}
              <span class="block text-transparent bg-clip-text bg-linear-to-r from-primary via-purple-500 to-blue-500">
                Masterpieces.
              </span>
            </h1>

            <p class="text-xl text-gray-600 dark:text-gray-400 max-w-2xl leading-relaxed font-light">
              {{ siteSettings.hero_description || 'I engineer high-performance web applications with a focus on immersive user experiences and scalable architecture.' }}
            </p>

            <div class="flex flex-wrap gap-6 items-center">
              <UButton 
                to="/projects" 
                size="xl" 
                color="primary" 
                class="px-10 py-5 rounded-2xl font-bold shadow-2xl shadow-primary/30 hover:scale-105 transition-all duration-300"
              >
                Explore Projects
              </UButton>
              <div class="flex items-center gap-4">
                <UButton 
                  v-if="siteSettings.github_url"
                  :to="siteSettings.github_url" 
                  target="_blank" 
                  icon="i-simple-icons-github" 
                  color="neutral" 
                  variant="ghost" 
                  size="xl"
                  class="rounded-xl border border-white/5 hover:bg-white/10"
                />
                <UButton 
                  v-if="siteSettings.linkedin_url"
                  :to="siteSettings.linkedin_url" 
                  target="_blank" 
                  icon="i-simple-icons-linkedin" 
                  color="neutral" 
                  variant="ghost" 
                  size="xl"
                  class="rounded-xl border border-white/5 hover:bg-white/10"
                />
              </div>
            </div>
          </div>

          <!-- Right side: Image/Graphic -->
          <div class="lg:col-span-5 relative">
            <div class="relative group">
              <div class="absolute inset-0 bg-linear-to-tr from-primary/30 to-purple-600/30 blur-[100px] group-hover:blur-[120px] transition-all duration-500 rounded-full"></div>
              
              <div class="relative aspect-4/5 rounded-[3rem] overflow-hidden border border-white/10 bg-white/5 backdrop-blur-2xl shadow-2xl">
                <img 
                  :src="siteSettings.avatar_url || '/avatar.svg'" 
                  alt="Profile"
                  class="w-full h-full object-cover transition-transform duration-1000 group-hover:scale-110"
                />
                
                <!-- Overlay Card -->
                <div class="absolute bottom-6 left-6 right-6 p-6 rounded-3xl bg-black/60 backdrop-blur-md border border-white/10">
                  <div class="flex items-center justify-between">
                    <div>
                      <div class="text-xs text-gray-400 uppercase tracking-widest mb-1">Based in</div>
                      <div class="text-white font-bold">Indonesia</div>
                    </div>
                    <div class="px-3 py-1 rounded-lg bg-primary/20 text-primary text-xs font-bold border border-primary/30">
                      FULL-STACK
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </UContainer>
    </section>

    <!-- Marquee/Stats -->
    <div class="py-20 bg-gray-50/90 dark:bg-white/5 backdrop-blur-sm border-y border-gray-200 dark:border-white/5 transition-colors duration-300">
      <UContainer>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-12">
          <div v-for="stat in stats" :key="stat.label" class="text-center group">
            <div class="text-4xl font-black mb-2 transition-transform group-hover:-translate-y-1" :class="stat.color">
              {{ stat.value }}
            </div>
            <div class="text-xs text-gray-500 dark:text-gray-500 uppercase tracking-[0.2em] font-medium">{{ stat.label }}</div>
          </div>
        </div>
      </UContainer>
    </div>

    <!-- Featured Section -->
    <section class="py-32 bg-white dark:bg-[#020202] transition-colors duration-300">
      <UContainer>
        <div class="flex flex-col md:flex-row justify-between items-end mb-20 gap-8">
          <div class="max-w-xl space-y-4">
            <h2 class="text-5xl font-bold tracking-tight text-gray-950 dark:text-white">Selected Works.</h2>
            <div class="h-1.5 w-20 bg-primary rounded-full"></div>
            <p class="text-gray-600 dark:text-gray-400 text-lg">A collection of projects where functionality meets aesthetic excellence.</p>
          </div>
          <UButton to="/projects" variant="link" color="primary" icon="i-heroicons-arrow-long-right" trailing class="text-lg font-bold">
            View All Projects
          </UButton>
        </div>

        <!-- Project Placeholder Grid -->
        <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
          <div v-for="i in 3" :key="i" class="group relative aspect-video rounded-3xl overflow-hidden bg-gray-50 dark:bg-white/5 border border-gray-200 dark:border-white/10 hover:border-primary/50 transition-all cursor-pointer">
            <div class="absolute inset-0 bg-linear-to-t from-black/80 via-black/20 to-transparent opacity-0 group-hover:opacity-100 transition-opacity flex flex-col justify-end p-8">
              <h3 class="text-2xl font-bold">Project Overview</h3>
              <p class="text-gray-400">Coming soon...</p>
            </div>
            <div class="absolute inset-0 flex items-center justify-center text-white/10 text-6xl font-black group-hover:scale-150 transition-transform">
              0{{ i }}
            </div>
          </div>
        </div>
      </UContainer>
    </section>

    <!-- CTA Section -->
    <section class="py-32 bg-primary/5 dark:bg-primary/5 relative transition-colors duration-300">
      <div class="absolute top-0 left-1/2 -translate-x-1/2 w-full h-px bg-linear-to-r from-transparent via-primary/50 to-transparent"></div>
      <UContainer class="text-center space-y-12">
        <h2 class="text-5xl md:text-7xl font-black max-w-4xl mx-auto leading-tight text-gray-950 dark:text-white">
          Have a vision for your next big thing?
        </h2>
        <UButton 
          to="/about" 
          size="xl" 
          color="neutral" 
          variant="outline"
          class="px-12 py-6 rounded-full text-xl font-bold border-2 hover:bg-white hover:text-black transition-all"
        >
          Let's talk.
        </UButton>
      </UContainer>
    </section>
  </div>
</template>

<style scoped>
@keyframes blob {
  0% { transform: translate(0px, 0px) scale(1); }
  33% { transform: translate(30px, -50px) scale(1.1); }
  66% { transform: translate(-20px, 20px) scale(0.9); }
  100% { transform: translate(0px, 0px) scale(1); }
}
.animate-blob {
  animation: blob 7s infinite;
}
</style>
