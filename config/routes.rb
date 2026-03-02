Rails.application.routes.draw do
  root 'dashboard#show'

  # ========================================
  # AUTENTICAÇÃO
  # ========================================
  
  #Login 
  get 'login', to: 'sessions#new', as: 'login'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy', as: 'logout'

  #Cadastro
  get 'signup', to: 'users#new', as: 'signup'
  post 'signup', to: 'users#create'

  #Perfil
  get 'profile', to: 'users#new', as: 'profile'
  patch 'profile', to: 'user#update'
  
  # ========================================
  # DASHBOARD
  # ========================================

  get 'dashboard', to: 'dashboard#show', as: 'dashboard'

  # ========================================
  # CHECKLIST TEMPLATES (Templates fixos)
  # ========================================
 
   resources :checklist_templates, except: [:show] do
     member do
       patch :toggle_active   # Ativar/desativar template
     end
   end

  # ========================================
  # CHECKLIST COMPLETIONS (Conclusões diárias)
  # ========================================
   
  resources :checklist_completions, only: [] do
    member do
      patch :toggle      # Marcar/desmarcar como concluído
    end    
  end

  # ========================================
  # DESAFIOS
  # ========================================

  resources :challenges do
    member do
      post :concluir
      post :pausar
    end
  end
  
  # ========================================
  # DIAS
  # ========================================

  resources :days, only: [:index, :show] do
    resource :diary, only: [:show, :create, :update]
  end

   
  # ========================================
  # ROTINA
  # ========================================
  resources :routines

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check


end

