class Segment < ApplicationRecord
  has_many :points, dependent: :nullify # ou :destroy si supprimer le segment supprime les points

  validate :must_have_two_distinct_points

  private

  def must_have_two_distinct_points
    if points.size != 2
      errors.add(:points, "doit contenir exactement 2 points")
    end
  end
end
