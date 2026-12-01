Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  root 'login#new'

  get  '/login',  to: 'login#new'
  post '/login',  to: 'login#create'
  delete '/logout', to: 'login#destroy'

  get '/signup', to: 'users#new'
  post '/users',  to: 'users#create'

  get '/lostItems', to: 'lost_items#index'
  get '/createItems', to: 'lost_items#new'
  post '/createItems', to: 'lost_items#create'

  get '/admin', to: 'admin#new'
  post '/admin', to: 'admin#create'

  resources :users
  resources :facilities
end
