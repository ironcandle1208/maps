# 地図表示に利用する地点を表すモデル。
class MapLocation < ApplicationRecord
  validates :name, presence: true
  validates :coordinates, presence: true

  # フロントエンドで扱いやすい形式に地点情報を変換する。
  def as_map_payload
    {
      id: id,
      name: name,
      latitude: coordinates.latitude,
      longitude: coordinates.longitude
    }
  end
end
