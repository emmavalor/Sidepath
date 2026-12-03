class PathsController < ApplicationController
  before_action :find_path, only: [:show, :edit, :update, :navigation, :user_highlights, :find_highlight, :find_secret, :next_highlight, :destroy]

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
    st_martin = Point.find(296)
    opera = Point.find(222)
    points = [st_martin, opera]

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

  def path_points
    @points = @path.points.map do |point|
      [point.longitude, point.latitude]
    end
  end
end
