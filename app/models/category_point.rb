class CategoryPoint < ApplicationRecord
  belongs_to :point
  belongs_to :category
end
