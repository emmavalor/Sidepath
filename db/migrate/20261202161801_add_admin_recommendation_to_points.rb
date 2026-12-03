class AddAdminRecommendationToPoints < ActiveRecord::Migration[8.1]
  def change
    add_column :points, :admin_recommendation, :boolean, default: false, null: false
  end
end
