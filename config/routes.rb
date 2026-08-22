Rails.application.routes.draw do
  resources :chats do
    resources :messages, only: [ :create ]
  end
  resources :models, only: [ :index, :show ] do
    collection do
      post :refresh
    end
  end
  # Authentication (machina-auth). The engine serves GET /machina/callback,
  # which verifies the login state nonce and sets the session cookie.
  get "login",     to: "auth#login", as: :login
  delete "logout", to: "auth#logout", as: :logout
  mount Machina::Engine => "/machina"

  # Health check (used by ALB target groups + Kamal)
  get "up" => "rails/health#show", as: :rails_health_check

  # Mission Control (background jobs UI). Mount behind authenticated only.
  mount MissionControl::Jobs::Engine, at: "/jobs"

  # Defines the root path route ("/")
  # root "home#index"
end
