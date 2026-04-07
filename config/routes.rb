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

  root "home#index"
  get '/' => 'home#index', as: :home_page
  get 'home/index' => 'home#index'
  get 'home' => 'home#index'

  get 'home/contact' => 'home#contact', as: :contact_page

  resources :users do   #resources tells routes to build all 6 standard routes for resources
    member do 
      get :boost  #added additional route 'boost'. for each member adding a new method 'get' with action 'boost'
    end
  end


end
