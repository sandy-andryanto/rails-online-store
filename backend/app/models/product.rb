class Product < ApplicationRecord

  belongs_to :brand

  has_many :product_categories
  has_many :categories, through: :product_categories

  has_many :product_whishlists
  has_many :users, through: :product_whishlists

  has_many :order_carts
  has_many :orders, through: :order_carts
  
end
