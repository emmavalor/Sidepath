class Category < ApplicationRecord
  has_many :category_points

  validates :name, presence: true
end
