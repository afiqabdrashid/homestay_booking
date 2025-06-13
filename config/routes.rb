Rails.application.routes.draw do
  get "home/index"
  get "bookings/create"
  get "dashboard/index"
  root 'home#index'
  
  # Authentication routes
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  # Registration routes
  get 'register', to: 'users#new'
  post 'register', to: 'users#create'
  
  # Dashboard routes
  get 'dashboard', to: 'dashboard#index'
  
  # Admin routes
  namespace :admin do
    get "users/index"
    get "users/new"
    get "users/create"
    resources :users, only: [:index, :new, :create]
  end
  
  # Owner routes
  namespace :owner do
    get "homestays/index"
    get "homestays/show"
    get "homestays/new"
    get "homestays/create"
    get "homestays/edit"
    get "homestays/update"
    get "homestays/destroy"
    resources :homestays
    resources :bookings, only: [:index, :show]
  end
  
  # Guest routes
  resources :homestays, only: [:index, :show] do
    resources :bookings, only: [:new, :create]
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  get 'my_bookings', to: 'bookings#my_bookings'
end
