module Api
  class MapLocationsController < ApplicationController
    DEFAULT_ZOOM = 13

    def index
      locations = MapLocation.order(:id)

      render json: {
        center: map_center(locations),
        zoom: DEFAULT_ZOOM,
        locations: locations.map(&:as_map_payload)
      }
    end

    private

    # 返却地点が空の場合でも地図を表示できるよう、既定中心点を返す。
    def map_center(locations)
      primary_location = locations.first
      return default_center if primary_location.blank?

      {
        lat: primary_location.coordinates.latitude,
        lng: primary_location.coordinates.longitude
      }
    end

    # MVPで初期表示する中心点(東京駅)を返す。
    def default_center
      { lat: 35.681236, lng: 139.767125 }
    end
  end
end
