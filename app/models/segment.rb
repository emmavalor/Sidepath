class Segment < ApplicationRecord
  belongs_to :point_a, class_name: "Point"
  belongs_to :point_b, class_name: "Point"

  validate :must_have_two_distinct_points

  private

  def must_have_two_distinct_points
    if points.size != 2
      errors.add(:points, "doit contenir exactement 2 points")
    end
  end
end
