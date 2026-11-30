class CollectionSecret < ApplicationRecord
  belongs_to :point
  belongs_to :user
end
