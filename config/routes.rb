Rails.application.routes.draw do
  devise_for :users, path: '', path_names: { sign_up: 'register', sign_in: 'login', sign_out: 'logout' }
  resources :users, only: [:index]
  resources :categories
  resources :articles do
    resources :likes, only: %i[create destroy]
  end
  root to: 'articles#index'
end
