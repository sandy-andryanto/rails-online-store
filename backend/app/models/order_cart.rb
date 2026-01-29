class OrderCart < ApplicationRecord

  self.table_name = "orders_carts"
  belongs_to :order
  belongs_to :product

end
