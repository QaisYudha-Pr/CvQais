<script setup lang="ts">
const client = useSupabaseClient()
const user = useSupabaseUser()
const router = useRouter()

const email = ref('')
const password = ref('')
const loading = ref(false)
const errorMessage = ref('')

// Redirect jika sudah login
watchEffect(() => {
  if (user.value) {
    router.push('/projects')
  }
})

const handleLogin = async () => {
  try {
    loading.value = true
    errorMessage.value = ''
    
    const { error } = await client.auth.signInWithPassword({
      email: email.value,
      password: password.value,
    })

    if (error) throw error
    
    router.push('/projects')
  } catch (error: any) {
    errorMessage.value = error.message || 'Gagal login'
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="min-h-screen flex items-center justify-center bg-[#0a0a0a] relative overflow-hidden">
    <!-- Background Decor -->
    <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[800px] h-[800px] bg-primary/10 rounded-full blur-[120px] pointer-events-none"></div>

    <UCard class="max-w-md w-full relative z-10 border-white/10 bg-white/5 backdrop-blur-2xl">
      <template #header>
        <div class="text-center py-4">
          <div class="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-primary/20 mb-6 border border-primary/20">
            <UIcon name="i-heroicons-shield-check" class="w-8 h-8 text-primary" />
          </div>
          <h2 class="text-4xl font-black text-white tracking-tight">Admin Portal</h2>
          <p class="mt-2 text-gray-500">Silakan masuk untuk akses dashboard.</p>
        </div>
      </template>

      <UAlert
        v-if="errorMessage"
        title="Error"
        :description="errorMessage"
        color="red"
        variant="subtle"
        class="mb-8"
        icon="i-heroicons-exclamation-circle"
      />

      <form class="space-y-6" @submit.prevent="handleLogin">
        <UFormField label="Alamat Email" name="email">
          <UInput 
            v-model="email" 
            type="email" 
            placeholder="admin@example.com" 
            icon="i-heroicons-envelope" 
            size="xl"
            class="w-full"
            required 
          />
        </UFormField>

        <UFormField label="Kata Sandi" name="password">
          <UInput 
            v-model="password" 
            type="password" 
            icon="i-heroicons-lock-closed" 
            size="xl"
            class="w-full"
            required 
          />
        </UFormField>

        <UButton type="submit" block color="primary" :loading="loading" size="xl" class="font-bold shadow-lg shadow-primary/20 mt-8">
          {{ loading ? 'Mengautentikasi...' : 'Masuk Ke Panel' }}
        </UButton>
      </form>
      
      <div class="mt-10 text-center">
        <p class="text-xs text-gray-500 uppercase tracking-widest leading-relaxed">
          Authorized Personnel Only<br>
          <span class="text-gray-600">Secure Database Encryption Active</span>
        </p>
      </div>
    </UCard>
  </div>
</template>
