Rails.application.routes.draw do
  get "photos/:id", to: "documents#photo", as: :photo
  get "documents/:id", to: "documents#show", as: :document
  devise_for :users
  resources :rooms
  resources :guests
  resources :bookings do
    member do
      get :confirmation, defaults: { format: :docx }
      get :invoice, defaults: { format: :docx }
    end
    collection do
      get :report, defaults: { format: :xlsx }
      get :occupancy, defaults: { format: :xlsx }
    end
  end
  root "pages#home"
  get "home", to: "pages#home"
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"
end
