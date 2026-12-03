class Category < ApplicationRecord
  has_many :category_points, dependent: :destroy

  validates :name, presence: true
end
