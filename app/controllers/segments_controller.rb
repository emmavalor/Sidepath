class SegmentsController < ApplicationController
  def index
  end

  def new
    @segment = Segment.new
    @point = Point.find(params[:format])
    authorize @segment
    raise
  end


  def show
  end

  def create
  end

  def destroy
  end

end
