Rails.application.routes.draw do
  # Autentication
  get "login", to: "sessions#new", as: :login
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout

  # Admin
  get "admin/users", to: "admin#users", as: :admin_users

  resources :task_lists, path: "home" do
    resources :tasks, only: [ :index, :create, :destroy, :update, :new, :edit, :show ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
  root "task_lists#index"
end
