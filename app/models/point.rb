class Point < ApplicationRecord
  # geocoded_by :address
  reverse_geocoded_by :latitude, :longitude

  has_many :path_points
  has_many :category_points
  has_many :categories, through: :category_points
  has_many :collection_secrets
  belongs_to :segment, optional: true

  validates :name, :description, :latitude, :longitude, :kind, presence: true
  validates :address, presence: true, if: :highlight?
  validates :image_url, presence: true, unless: :secret?
  validates :latitude, :longitude, numericality: true
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true
  validates :kind, inclusion: { in: ["highlight", "secret"],
                                message: "%<value> is not a valid point type, please enter highlight or secret" }

  # validates :description, length: { minimum: 700, maximum: 7000 }, if: :highlight?
  # validates :description, length: { minimum: 200, maximum: 700 },  if: :secret?

  before_save :sync_lonlat, if: :coordinates_changed?

  after_destroy :destroy_associated_segment

  def highlight?
    kind == "highlight"
  end

  def secret?
    kind == "secret"
  end
  
  # Méthode pour trouver l'autre extrémité si segment
  def segment_other_point
    return nil unless segment
    segment.points.where.not(id: id).first
  end

  private

  def coordinates_changed?
    latitude_changed? || longitude_changed? || (lonlat.nil? && latitude.present? && longitude.present?)
  end

  def sync_lonlat
    if latitude.present? && longitude.present?
      # Format WKT : toujours LONGITUDE en premier, LATITUDE en second
      self.lonlat = "SRID=4326;POINT(#{longitude} #{latitude})"
    else
      self.lonlat = nil
    end
  end

  def destroy_associated_segment
    segment.destroy if segment.present? && !segment.destroyed?
  end

end
