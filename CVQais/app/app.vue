<script setup lang="ts">
const route = useRoute()

const showBreadcrumb = computed(() => route.path !== '/')
</script>

<template>
  <UApp>
    <NuxtRouteAnnouncer />
    <Navbar />
    <Breadcrumb v-if="showBreadcrumb" />
    <NuxtPage />
    <Footer />
  </UApp>
</template>