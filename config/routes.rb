Rails.application.routes.draw do
  devise_for :users
  
  root to: "dashboard#index"

  resources :catequistas do
    member do
      patch :discard
    end
  end

  resources :catequizandos do
    member do
      patch :discard
      get :documentos
    end
  end

  resources :turmas do
    member do
      patch :discard
    end
  end

  resources :eventos do
    member do
      patch :discard
    end
  end

  resources :archives, only: [:index] do
    member do
      patch :restore
    end
  end

  namespace :admin do
    root to: "dashboard#index"
    post "clear_cache", to: "dashboard#clear_cache"
    post "purge_discarded", to: "dashboard#purge_discarded"
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
