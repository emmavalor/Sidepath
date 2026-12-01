class PathsController < ApplicationController
  before_action :find_path, only: [:show, :edit, :update, :navigation, :user_highlights, :find_highlight, :find_secret, :next_highlight, :destroy]

  def show
    authorize @path
  end

  def new
    @path = Path.new
    authorize @path
  end

  def create
    @path = Path.new(path_params)
    authorize @path
  end

  def edit
    authorize @path
  end

  def update
    authorize @path
  end

  def navigation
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
    param.require(:path).permit(:id)
  end

  def find_path
    @path = Path.find(params[:id])
  end
end
