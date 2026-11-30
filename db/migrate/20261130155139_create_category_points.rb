class CreateCategoryPoints < ActiveRecord::Migration[8.1]
  def change
    create_table :category_points do |t|
      t.references :point, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
