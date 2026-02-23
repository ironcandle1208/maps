# 初期地点として東京駅を登録する。
factory = RGeo::Geographic.spherical_factory(srid: 4326)

MapLocation.find_or_create_by!(name: "Tokyo Station") do |location|
  # RGeoでは point(longitude, latitude) の順序で座標を指定する。
  location.coordinates = factory.point(139.767125, 35.681236)
end
