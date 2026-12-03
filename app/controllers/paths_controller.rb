require 'json'
require 'open-uri'

class PathsController < ApplicationController
  before_action :find_path, only: [:show, :edit, :update, :navigation, :user_highlights, :find_highlight, :find_secret, :next_highlight, :destroy]

  def show
    @page_name = "Your path"
    path_points
    authorize @path
    @itinerary_points = ["10 rue des petites écuries 75010 paris", "Opera Comique, 1 place Boieldieu 75002 Paris"]
    # highlights_pool(@path.start_longitude, @path.start_latitude, @path.end_longitude, @path.end_latitude)
  end

  def new
    @path = Path.new
    path_points
    authorize @path
  end

  def create
    @path = Path.new(path_params)
    @path.user = current_user
    # st_martin = Point.find(96)
    # opera = Point.find(18)
    points = highlights_pool(@path.start_longitude, @path.start_latitude, @path.end_longitude, @path.end_latitude)

    authorize @path

    if @path.save
      points.each do |point|
        PathPoint.create!(point: point, path: @path)
      end
      redirect_to path_path(@path)
    else
      render json: { errors: @path.errors.full_messages },
             status: :unprocessable_entity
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
    params.require(:path).permit(:start_address, :end_address, :end_latitude, :end_longitude, :start_latitude, :start_longitude)
  end

  def find_path
    @path = Path.find(params[:id])
  end


  # 1. Calculer le temps minimal entre les deux points.
  def walking_time(start_longitude, start_latitude, end_longitude, end_latitude)
    walking_time_url = "https://api.mapbox.com/directions-matrix/v1/mapbox/walking/#{start_longitude},#{start_latitude};#{end_longitude},#{end_latitude}?access_token=#{ENV['MAPBOX_KEY']}"
    data_serialized = URI.parse(walking_time_url).read
    data = JSON.parse(data_serialized)
    time_in_seconds = data["durations"][0][1]
    time_in_minutes = (time_in_seconds/60).round
    return time_in_minutes
  end

  # 2. Calculer les coordonnées d'un polygon.
  def generate_polygon(longitude, latitude, time)
    polygon_url = "https://api.mapbox.com/isochrone/v1/mapbox/walking/#{longitude},#{latitude}.json?contours_minutes=#{time}&access_token=#{ENV['MAPBOX_KEY']}"
    data_serialized = URI.parse(polygon_url).read
    data = JSON.parse(data_serialized)
    array_darray = data["features"][0]["geometry"]["coordinates"]
    return array_darray

    # res = Faraday.get(url, contours_minutes: 15, polygons: true, access_token: ENV["MAPBOX_TOKEN"])
    # geojson = JSON.parse(res.body)["features"].first["geometry"].to_json
  end

  #Fonction qui doit lister les Highlights situés entre 2 waypoints.
  def highlights_pool(start_longitude, start_latitude, end_longitude, end_latitude)
    walk_time_in_minutes = walking_time(@path.start_longitude, @path.start_latitude, @path.end_longitude, @path.end_latitude)

    start_polygon_coordinates = [generate_polygon(start_longitude, start_latitude, walk_time_in_minutes)]
    end_polygon_coordinates = [generate_polygon(end_longitude, end_latitude, walk_time_in_minutes)]

    geojson_start = {
      type: "Polygon",
      coordinates: start_polygon_coordinates
    }.to_json

    geojson_end = {
      type: "Polygon",
      coordinates: end_polygon_coordinates
    }.to_json

    pool_array = Point.where("ST_Covers(ST_SetSRID(ST_GeomFromGeoJSON(?), 4326)::geography, lonlat)", geojson_start).where("ST_Covers(ST_SetSRID(ST_GeomFromGeoJSON(?), 4326)::geography, lonlat)", geojson_end)
    return pool_array
  end

  def path_points
    @points = @path.points.map do |point|
      [point.longitude, point.latitude]
    end
  end
end
