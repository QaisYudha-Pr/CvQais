// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  modules: [
    '@nuxt/content',
    '@nuxt/eslint',
    '@nuxt/ui',
    '@artmizu/nuxt-prometheus',
    '@askdoppler/nuxt',
    '@atoms-studio/nuxt-swiftsearch',
    '@nuxthub/core',
    '@nuxtjs/supabase',
  ],
  supabase: {
    redirect: false
  },
  css: ['~/assets/css/main.css'],
  devtools: { enabled: true },
  content: {
    // Konfigurasi tambahan untuk Nuxt Content v3 jika diperlukan
  },
  future: {
    compatibilityVersion: 4,
  },
  compatibilityDate: '2024-04-03',
})