class Point < ApplicationRecord
  has_many :path_points
  has_many :category_points
  has_many :categories, through: :category_points
  has_many :collection_secrets

  validates :name, :description, :latitude, :longitude, :kind, presence: true
  validates :address, presence: true, if: :highlight?
  validates :image_url, presence: true, unless: :secret?
  validates :latitude, :longitude, numericality: true
  validates :rating, numericality: true, allow_nil: true
  validates :kind, inclusion: { in: ["highlight", "secret"],
                                message: "%<value> is not a valid point type, please enter highlight or secret" }

  def highlight?
    kind == "highlight"
  end

  def secret?
    kind == "secret"
  end
end
