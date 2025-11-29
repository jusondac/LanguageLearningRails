Rails.application.routes.draw do
  devise_for :users
  
  # Root path
  root "dashboard#index"
  
  # Dashboard
  get "dashboard", to: "dashboard#index", as: :dashboard_index
  
  # Languages
  resources :languages, only: [:index, :show] do
    member do
      post :select
    end
  end
  
  # Vocabularies
  resources :vocabularies, only: [:index, :show]
  
  # Exercises
  resources :exercises, only: [:new, :create] do
    collection do
      get :results
    end
  end
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
