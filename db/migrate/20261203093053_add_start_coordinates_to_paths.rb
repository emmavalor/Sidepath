class AddStartCoordinatesToPaths < ActiveRecord::Migration[8.1]
  def change
    add_column :paths, :start_latitude, :float
    add_column :paths, :start_longitude, :float
  end
end
