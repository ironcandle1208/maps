import type { MapApiResponse } from '../types/map'

const BACKEND_BASE_URL = import.meta.env.VITE_BACKEND_BASE_URL ?? 'http://localhost:13000'
const MAP_API_PATH = '/api/map_locations'

/**
 * API取得に失敗した場合でも地図表示を継続するためのフォールバック値を返す。
 */
function buildFallbackMapData(): MapApiResponse {
  return {
    center: { lat: 35.681236, lng: 139.767125 },
    zoom: 13,
    locations: []
  }
}

/**
 * Rails APIから地図表示用データを取得する。
 */
export async function fetchMapData(): Promise<MapApiResponse> {
  try {
    const response = await fetch(`${BACKEND_BASE_URL}${MAP_API_PATH}`)

    if (!response.ok) {
      throw new Error(`地図データの取得に失敗しました: ${response.status}`)
    }

    return (await response.json()) as MapApiResponse
  } catch (error) {
    // MVP段階ではAPI障害時も画面確認を優先し、既定の中心点で地図表示する。
    console.error(error)
    return buildFallbackMapData()
  }
}
