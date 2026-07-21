Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"
  resources :inquiries, only: :create

  namespace :admin do
    root "dashboard#show"

    resources :trips do
      member do
        post :duplicate
        patch :toggle_activo
        patch :toggle_estado
      end
    end

    resources :categories
    resources :home_blocks, only: %i[index update]
    resources :media, only: %i[index create update destroy]
    resources :inquiries, only: %i[update destroy]

    resource :settings, only: %i[show update]
  end
end
