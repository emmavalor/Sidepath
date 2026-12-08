class AddUniqueIndexesToSegments < ActiveRecord::Migration[8.1]
  def change
    remove_index :segments, :point_a_id
    remove_index :segments, :point_b_id
    add_index :segments, :point_a_id, unique: true
    add_index :segments, :point_b_id, unique: true
  end
end
