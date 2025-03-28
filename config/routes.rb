# config/routes.rb
Rails.application.routes.draw do
  # Raíz de la aplicación
  root 'dashboard#index'
  
  # Redirigir /home a la raíz por compatibilidad
  get '/home', to: redirect('/')

  # Autenticación
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # Registro de usuarios (para solucionar el error register_path)
  get 'register', to: 'users#new', as: :register
  post 'register', to: 'users#create'

  # Productos
  resources :products do
    collection do
      get 'stock'
      get 'low_stock'
    end
  end

  # Ventas
  resources :sales do
    collection do
      get 'monthly'
      get 'recent'
    end
  end

  # Reportes
  resources :reports, only: [] do
    collection do
      get 'top_products'
      get 'metrics'
    end
  end

  # API (opcional)
  namespace :api do
    namespace :v1 do
      resources :products, only: [:index, :show]
      resources :sales, only: [:create]
    end
  end

  # Manejo de errores (opcional pero recomendado)
  match '/404', to: 'errors#not_found', via: :all
  match '/500', to: 'errors#internal_server_error', via: :all
end