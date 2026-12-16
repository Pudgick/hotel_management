Rails.application.routes.draw do
  resources :rooms
  resources :guests
  resources :bookings
  root "pages#home"
  get "home", to: "pages#home"
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"
end
