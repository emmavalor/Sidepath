class Segment < ApplicationRecord
  belongs_to :point_a, class_name: "Point"
  belongs_to :point_b, class_name: "Point"

  validates :point_a_id, uniqueness: { message: "est déjà utilisé comme point de départ d'un segment" }
  validates :point_b_id, uniqueness: { message: "est déjà utilisé comme point d'arrivée d'un segment" }
  validate :points_must_be_different

  private

  def points_must_be_different
    errors.add(:point_b_id, "ne peut pas être identique au point de départ") if point_a_id == point_b_id
  end

end
