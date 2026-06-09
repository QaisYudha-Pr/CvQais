<template>
  <nav class="border-b border-gray-200 dark:border-gray-800 bg-white/80 dark:bg-black/80 backdrop-blur sticky top-0 z-50">
    <UContainer>
      <div class="flex h-16 items-center justify-between">
        <NuxtLink to="/" class="text-xl font-bold text-primary">
          CVQais
        </NuxtLink>
        <div class="flex items-center gap-6">
          <NuxtLink to="/" class="text-sm font-medium hover:text-primary transition-colors">Home</NuxtLink>
          <NuxtLink to="/projects" class="text-sm font-medium hover:text-primary transition-colors">Projects</NuxtLink>
          <NuxtLink to="/about" class="text-sm font-medium hover:text-primary transition-colors">About</NuxtLink>
          <UColorModeButton />
        </div>
      </div>
    </UContainer>
  </nav>
</template>
