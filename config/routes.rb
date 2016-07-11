Rails.application.routes.draw do
  resources :samples

  resources :damages

  resources :giveaways

  resources :exchanges

  resources :returns
  
    get "/order_returns" => "returns#order_return"
    get "/stock_return/:id"=>"returns#stock_return"

  resources :orders
  get '/all-orders-monthly/:month/:year'=>"orders#all_order_monthly_separation"
  resources :product_types

 
  resources :dashboards

  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'
  resources :sizes

  resources :colors

  resources :stock_items

  resources :stocks

  resources :products

  resources :styles

  devise_for :user
  get 'management-panel' =>  'dashboards#index',via: :all

  get 'inwards'=>'stock_items#inward_item',via: :all
  get 'outwards'=>'stock_items#outward_item',via: :all

   get '/return-orders'=>"stock_items#return_order"
  # The priority is based upon order of creation: first created -> highest priorit
  #match 'management-panel',to: 'dashboards#index',via: :all
# The priority is based upon order of creation: first created -> highest priority.

  # The priority is based upon order of creation: first created -> highest priority.
  #match 'management-panel',to: 'dashboards#index',via: :all
root "dashboards#index"  
# The priority is based upon order of creation: first created -> highest priority.
  # See how all your routes lay out with "rake routes".

  # You can have the root of your site routed with "root"
  # root 'welcome#index'

  # Example of regular route:
  #   get 'products/:id' => 'catalog#view'

  # Example of named route that can be invoked with purchase_url(id: product.id)
  #   get 'products/:id/purchase' => 'catalog#purchase', as: :purchase

  # Example resource route (maps HTTP verbs to controller actions automatically):
  #   resources :products

  # Example resource route with options:
  #   resources :products do
  #     member do
  #       get 'short'
  #       post 'toggle'
  #     end
  #
  #     collection do
  #       get 'sold'
  #     end
  #   end

  # Example resource route with sub-resources:
  #   resources :products do
  #     resources :comments, :sales
  #     resource :seller
  #   end

  # Example resource route with more complex sub-resources:
  #   resources :products do
  #     resources :comments
  #     resources :sales do
  #       get 'recent', on: :collection
  #     end
  #   end

  # Example resource route with concerns:
  #   concern :toggleable do
  #     post 'toggle'
  #   end
  #   resources :posts, concerns: :toggleable
  #   resources :photos, concerns: :toggleable

  # Example resource route within a namespace:
  #   namespace :admin do
  #     # Directs /admin/products/* to Admin::ProductsController
  #     # (app/controllers/admin/products_controller.rb)
  #     resources :products
  #   end
end
