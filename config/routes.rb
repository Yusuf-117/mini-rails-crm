Rails.application.routes.draw do
  devise_for :users

  authenticated :user do
    root "dashboard#index", as: :authenticated_root
  end

  unauthenticated do
    root "devise/sessions#new"
  end

  get "dashboard", to: "dashboard#index"

  resources :companies
  resources :contacts
  resources :deals
end
