class PointsController < ApplicationController
  before_action :find_point, only: [:show, :edit, :update, :destroy]

  def index
    @points = policy_scope(Point)
  end

  def show
    @point = Point.find(params[:id])
    authorize @point
  end

  def new
    @point = Point.new
    authorize @point
  end

  def create
    @point = Point.new(point_params)
    authorize @point
    if @point.save
      PointsJsonExporter.export
      redirect_to point_path(@point)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @point = Point.find(params[:id])
    authorize @point
  end

  def update
    authorize @point

    if @point.update(point_params)
      PointsJsonExporter.export
      redirect_to point_path(@point)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @point

    @point.destroy
    PointsJsonExporter.export

    redirect_to points_path, notice: "Point deleted successfully."
  end

  def duplicate_new
    @point_existing = Point.find(params[:id])
    authorize @point_existing
  end

  def duplicate_create
    @point_existing = Point.find(params[:point_depart_id])
    @point_duplicate = @point_existing.dup
    @point_duplicate.address = params[:point][:address]
    @point_duplicate.latitude = params[:point][:latitude]
    @point_duplicate.longitude = params[:point][:longitude]
    @point_duplicate.category_ids = params[:point][:category_ids]

    authorize @point_duplicate

    if @point_duplicate.save
      PointsJsonExporter.export
      @segment = Segment.create!(point_a: @point_existing, point_b: @point_duplicate)
      redirect_to point_path(@point_duplicate), notice: "Point dupliqué et segment créé."
    else
      render :new, status: :unprocessable_entity
    end
  end


  private

  def point_params
    params.require(:point).permit(:name, :description, :longitude, :latitude,
                              :image_url, :address, :kind, :rating,
                              :admin_recommendation, category_ids: [])
  end

  def find_point
    @point = Point.find(params[:id])
  end
end
