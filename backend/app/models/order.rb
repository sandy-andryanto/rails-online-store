class Order < ApplicationRecord
  has_many :order_cart
  has_many :products, through: :order_cart
end
