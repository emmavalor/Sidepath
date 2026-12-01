class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :home, :design_system ]

  def home
  end

  def design_system
  end
end
