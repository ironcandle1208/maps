export interface MapCenter {
  lat: number
  lng: number
}

export interface MapLocation {
  id: number
  name: string
  latitude: number
  longitude: number
}

export interface MapApiResponse {
  center: MapCenter
  zoom: number
  locations: MapLocation[]
}
