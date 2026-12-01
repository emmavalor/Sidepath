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
  end

  def edit
    @point.user = current_user
    authorize @point
  end

  def update
    @point.user = current_user
    authorize @point
  end

  def destroy
    @point.user = current_user
    authorize @point
  end

  private

  def point_params
    param.require(:point).permit(:id)
  end

  def find_point
    @point = Point.find(params[:id])
  end
end
