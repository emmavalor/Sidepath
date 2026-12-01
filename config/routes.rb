Rails.application.routes.draw do
  devise_for :users

  root to: "paths#new"

  resources :paths, only: [:new, :create]
  resources :points, only: [:index, :show, :edit, :destroy]

  get "up" => "rails/health#show", as: :rails_health_check
end
