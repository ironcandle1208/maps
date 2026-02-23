<script setup lang="ts">
import L, { type Map as LeafletMap } from 'leaflet'
import { onBeforeUnmount, onMounted, ref } from 'vue'
import markerIcon2x from 'leaflet/dist/images/marker-icon-2x.png'
import markerIcon from 'leaflet/dist/images/marker-icon.png'
import markerShadow from 'leaflet/dist/images/marker-shadow.png'
import { fetchMapData } from '../services/mapApi'
import type { MapApiResponse } from '../types/map'

const mapElement = ref<HTMLElement | null>(null)
const isLoading = ref(true)
const errorMessage = ref('')
const locationsCount = ref(0)
let mapInstance: LeafletMap | null = null

/**
 * Leafletのデフォルトマーカー画像パスをVite環境向けに上書きする。
 */
function configureLeafletDefaultIcon(): void {
  L.Icon.Default.mergeOptions({
    iconRetinaUrl: markerIcon2x,
    iconUrl: markerIcon,
    shadowUrl: markerShadow
  })
}

/**
 * 地点配列からマーカーを生成して地図に追加する。
 */
function addLocationMarkers(data: MapApiResponse): void {
  data.locations.forEach((location) => {
    L.marker([location.latitude, location.longitude])
      .addTo(mapInstance as LeafletMap)
      .bindPopup(location.name)
  })
}

/**
 * APIデータを元にLeaflet地図を初期化する。
 */
function renderMap(data: MapApiResponse): void {
  if (!mapElement.value) {
    return
  }

  mapInstance = L.map(mapElement.value).setView([data.center.lat, data.center.lng], data.zoom)

  // MVPでは扱いやすさを優先してOpenStreetMapの標準タイルを利用する。
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    attribution: '&copy; OpenStreetMap contributors'
  }).addTo(mapInstance)

  addLocationMarkers(data)
}

onMounted(async () => {
  try {
    configureLeafletDefaultIcon()
    const mapData = await fetchMapData()
    locationsCount.value = mapData.locations.length
    renderMap(mapData)
  } catch (error) {
    console.error(error)
    errorMessage.value = '地図の初期化中にエラーが発生しました。'
  } finally {
    isLoading.value = false
  }
})

onBeforeUnmount(() => {
  // SPA遷移時にLeafletインスタンスを破棄し、DOMリークを防止する。
  mapInstance?.remove()
  mapInstance = null
})
</script>

<template>
  <section class="map-section">
    <p v-if="isLoading" class="status">地図を読み込み中です...</p>
    <p v-else-if="errorMessage" class="status error">{{ errorMessage }}</p>
    <p v-else class="status">
      地点数: {{ locationsCount }}
    </p>
    <div ref="mapElement" class="map-canvas" />
  </section>
</template>

<style scoped>
.map-section {
  width: min(960px, 100%);
}

.status {
  margin: 0 0 8px;
  color: #374151;
  font-size: 14px;
}

.status.error {
  color: #b91c1c;
}

.map-canvas {
  height: 72vh;
  min-height: 420px;
  border: 1px solid #d1d5db;
  border-radius: 8px;
}
</style>
