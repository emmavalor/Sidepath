class AddEndCoordinatesToPaths < ActiveRecord::Migration[8.1]
  def change
    add_column :paths, :end_latitude, :float
    add_column :paths, :end_longitude, :float
  end
end
