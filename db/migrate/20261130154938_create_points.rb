class CreatePoints < ActiveRecord::Migration[8.1]
  def change
    create_table :points do |t|
      t.string :name
      t.text :description
      t.string :image_url
      t.float :latitude
      t.float :longitude
      t.string :address
      t.string :kind
      t.float :rating

      t.timestamps
    end
  end
end
