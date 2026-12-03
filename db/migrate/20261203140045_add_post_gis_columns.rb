class AddPostGisColumns < ActiveRecord::Migration[8.1]
  def change
    enable_extension "postgis" unless extension_enabled?("postgis")
    add_column :points, :lonlat, :geography, limit: { srid: 4326, type: "st_point" }
    add_index :points, :lonlat, using: :gist
  end
end
