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
  @point = Point.find(params[:id])
  authorize @point
    if @point.update(point_params)
      redirect_to point_path(@point)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @point = Point.find(params[:id])
    authorize @point
    @point.destroy
    redirect_to points_path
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
