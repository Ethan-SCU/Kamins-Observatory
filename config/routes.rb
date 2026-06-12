Rails.application.routes.draw do
  root "study_groups#index"

  get  "login",  to: "sessions#new"
  post "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get  "signup", to: "users#new"
  resources :users, only: [ :create, :show, :edit, :update ]

  resources :courses, only: [ :index, :new, :create, :edit, :update, :destroy ]

  resources :study_groups do
    member do
      post   :join
      delete :leave
    end

    resources :messages, only: [ :create, :destroy ]

    resources :quizzes do
      member do
        patch :publish
        get   :take
        post  :submit
      end
      resources :questions, only: [ :new, :create, :edit, :update, :destroy ]
    end

    # Collaborative pool routes nested under the group
    scope module: :study_groups do
      get  "pool",        to: "pool#index",  as: :pool
      get  "pool/new",    to: "pool#new",    as: :new_pool_question
      post "pool",        to: "pool#create"
      delete "pool/:id",  to: "pool#destroy", as: :pool_question
      get  "pool/take",   to: "pool#take",   as: :take_pool
      post "pool/submit", to: "pool#submit", as: :submit_pool
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
