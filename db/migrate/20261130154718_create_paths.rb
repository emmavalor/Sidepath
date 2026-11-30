class CreatePaths < ActiveRecord::Migration[8.1]
  def change
    create_table :paths do |t|
      t.string :start_address
      t.string :end_address
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
