class CreateOrderBillings < ActiveRecord::Migration[8.0]
  def change
    create_table :orders_billings, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :order_id, null: false
      t.string :name, limit: 255, null: false
      t.text :description, limit: 4294967295, null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :orders_billings, :orders, column: :order_id
    add_index :orders_billings, :name
    add_index :orders_billings, :status
    add_index :orders_billings, :created_at
    add_index :orders_billings, :updated_at
  end
end
