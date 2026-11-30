class CreateCollectionSecrets < ActiveRecord::Migration[8.1]
  def change
    create_table :collection_secrets do |t|
      t.references :point, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
