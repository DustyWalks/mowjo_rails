Rails.application.routes.draw do
  devise_for :users
  
  root 'home#index'
  
  # Checkout
  post 'checkout/create', to: 'checkout#create'
  get 'success', to: 'checkout#success'

  # Client Dashboard
  resource :dashboard, only: [:show], controller: 'dashboards'
  
  # Admin Dashboard
  namespace :admin do
    get '/', to: 'dashboard#index'
    resources :customers
    resources :subscriptions
    resources :routes
  end
  
  # Webhooks
  post '/webhooks/stripe', to: 'webhooks/stripe#create'
end
