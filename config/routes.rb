Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  authenticated :user do
    get "dashboard", to: "dashboard#index"
  end

  resources :companies
  resources :contacts
  resources :deals do
    patch :move_stage, on: :member
  end

  get "pipeline", to: "pipeline#index"
end
