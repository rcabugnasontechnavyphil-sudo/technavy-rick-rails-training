Rails.application.routes.draw do
  root "tasks#index"

  resources :tasks do
    member do
      patch :toggle_status
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
