<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const client = useSupabaseClient()
const loading = ref(false)
const toast = useToast()
const avatarFile = ref<File | null>(null)
const avatarPreview = ref('')

const { data: settings, refresh } = await useAsyncData('admin-settings', async () => {
  const { data } = await client.from('site_settings').select('*').eq('id', 1).single()
  return data
})

const form = ref({
  site_name: '',
  hero_title: '',
  hero_description: '',
  avatar_url: '',
  github_url: '',
  linkedin_url: '',
  twitter_url: ''
})

const handleAvatarChange = (event: Event) => {
  const input = event.target as HTMLInputElement
  const file = input.files?.[0] ?? null

  avatarFile.value = file

  if (avatarPreview.value) {
    URL.revokeObjectURL(avatarPreview.value)
    avatarPreview.value = ''
  }

  if (file) {
    avatarPreview.value = URL.createObjectURL(file)
  }
}

watch(settings, (newSettings) => {
  if (newSettings) {
    form.value = {
      site_name: newSettings.site_name || '',
      hero_title: newSettings.hero_title || '',
      hero_description: newSettings.hero_description || '',
      avatar_url: newSettings.avatar_url || '',
      github_url: newSettings.github_url || '',
      linkedin_url: newSettings.linkedin_url || '',
      twitter_url: newSettings.twitter_url || ''
    }
  }
}, { immediate: true })

const handleSave = async () => {
  try {
    loading.value = true

    let avatarUrl = form.value.avatar_url
    let avatarUploadWarning = ''

    if (avatarFile.value) {
      const fileExt = avatarFile.value.name.split('.').pop() || 'png'
      const fileName = `avatar-${Date.now()}.${fileExt}`
      const filePath = `avatars/${fileName}`

      const { error: uploadError } = await client.storage
        .from('avatars')
        .upload(filePath, avatarFile.value, { upsert: true })

      if (uploadError) {
        if (uploadError.message.toLowerCase().includes('bucket')) {
          avatarUploadWarning = 'Bucket avatars belum dibuat, jadi avatar tidak di-upload. Settings lain tetap tersimpan.'
        } else {
          throw uploadError
        }
      } else {
        const { data } = client.storage.from('avatars').getPublicUrl(filePath)
        avatarUrl = data.publicUrl
      }
    }

    const payload = {
      ...form.value,
      avatar_url: avatarUrl
    }

    const { error } = await client.from('site_settings').update(payload).eq('id', 1)
    
    if (error) throw error

    form.value.avatar_url = avatarUrl
    
    toast.add({
      title: 'Success',
      description: avatarUploadWarning || 'Settings berhasil diperbarui',
      color: 'green'
    })
    await refresh()
    avatarFile.value = null
    if (avatarPreview.value) {
      URL.revokeObjectURL(avatarPreview.value)
      avatarPreview.value = ''
    }
  } catch (e: any) {
    toast.add({
      title: 'Error',
      description: e.message,
      color: 'red'
    })
  } finally {
    loading.value = false
  }
}

onBeforeUnmount(() => {
  if (avatarPreview.value) {
    URL.revokeObjectURL(avatarPreview.value)
  }
})
</script>

<template>
  <UContainer class="py-10 max-w-6xl">
    <div class="mb-10">
      <UButton to="/admin" variant="ghost" icon="i-heroicons-arrow-left" class="mb-4">Kembali ke Dashboard</UButton>
      <h1 class="text-5xl font-black tracking-tight">Pengaturan Situs</h1>
      <p class="text-gray-500 dark:text-gray-400 mt-3 text-lg">Kustomisasi identitas dan konten utama website Anda secara real-time.</p>
    </div>

    <form @submit.prevent="handleSave" class="grid grid-cols-1 lg:grid-cols-12 gap-8">
      <!-- Sidebar Info -->
      <div class="lg:col-span-4 space-y-6">
        <UCard class="bg-primary/5 border-primary/10 overflow-hidden relative">
          <div class="absolute right-0 top-0 p-4 opacity-10">
            <UIcon name="i-heroicons-light-bulb" class="w-16 h-16" />
          </div>
          <div class="relative z-10">
            <h3 class="font-bold text-lg mb-4 flex items-center gap-2">
              <UIcon name="i-heroicons-information-circle" class="text-primary" />
              Panduan Cepat
            </h3>
            <ul class="text-sm space-y-3 text-gray-600 dark:text-gray-300">
              <li class="flex gap-2">
                <span class="text-primary font-bold">01.</span>
                <span>Gunakan link gambar dari GitHub atau Cloudinary untuk Avatar.</span>
              </li>
              <li class="flex gap-2">
                <span class="text-primary font-bold">02.</span>
                <span>Sosial media URL harus diawali dengan <code>https://</code>.</span>
              </li>
              <li class="flex gap-2">
                <span class="text-primary font-bold">03.</span>
                <span>Nama website otomatis terupdate di semua bagian site.</span>
              </li>
            </ul>
          </div>
        </UCard>

        <UButton type="submit" block color="primary" :loading="loading" size="xl" class="shadow-lg shadow-primary/30">
          Simpan Semua Perubahan
        </UButton>
      </div>

      <!-- Main Form Area -->
      <div class="lg:col-span-8 space-y-8">
        <!-- Identitas Dasar -->
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-sm text-gray-500">
              <UIcon name="i-heroicons-globe-alt" class="w-5 h-5 text-blue-500" />
              Konfigurasi Dasar
            </div>
          </template>
          
          <UFormField label="Nama Website" help="Nama ini akan tampil di Navbar dan Footer">
            <UInput v-model="form.site_name" placeholder="Contoh: CVQais" class="w-full" size="xl" />
          </UFormField>
        </UCard>

        <!-- Hero Section -->
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-sm text-gray-500">
              <UIcon name="i-heroicons-sparkles" class="w-5 h-5 text-yellow-500" />
              Konten Banner (Hero)
            </div>
          </template>
          
          <div class="space-y-6">
            <UFormField label="Judul Utama (Hero Title)">
              <UInput v-model="form.hero_title" placeholder="Halo, Saya Qais Yudha" class="w-full" size="lg" />
            </UFormField>
            
            <UFormField label="Deskripsi Hero">
              <UTextarea v-model="form.hero_description" :rows="4" placeholder="Ceritakan singkat siapa Anda..." class="w-full text-base" />
            </UFormField>

            <UFormField label="Foto Profil (Avatar)" help="Pilih file lokal atau isi URL gambar publik">
              <div class="space-y-4">
                <input
                  type="file"
                  accept="image/*"
                  class="block w-full text-sm text-gray-500 file:mr-4 file:rounded-xl file:border-0 file:bg-primary file:px-4 file:py-2 file:text-sm file:font-semibold file:text-white hover:file:bg-primary/90"
                  @change="handleAvatarChange"
                />

                <div v-if="avatarPreview || form.avatar_url" class="flex items-center gap-4">
                  <img
                    :src="avatarPreview || form.avatar_url"
                    alt="Avatar preview"
                    class="h-20 w-20 rounded-2xl object-cover border border-white/10"
                  />
                  <div class="min-w-0">
                    <p class="text-sm font-medium text-gray-700 dark:text-gray-200">Preview avatar aktif</p>
                    <p class="text-xs text-gray-500 truncate max-w-xs">{{ avatarFile?.name || form.avatar_url }}</p>
                  </div>
                </div>

                <UInput v-model="form.avatar_url" placeholder="https://..." class="w-full" icon="i-heroicons-link" />
              </div>
            </UFormField>
          </div>
        </UCard>

        <!-- Social Media -->
        <UCard>
          <template #header>
            <div class="flex items-center gap-2 font-bold uppercase tracking-wider text-sm text-gray-500">
              <UIcon name="i-heroicons-share" class="w-5 h-5 text-purple-500" />
              Koneksi Sosial
            </div>
          </template>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <UFormField label="GitHub URL">
              <UInput v-model="form.github_url" icon="i-simple-icons-github" placeholder="https://github.com/..." class="w-full" />
            </UFormField>
            
            <UFormField label="LinkedIn URL">
              <UInput v-model="form.linkedin_url" icon="i-simple-icons-linkedin" placeholder="https://linkedin.com/..." class="w-full" />
            </UFormField>

            <UFormField label="Twitter/X URL" class="md:col-span-2">
              <UInput v-model="form.twitter_url" icon="i-simple-icons-twitter" placeholder="https://twitter.com/..." class="w-full" />
            </UFormField>
          </div>
        </UCard>
      </div>
    </form>
  </UContainer>
</template>
