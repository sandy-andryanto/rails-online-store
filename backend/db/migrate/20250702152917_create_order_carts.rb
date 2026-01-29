class CreateOrderCarts < ActiveRecord::Migration[8.0]
 def change
    create_table :orders_carts, id: false, options: 'ENGINE=InnoDB DEFAULT CHARSET=utf8mb4' do |t|
      t.bigint :order_id, null: false
      t.bigint :product_id, null: false

      t.index [:order_id, :product_id], unique: true
      t.index [:product_id, :order_id]
    end
      add_foreign_key :orders_carts, :orders, column: :order_id
      add_foreign_key :orders_carts, :products, column: :product_id
  end
end
