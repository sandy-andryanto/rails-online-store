class CreateOrderDetails < ActiveRecord::Migration[8.0]
  def change
    create_table :orders_details, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :order_id, null: false
      t.bigint :inventory_id, null: false
      t.decimal :price, precision: 18, scale: 4, default: 0
      t.integer :qty, :default => 0
      t.decimal :total, precision: 18, scale: 4, default: 0
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
     add_foreign_key :orders_details, :orders, column: :order_id
     add_foreign_key :orders_details, :products_inventories, column: :inventory_id
     add_index :orders_details, :price
     add_index :orders_details, :qty
     add_index :orders_details, :status
     add_index :orders_details, :created_at
     add_index :orders_details, :updated_at
  end
end
