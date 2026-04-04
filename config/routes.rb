Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check #healthcheck

  devise_for :users

  authenticated :user do
    root "dashboard#index", as: :authenticated_root
  end

  unauthenticated do
    root "devise/sessions#new"
  end

  get "dashboard", to: "dashboard#index"
end