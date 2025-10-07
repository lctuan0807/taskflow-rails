Rails.application.routes.draw do
  devise_for :users
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html

  namespace :api do
    namespace :v1 do
      post 'login', to: 'auth#login'
      resources :workspaces, only: [:index, :create] do
        resources :boards, only: [:index, :create] do
          resources :tasks, only: [:index, :create] do
            resources :comments, only: [:create]
          end
        end
      end
    end
  end
end
