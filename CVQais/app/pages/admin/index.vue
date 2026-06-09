<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const client = useSupabaseClient()
const { data: projects, refresh } = await useAsyncData('admin-projects', async () => {
  const { data } = await client.from('projects').select('*').order('created_at', { ascending: false })
  return data
})

const stats = computed(() => ({
  total: projects.value?.length || 0,
  latestDate: projects.value?.[0]?.created_at ? new Date(projects.value[0].created_at).toLocaleDateString() : '-'
}))

const deleteProject = async (id: number) => {
  if (!confirm('Yakin ingin menghapus project ini?')) return
  
  const { error } = await client.from('projects').delete().eq('id', id)
  if (!error) {
    await refresh()
  }
}
</script>

<template>
  <UContainer class="py-10">
    <div class="mb-10">
      <h1 class="text-4xl font-black tracking-tight">Admin Dashboard</h1>
      <p class="text-gray-500 mt-2">Selamat datang kembali! Berikut adalah ringkasan project Anda.</p>
    </div>
      
    <!-- Stats Section -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-12">
      <UCard class="overflow-hidden group relative">
        <div class="absolute right-0 top-0 p-4 opacity-10 group-hover:scale-110 transition-transform">
          <UIcon name="i-heroicons-briefcase" class="w-24 h-24" />
        </div>
        <div class="relative z-10">
          <p class="text-sm font-bold text-gray-500 uppercase tracking-widest">Total Projects</p>
          <div class="text-5xl font-black text-primary mt-1">{{ stats.total }}</div>
        </div>
      </UCard>
      
      <UCard class="overflow-hidden group relative border-l-4 border-purple-500">
        <div class="absolute right-0 top-0 p-4 opacity-10 group-hover:scale-110 transition-transform">
          <UIcon name="i-heroicons-calendar" class="w-24 h-24" />
        </div>
        <div class="relative z-10">
          <p class="text-sm font-bold text-gray-500 uppercase tracking-widest">Update Terakhir</p>
          <div class="text-3xl font-black text-gray-900 dark:text-white mt-2">{{ stats.latestDate }}</div>
        </div>
      </UCard>
    </div>

    <div class="flex flex-col md:flex-row justify-between items-center mb-6 gap-4">
      <h2 class="text-2xl font-bold flex items-center gap-2">
        <UIcon name="i-heroicons-list-bullet" class="text-primary" />
        Daftar Project
      </h2>
      <div class="flex gap-3 w-full md:w-auto">
        <UButton to="/admin/settings" color="gray" variant="soft" icon="i-heroicons-cog-6-tooth" size="lg" class="flex-1 md:flex-none">Settings</UButton>
        <UButton to="/admin/new" color="primary" icon="i-heroicons-plus" size="lg" class="flex-1 md:flex-none">Tambah Project</UButton>
      </div>
    </div>

    <UCard v-if="projects && projects.length > 0">
      <UTable :rows="projects" :columns="[
        { accessorKey: 'title', header: 'Judul' },
        { accessorKey: 'slug', header: 'Slug' },
        { accessorKey: 'created_at', header: 'Dibuat' },
        { accessorKey: 'actions', header: 'Aksi' }
      ]">
        <template #created_at-cell="{ row }">
          {{ new Date(row.getValue('created_at')).toLocaleDateString() }}
        </template>
        <template #actions-cell="{ row }">
          <div class="flex gap-2">
            <UButton :to="`/admin/edit/${row.original.id}`" variant="ghost" icon="i-heroicons-pencil-square" color="gray" />
            <UButton @click="deleteProject(row.original.id)" variant="ghost" icon="i-heroicons-trash" color="red" />
          </div>
        </template>
      </UTable>
    </UCard>
    
    <div v-else class="text-center py-20 bg-gray-50 rounded-xl">
      <p class="text-gray-500">Belum ada project. Mulai tambah project pertama Anda!</p>
    </div>
  </UContainer>
</template>
