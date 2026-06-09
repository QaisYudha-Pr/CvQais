<script setup lang="ts">
const route = useRoute()

const breadcrumbs = computed(() => {
  const path = route.path
  const parts = path.split('/').filter(Boolean)
  
  if (parts.length === 0) {
    return [{ label: 'Home', to: '/' }]
  }
  
  const crumbs = [{ label: 'Home', to: '/' }]
  
  parts.forEach((part, index) => {
    const to = '/' + parts.slice(0, index + 1).join('/')
    const label = part.charAt(0).toUpperCase() + part.slice(1).replace('-', ' ')
    crumbs.push({ label, to })
  })
  
  return crumbs
})
</script>

<template>
  <div class="bg-gray-50 dark:bg-gray-900 border-b border-gray-200 dark:border-gray-800 py-3">
    <UContainer>
      <div class="flex items-center gap-2 text-sm">
        <template v-for="(crumb, index) in breadcrumbs" :key="index">
          <NuxtLink
            :to="crumb.to"
            :class="[
              'hover:text-primary transition',
              index === breadcrumbs.length - 1 ? 'text-gray-900 dark:text-white font-medium' : 'text-gray-600 dark:text-gray-400'
            ]"
          >
            {{ crumb.label }}
          </NuxtLink>
          <UIcon v-if="index < breadcrumbs.length - 1" name="i-heroicons-chevron-right" class="w-4 h-4 text-gray-400" />
        </template>
      </div>
    </UContainer>
  </div>
</template>
