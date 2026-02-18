Rails.application.routes.draw do
  root "pages#home"

  resources :readings, only: [:new, :create, :show, :index] do
    resource :journal, only: [:create, :update]
  end

  resources :cards, only: [:index, :show]

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
