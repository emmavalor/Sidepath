require 'json'
require 'open-uri'
require 'pry-byebug'

class PathsController < ApplicationController # rubocop:disable Metrics/ClassLength
  before_action :find_path, only: [:show, :edit, :update, :navigate, :user_highlights, :find_highlight, :find_secret, :next_highlight, :destroy] # rubocop:disable Layout/LineLength,Style/SymbolArray

    def show
      @page_name = "Your path"
      path_points
      @highlight_object = @path.points.where(kind: "highlight").includes(:categories).map do |point|
        {
          name: point.name,
          description: point.description,
          image_url: point.image_url,
          icon: point.categories.first&.icon,
          longitude: point.longitude,
          latitude: point.latitude,
          category: point.categories.first&.name || "Other",
        }
      end
      @user_paths = current_user.paths.where(associated_path: @path.associated_path)
      @recommended_path = @user_paths.find_by(kind: "recommended")
      @shorter_path = @user_paths.find_by(kind: "shorter")
      @highlights_count = @path.points.where(kind: "highlight").count
      authorize @path
    end

  def new
    @path = Path.new
    path_points
    authorize @path
  end

  def create
    Path.count.zero? ? next_id = 1 : next_id = Path.last.associated_path + 1
    @path = Path.new(path_params)
    @path.user = current_user
    @path.associated_path = next_id
    @path.kind = "recommended"

    # Récupère points intermédiaires : "points" = itinéraire recommended, "points_shorter" = itinéraire plus court.
    points = ordered_highlights(:points_pool_simple, @path.start_longitude, @path.start_latitude,
                                @path.end_longitude, @path.end_latitude)
    authorize @path

    if @path.save
      create_path_points(points, @path)
      create_shorter_path(@path.associated_path)
      redirect_to path_path(@path)
    else
      render json: { errors: @path.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def edit
    @page_name = "Customise your journey"
    @points = @path.points.includes(:categories).where(kind: 'highlight')
    @user_paths = current_user.paths.where(associated_path: @path.associated_path)
    @recommended_path = @user_paths.find_by(kind: "recommended")
    @shorter_path = @user_paths.find_by(kind: "shorter")

    authorize @path
  end

  def update
    authorize @path
    kept_ids = Array(params.dig(:path, :point_ids)).reject(&:blank?)

    if kept_ids.empty?
      @page_name = "Customise your journey"
      @points = @path.points.includes(:categories).where(kind: 'highlight')
      redirect_to edit_path_path(@path), alert: "Keep at least one highlight on your path."
    else
      destroy_points = @path.points.where.not(id: kept_ids).where(kind: "highlight").pluck(:id)
      @path.path_points.where(point_id: destroy_points).destroy_all
      redirect_to path_path(@path)
    end
  end

  def navigate
    authorize @path
    path_points
    @secrets_object = @path.points.where(kind: "secret")
    @highlights_object = @path.points.where(kind: "highlight").includes(:categories)
    @highlights_object.each do |h|
      h.icon = h.categories.first&.icon
    end
  end

  def destroy
    authorize @path
  end

  private

  def path_params
    params.require(:path).permit(:start_address, :end_address,
                                 :end_latitude, :end_longitude,
                                 :start_latitude, :start_longitude)
  end

  def find_path
    @path = Path.find(params[:id])
  end

  def create_shorter_path(associated_path)
    @shorter_path = Path.new(path_params)
    @shorter_path.user = current_user
    @shorter_path.associated_path = associated_path
    @shorter_path.kind = "shorter"

    points_shorter = ordered_highlights(:points_pool_simple_narrow, @shorter_path.start_longitude,
                                        @shorter_path.start_latitude, @shorter_path.end_longitude, @shorter_path.end_latitude)

    if @shorter_path.save
      create_path_points(points_shorter, @shorter_path)
    else
      render json: { errors: @shorter_path.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def create_path_points(points, path)
    points.each do |point|
      PathPoint.create!(point: point, path: path)
    end
    return points
  end

  def path_points
    @highlights_coord = format_points("highlight")
    @secrets_coord = format_points("secret")
  end

  # format_points de emma:
  # def format_points(kind)
  #   @path.points.where(kind: kind).pluck(:longitude, :latitude)
  # end
  # J'ai fais ca pour fixer le probleme d'itineraire (sans ordre l'iteneraire fait n'importe quoi)
  def format_points(kind)
    @path.points.where(kind: kind).order("path_points.id").pluck(:longitude, :latitude)
  end

  # ITINIRARY CALCUL

  # 1. Calculer le temps minimal entre les deux points.
  def walking_time(start_longitude, start_latitude, end_longitude, end_latitude)
    walking_time_url = "https://api.mapbox.com/directions-matrix/v1/mapbox/walking/#{start_longitude},#{start_latitude};#{end_longitude},#{end_latitude}?access_token=#{ENV['MAPBOX_KEY']}" # rubocop:disable Style/FetchEnvVar,Layout/LineLength
    data_serialized = URI.parse(walking_time_url).read
    data = JSON.parse(data_serialized)
    time_in_seconds = data["durations"][0][1]
    time_in_minutes = (time_in_seconds / 60).round
    return time_in_minutes
  end

  # 2. Calculer les coordonnées d'un polygon.
  def generate_polygon(longitude, latitude, time)
    polygon_url = "https://api.mapbox.com/isochrone/v1/mapbox/walking/#{longitude},#{latitude}.json?contours_minutes=#{time}&access_token=#{ENV['MAPBOX_KEY']}" # rubocop:disable Style/FetchEnvVar,Layout/LineLength
    data_serialized = URI.parse(polygon_url).read
    data = JSON.parse(data_serialized)
    array_darray = data["features"][0]["geometry"]["coordinates"]
    return array_darray
  end

  # 3-v1. Shorlister les Points situés entre 2 waypoints, pour une topographie complexe.
  def points_pool_complex(start_longitude, start_latitude, end_longitude, end_latitude)
    walk_time_in_minutes = walking_time(@path.start_longitude, @path.start_latitude,
                                        @path.end_longitude, @path.end_latitude)

    start_polygon_coordinates = [generate_polygon(start_longitude, start_latitude, walk_time_in_minutes)]
    end_polygon_coordinates = [generate_polygon(end_longitude, end_latitude, walk_time_in_minutes)]

    geojson_start = { type: "Polygon", coordinates: start_polygon_coordinates }.to_json

    geojson_end = { type: "Polygon", coordinates: end_polygon_coordinates }.to_json

    pool_array = Point.where("ST_Covers(ST_SetSRID(ST_GeomFromGeoJSON(?), 4326)::geography, lonlat)", geojson_start)
                      .where("ST_Covers(ST_SetSRID(ST_GeomFromGeoJSON(?), 4326)::geography, lonlat)", geojson_end)
    return pool_array
  end

  # 3-v2. Shorlister les Points situés entre 2 waypoints, pour une topographie simple.
  def points_pool_simple(start_longitude, start_latitude, end_longitude, end_latitude)
    # distance in m between start_address and end_address
    start_end_distance = Geocoder::Calculations.distance_between([start_latitude, start_longitude],
                                                                 [end_latitude, end_longitude], units: :km)
    rayon = start_end_distance / 2
    # return [latitude, longitude] of middle point from start_address to end_address
    midpoint = Geocoder::Calculations.geographic_center([[start_latitude, start_longitude],
                                                         [end_latitude, end_longitude]])
    # find and return Points where long and lat in polygon coord
    pool_array = Point.near(midpoint, rayon, units: :km)
    points = pool_array.reselect('points.*').reorder(nil)
    return points
  end

  # 3-v3. Shorlister les Points situés entre 2 waypoints, pour une topographie simple, sur un rayon restreint.
  def points_pool_simple_narrow(start_longitude, start_latitude, end_longitude, end_latitude)
    # distance in m between start_address and end_address
    start_end_distance = Geocoder::Calculations.distance_between([start_latitude, start_longitude],
                                                       [end_latitude, end_longitude], units: :km)
    pivots = []
    # return [latitude, longitude] of intermediate points from start_address to end_address
    pivot_4 = Geocoder::Calculations.geographic_center([[start_latitude, start_longitude],[end_latitude, end_longitude]])
    pivot_2 = Geocoder::Calculations.geographic_center([[start_latitude, start_longitude],[pivot_4[0], pivot_4[1]]])
    pivot_6 = Geocoder::Calculations.geographic_center([[pivot_4[0], pivot_4[1]],[end_latitude, end_longitude]])
    pivots.push(pivot_4, pivot_2, pivot_6)

    if start_end_distance > 2
      pivot_1 = Geocoder::Calculations.geographic_center([[start_latitude, start_longitude],[pivot_2[0], pivot_2[1]]])
      pivot_3 = Geocoder::Calculations.geographic_center([[pivot_2[0], pivot_2[1]],[pivot_4[0], pivot_4[1]]])
      pivot_5 = Geocoder::Calculations.geographic_center([[pivot_4[0], pivot_4[1]],[pivot_6[0], pivot_6[1]]])
      pivot_7 = Geocoder::Calculations.geographic_center([[pivot_6[0], pivot_6[1]],[end_latitude, end_longitude]])
      pivots.push(pivot_1, pivot_3, pivot_5, pivot_7)
      segment = start_end_distance / 8
    else
      segment = start_end_distance / 4
    end

    pool_array = pivots.flat_map { |pivot| Point.near(pivot, segment, units: :km) }.uniq
    ids = pool_array.pluck(:id)
    points = Point.where(id: ids)

    return points
  end

  # 4-v1. Identifier le waypoint le plus proche parmi une pool de waypoints (par walking time)
  def identify_closest_point_complex(start_longitude, start_latitude, pool)
    # On classe les points du plus proche au plus loin à vol d'oiseau.
    # Cette méthode Geocoder prend les paramètres dans l'ordre latitude-longitude !!
    # points_ordered_by_distance = pool.near([start_latitude, start_longitude], 2, units: :km)
    points_ordered_by_distance = pool.near([start_latitude, start_longitude], 2, units: :km).limit(4).to_a
    return nil if points_ordered_by_distance.empty?

    # On ne considère que les 10 plus proches, et on cherche le plus proche par walking distance.
    parameter_for_mapbox = "#{start_longitude},#{start_latitude};"
    points_ordered_by_distance[0..3].each do |point|
      parameter_for_mapbox += "#{point.longitude},#{point.latitude};"
    end
    parameter_for_mapbox.chop!

    walking_time_url = "https://api.mapbox.com/directions-matrix/v1/mapbox/walking/#{parameter_for_mapbox}?sources=0&destinations=1;2;3;4&access_token=#{ENV['MAPBOX_KEY']}"
    data_serialized = URI.parse(walking_time_url).read
    data = JSON.parse(data_serialized)
    time_in_seconds_from_start = data["durations"][0]

    index_closest_point = time_in_seconds_from_start.index(time_in_seconds_from_start.min)
    return points_ordered_by_distance[index_closest_point]
  end

  # 4-v2. Identifier le waypoint le plus proche parmi une pool de waypoint (par vol d'oiseau)
  def identify_closest_point(start_longitude, start_latitude, pool)
    # On classe les points du plus proche au plus loin à vol d'oiseau.
    # Cette méthode Geocoder prend les paramètres dans l'ordre latitude-longitude !!
    # points_ordered_by_distance = pool.near([start_latitude, start_longitude], 2, units: :km)
    points_ordered_by_distance = pool.near([start_latitude, start_longitude], 2, units: :km).limit(5).to_a

    # On retourne le plus proche
    return points_ordered_by_distance[0]
  end

  # X. Mettre des waypoints shortlisté dans l'ordre pour l'itinéraire.
  def ordered_highlights(method_name, start_longitude, start_latitude, end_longitude, end_latitude)
    ordered_waypoints = []
    simple_pool = send(method_name, start_longitude, start_latitude, end_longitude, end_latitude)
    # initial_pool = points_pool_complex(start_longitude, start_latitude, end_longitude, end_latitude)

    next_waypoint = identify_closest_point(start_longitude, start_latitude, simple_pool)
    return ordered_waypoints if next_waypoint.nil?

    ordered_waypoints << next_waypoint
    # Redéfinir simple_pool depuis le waypoint.
    simple_pool = send(method_name, next_waypoint.longitude, next_waypoint.latitude, end_longitude, end_latitude)

    until simple_pool.empty?

      # Exclure le waypoint actuel pour qu'il ne se rappelle pas lui-même.
      simple_pool -= [next_waypoint]
      # Retransformer simple_pool en un objt ActiveRecord.
      ids = simple_pool.pluck(:id)
      simple_pool = Point.where(id: ids)
      # Chercher le prochain waypoint et le stocker.
      next_waypoint = identify_closest_point(next_waypoint.longitude, next_waypoint.latitude, simple_pool)
      break if next_waypoint.nil?

      ordered_waypoints << next_waypoint
      # Redéfinir simple_pool depuis le waypoint.
      simple_pool = send(method_name, next_waypoint.longitude, next_waypoint.latitude, end_longitude, end_latitude)

    end

    # En attendant d'avoir complété la fonction on renvoie la liste non-ordonnée
    return ordered_waypoints
  end
end
