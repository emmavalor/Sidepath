class Path < ApplicationRecord
  belongs_to :user
  has_many :path_points, dependent: :destroy
  has_many :points, through: :path_points

  validates :kind, inclusion: { in: ["recommended", "shorter"],
                                message: "%<value> is not a valid point type, please enter recommended or shorter" }

  validates :start_address, :end_address, :associated_path, presence: true
end
