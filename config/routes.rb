Rails.application.routes.draw do
  resources :movie_languages
  resources :languages
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      post 'signup', to: 'auth#signup'
      post 'login', to: 'auth#login'
      post 'forgot_password', to: 'auth#forgot_password'
      post 'reset_password', to: 'auth#reset_password'
    
      put 'users', to: 'users#update'

      post 'movies', to: 'movie#add_movie'
      get 'movies/upcoming', to: 'movie#upcoming_movies'
      get 'movies/:date', to: 'movie#intheater_movies'
      put 'movies/:id', to: 'movie#update_movie'
      post 'movies/:id/rating', to: 'rating#rate_movie'
      
      get 'seats/available/:show_time_id', to: 'show_seat#available_seat'
      post 'seats/select/:show_time_id', to: 'show_seat#select_seat'
      post 'seats/unselect/:show_time_id', to: 'show_seat#unselect_seat'
      delete 'seats/viewers/remove/:show_time_id', to: 'show_seat#remove_user_from_show_time'

      post 'reservations/:show_time_id', to: 'reservation#create_reservation'


      post 'theaters', to: 'theater#add_theater'
      put 'theaters/:id', to: 'theater#update_theater'
      get 'theaters/:date', to: 'theater#theater_have_movies'
      post 'theaters/:id/screens', to: 'theater_screen#add_screens'
      post 'theaters/:id/screens/:screen_id/rows', to: 'screen_row#add_screen_rows'
      get 'theaters/lat/:lat/long/:long', to: 'theater#near_theaters', constraints: {
        lat: /[-+]?\d+(\.\d+)?/, 
        long: /[-+]?\d+(\.\d+)?/
      }
      post 'theaters/:id/screen/:screen_id/movie/:movie_id/shows', to: 'show_time#add_show'

      post 'shows/:id/row/:row_id/price', to: 'show_time#add_row_prices'
    end
  end


  # Defines the root path route ("/")
  # root "posts#index"
end
