class ProductInventory < ApplicationRecord
  self.table_name = "products_inventories"
  belongs_to :product
  belongs_to :size
  belongs_to :colour
end
