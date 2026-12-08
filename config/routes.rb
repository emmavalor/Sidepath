Rails.application.routes.draw do

  devise_for :users

  root to: "paths#new"

  resources :paths, only: [:new, :create, :show, :edit, :update] do
    member do
      get :navigate
    end
  end

  resources :points do
    member do
      get :duplicate_new
      post :duplicate_create
    end
  end

  resources :segments, only: [:new, :create, :destroy]

  get "up" => "rails/health#show", as: :rails_health_check
  get "design_system", to: "pages#design_system"
end
