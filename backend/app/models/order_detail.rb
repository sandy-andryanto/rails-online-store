class OrderDetail < ApplicationRecord

  belongs_to :product_inventory, class_name: "ProductInventory", foreign_key: "inventory_id"
  self.table_name = "orders_details"
  
end
