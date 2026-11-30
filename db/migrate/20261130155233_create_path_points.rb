class CreatePathPoints < ActiveRecord::Migration[8.1]
  def change
    create_table :path_points do |t|
      t.references :point, null: false, foreign_key: true
      t.references :path, null: false, foreign_key: true

      t.timestamps
    end
  end
end
