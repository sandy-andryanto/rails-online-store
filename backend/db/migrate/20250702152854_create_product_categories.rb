class CreateProductCategories < ActiveRecord::Migration[8.0]
 def change
    create_table :products_categories, id: false, options: 'ENGINE=InnoDB DEFAULT CHARSET=utf8mb4' do |t|
      t.bigint :product_id, null: false
      t.bigint :category_id, null: false

      t.index [:product_id, :category_id], unique: true
      t.index [:category_id, :product_id]
    end
    add_foreign_key :products_categories, :products, column: :product_id
    add_foreign_key :products_categories, :categories, column: :category_id
  end
end
