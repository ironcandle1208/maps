class CreateMapLocations < ActiveRecord::Migration[7.1]
  def change
    create_table :map_locations do |t|
      t.string :name, null: false
      t.st_point :coordinates, geographic: true, null: false

      t.timestamps
    end

    add_index :map_locations, :coordinates, using: :gist
  end
end
