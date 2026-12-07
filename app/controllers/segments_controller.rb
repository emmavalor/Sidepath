class SegmentsController < ApplicationController
  def index
  end

  def show
  end

  def new
    @segment = Segment.new
    authorize @segment
  end

  def create
  end

  def destroy
  end

end
