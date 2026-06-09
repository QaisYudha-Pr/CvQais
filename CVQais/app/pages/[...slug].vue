<script setup lang="ts">
const route = useRoute()

const { data: page } = await useAsyncData('page-' + route.path, () => {
  return queryCollection('content').path(route.path).first()
})

// if (!page.value) {
//   throw createError({ statusCode: 404, statusMessage: 'Page not found', fatal: true })
// }
</script>

<template>
  <UContainer class="py-10">
    <ContentRenderer
      v-if="page"
      :value="page"
    />
    <div v-else class="text-center py-20">
      <h1 class="text-2xl font-bold mb-4">Halaman Tidak Ditemukan</h1>
      <p class="text-gray-500 mb-6">Maaf, konten yang Anda cari ({{ route.path }}) tidak tersedia.</p>
      <UButton to="/" color="black">Kembali ke Beranda</UButton>
    </div>
  </UContainer>
</template>
