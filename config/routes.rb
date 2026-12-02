Rails.application.routes.draw do
  devise_for :admins, skip: [:registrations]

  root "home#index"

  resources :events, only: [
    :index, :show, :new, :create, :edit, :update, :destroy
  ]

  namespace :management, path: "admin" do
    root "dashboard#index"

    resources :events, only: [:index] do
      collection do
        get :all
      end
    end

    resources :daily_specials, except: [:show, :destroy] do
      member do
        patch :toggle
      end
    end

    resources :gallery_images, except: [:show] do
      member do
        patch :toggle
      end
    end
    
  end
end
