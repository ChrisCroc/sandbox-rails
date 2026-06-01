Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  get "/auth_exo/login", to: "auth_exo_sessions#new", as: :auth_exo_login
  post "/auth_exo/login", to: "auth_exo_sessions#create"
  delete "/auth_exo/logout", to: "auth_exo_sessions#destroy", as: :auth_exo_logout
  get "auth_exo/secret", to: "auth_exo_pages#secret", as: :auth_exo_secret
  get "/", to: "pages#home"
end
  