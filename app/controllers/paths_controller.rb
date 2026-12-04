require 'json'
require 'open-uri'

class PathsController < ApplicationController # rubocop:disable Metrics/ClassLength
  before_action :find_path, only: [:show, :edit, :update, :navigation, :user_highlights, :find_highlight, :find_secret, :next_highlight, :destroy] # rubocop:disable Layout/LineLength,Style/SymbolArray

  def show
    @page_name = "Your path"
    path_points
    authorize @path
  end

  def new
    @path = Path.new
    path_points
    authorize @path
  end

  def create
    @path = Path.new(path_params)
    @path.user = current_user
    points = ordered_highlights(@path.start_longitude, @path.start_latitude, @path.end_longitude, @path.end_latitude)

    authorize @path

    if @path.save
      create_path_points(points)
      redirect_to path_path(@path)
    else
      render json: { errors: @path.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def edit
    authorize @path
  end

  def update
    authorize @path
  end

  def navigate
    @path = find_path
    path_points

    authorize @path
  end

  def user_highlights
    authorize @path
  end

  def find_highlight
    authorize @path
  end

  def find_secret
    authorize @path
  end

  def next_highlight
    authorize @path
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

  def path_points
    @points = @path.points.map do |point|
      [point.longitude, point.latitude]
    end
  end

  def create_path_points(points)
    points.each do |point|
      PathPoint.create!(point: point, path: @path)
    end
    return points
  end

  # CI-DESSOUS CALCUL DE L'ITINERAIRE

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

    # res = Faraday.get(url, contours_minutes: 15, polygons: true, access_token: ENV["MAPBOX_TOKEN"])
    # geojson = JSON.parse(res.body)["features"].first["geometry"].to_json
  end

  # 3-v1. Shorlister les Highlights situés entre 2 waypoints, pour une topographie complexe.
  def highlights_pool_complex(start_longitude, start_latitude, end_longitude, end_latitude)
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

  # 3-v2. Shorlister les Highlights situés entre 2 waypoints, pour une topographie simple.
  def highlights_pool_simple(start_longitude, start_latitude, end_longitude, end_latitude)
    # find distance between start_address and end_address
    # place middle point of that distance
    # generate circle from this point with start_address <-> end_address distance's
    # find Points with PostGIS
    # return points array
  end

  # 4. Identifier le waypoint le plus proche parmi une pool de waypoints.
  def identify_closest_point(start_longitude, start_latitude, pool)
    if pool.size > 24 #On ne peut pas appeler Mapbox.matrix pour plus de 25 points.

    end
  end

  # X. Mettre des waypoints shortlisté dans l'ordre pour l'itinéraire.
  def ordered_highlights(start_longitude, start_latitude, end_longitude, end_latitude)
    ordered_waypoints = []
    initial_pool = highlights_pool_complex(start_longitude, start_latitude, end_longitude, end_latitude)
    # next_waypoint = identify_closest_point (start_longitude, start_latitude, initial_pool)

    # En attendant d'avoir complété la fonction on renvoie la liste non-ordonnée
    return initial_pool
  end
end
