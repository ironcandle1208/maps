<script setup lang="ts">
import SimpleMap from './components/SimpleMap.vue'
</script>

<template>
  <main class="app">
    <h1 class="title">Maps MVP</h1>
    <p class="subtitle">Vue + Rails + PostgreSQL + PostGIS</p>
    <SimpleMap />
  </main>
</template>

<style scoped>
.app {
  min-height: 100vh;
  padding: 24px;
  box-sizing: border-box;
  display: grid;
  justify-items: center;
  align-content: start;
  gap: 8px;
}

.title {
  margin: 0;
  font-size: 28px;
  color: #111827;
}

.subtitle {
  margin: 0 0 12px;
  color: #4b5563;
}
</style>
