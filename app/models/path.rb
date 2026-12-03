class Path < ApplicationRecord
  belongs_to :user
  has_many :path_points, dependent: :destroy
  has_many :points, through: :path_points

  validates :start_address, :end_address, presence: true
end
