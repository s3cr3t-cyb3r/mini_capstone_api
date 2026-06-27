Rails.application.routes.draw do
  get '/reviews' => 'reviews#index'
  get '/reviews/:id' => 'reviews#show'
  post '/reviews' => 'reviews#create'
  put '/reviews/:id' => 'reviews#update'
  delete '/reviews/:id' => 'reviews#delete'
end
