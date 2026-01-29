class CreateProductWhishlists < ActiveRecord::Migration[8.0]
  def change
    create_table :products_whishlists, id: false, options: 'ENGINE=InnoDB DEFAULT CHARSET=utf8mb4' do |t|
      t.bigint :product_id, null: false
      t.bigint :user_id, null: false

      t.index [:product_id, :user_id], unique: true
      t.index [:user_id, :product_id]
    end
    add_foreign_key :products_whishlists, :products, column: :product_id
    add_foreign_key :products_whishlists, :users, column: :user_id
  end
end
