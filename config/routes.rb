Rails.application.routes.draw do
  devise_for :users

  root to: "paths#new"

  resources :paths, only: [:new, :create, :show]
  resources :points, only: [:index]

  get "up" => "rails/health#show", as: :rails_health_check
  get "design_system", to: "pages#design_system"
end
