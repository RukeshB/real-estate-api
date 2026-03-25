Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post "auth/signup", to: "auth#signup"
      post "auth/login",  to: "auth#login"

      get "listings",     to: "listings#index"
      get "listings/:id", to: "listings#show"
    end
  end
end
