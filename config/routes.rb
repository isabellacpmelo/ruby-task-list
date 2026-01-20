Rails.application.routes.draw do
  resources :task_lists do
    resources :tasks, only: [ :index, :create, :destroy, :update, :new, :edit, :show ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
  root "task_lists#index"
end
