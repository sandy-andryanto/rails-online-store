class ProductCategory < ApplicationRecord
  self.table_name = "products_categories"
  belongs_to :product
  belongs_to :category
end
