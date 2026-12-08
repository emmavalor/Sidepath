class SegmentsController < ApplicationController

  def new
    @segment = Segment.new
    authorize @segment
  end

  def create
  end

  def destroy
    @segment = Segment.find(params[:id])
    authorize @segment
    @segment.destroy
    @point = Point.find(params[:point_id])
    redirect_to point_path(@point)
  end

end
