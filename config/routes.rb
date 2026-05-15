Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users do
        # Вкладені маршрути: отримати всі пости юзера або створити пост для юзера
        resources :posts, only: [:index, :create]
      end
      # Звичайні маршрути для постів (отримати конкретний пост, видалити, оновити)
      resources :posts
    end
  end
end
