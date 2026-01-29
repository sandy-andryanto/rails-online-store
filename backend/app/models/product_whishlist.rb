class ProductWhishlist < ApplicationRecord
  self.table_name = "products_whishlists"
  belongs_to :product
  belongs_to :user
end
