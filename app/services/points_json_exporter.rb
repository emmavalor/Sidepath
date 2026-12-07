require "json"

class PointsJsonExporter
  FILE_PATH = Rails.root.join("db/data/points.json")

  ATTRIBUTES = %w[
    id
    name
    description
    address
    latitude
    longitude
    image_url
    kind
    rating
    admin_recommendation
  ].freeze

  def self.export
    points = Point.includes(:categories).order(:id).map do |point|
      point.attributes.slice(*ATTRIBUTES).merge(
        "categories" => point.categories.map(&:name)
      )
    end

    FileUtils.mkdir_p(FILE_PATH.dirname)

    temporary_path = "#{FILE_PATH}.tmp"
    File.write(temporary_path, JSON.pretty_generate(points))
    File.rename(temporary_path, FILE_PATH)

    puts "Exported #{points.size} points to #{FILE_PATH}"
  end
end
