class CreateProductInventories < ActiveRecord::Migration[8.0]
  def change
    create_table :products_inventories, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :product_id, null: false
      t.bigint :colour_id, null: false
      t.bigint :size_id, null: false
      t.integer :stock, :default => 0
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :products_inventories, :products, column: :product_id
    add_foreign_key :products_inventories, :colours, column: :colour_id
    add_foreign_key :products_inventories, :sizes, column: :size_id
    add_index :products_inventories, :stock
    add_index :products_inventories, :status
    add_index :products_inventories, :created_at
    add_index :products_inventories, :updated_at
  end
end
