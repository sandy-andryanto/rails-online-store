Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  get '/api/home/ping', to: 'home#ping'
  get '/api/home/component', to: 'home#component'
  get '/api/home/page', to: 'home#page'
  post '/api/home/newsletter', to: 'home#newsletter'
  get '/uploads/:filename', to: 'home#serve'
  post '/api/auth/login', to: 'auth#login'
  post '/api/auth/register', to: 'auth#register'
  get '/api/auth/confirm/:token', to: 'auth#confirm'
  post '/api/auth/email/forgot', to: 'auth#forgot_password'
  post '/api/auth/email/reset/:token', to: 'auth#reset_password'
  get '/api/profile/detail', to: 'profile#detail'
  post '/api/profile/update', to: 'profile#update'
  post '/api/profile/password', to: 'profile#password'
  post '/api/profile/upload', to: 'profile#upload'
  get '/api/profile/activity', to: 'profile#activity'
  get '/api/shop/list', to: 'shop#list'
  get '/api/shop/filter', to: 'shop#filter'
  get '/api/order/session', to: 'order#session'
  get '/api/order/wishlist/:id', to: 'order#wishlist'
  get '/api/order/cart/:id', to: 'order#list_cart'
  post '/api/order/cart/:id', to: 'order#create_cart'
  get '/api/order/review/:id', to: 'order#order_review'
  post '/api/order/review/:id', to: 'order#create_review'
  get '/api/order/initial', to: 'order#order_initial'
  post '/api/order/checkout', to: 'order#checkout_submit'
  get '/api/order/list', to: 'order#order_list'
  get '/api/order/detail/:id', to: 'order#order_detail'
  get '/api/order/cancel/:id', to: 'order#order_cancel'


end
