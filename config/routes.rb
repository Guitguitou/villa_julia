Rails.application.routes.draw do
  root "dashboard#index"

  get    "connexion",   to: "sessions#new"
  post   "connexion",   to: "sessions#create", as: nil
  delete "deconnexion", to: "sessions#destroy"

  resources :action_items, path: "actions" do
    member do
      patch :toggle_status
    end
  end

  resources :documents

  resources :categories, only: [:index, :create, :edit, :update, :destroy]

  resources :deadlines, path: "echeances"

  resources :questions do
    resources :answers, path: "reponses", only: [:create]
    member do
      patch :close, to: "questions#close"
    end
  end

  resources :budget_lines, path: "budget"

  resources :votes do
    member do
      post :cast, to: "votes#cast"
      patch :close, to: "votes#close"
    end
  end

  resources :users, path: "membres"
end
