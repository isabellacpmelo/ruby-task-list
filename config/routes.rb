Rails.application.routes.draw do
  # 1. Rotas aninhadas: cada item pertence a uma lista específica
  resources :lists do
    resources :items, only: [:create, :destroy, :update]
  end

  # 2. Rota de saúde do app (pode manter, o Rails gera por padrão)
  get "up" => "rails/health#show", as: :rails_health_check

  # 3. Define a página inicial do seu sistema como o índice de listas
  root "lists#index"
end