class AddPointsToSegments < ActiveRecord::Migration[8.1]
  def change
    add_reference :segments, :point_a, null: false, foreign_key: { to_table: :points }
    add_reference :segments, :point_b, null: false, foreign_key: { to_table: :points }
  end
end
