class EnablePostgisExtension < ActiveRecord::Migration[7.1]
  def change
    # PostGIS 関連の型(st_point など)を利用するため拡張を有効化する。
    enable_extension "postgis" unless extension_enabled?("postgis")
  end
end
