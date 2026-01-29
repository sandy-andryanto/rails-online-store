class CreateOrders < ActiveRecord::Migration[8.0]
  def change
     create_table :orders, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :user_id, null: false
      t.bigint :payment_id, null: false
      t.string :invoice_number, limit: 64, null: false
      t.decimal :subtotal, precision: 18, scale: 4, default: 0
      t.integer :total_item, :default => 0
      t.decimal :total_discount, precision: 18, scale: 4, default: 0
      t.decimal :total_taxes, precision: 18, scale: 4, default: 0
      t.decimal :total_shipment, precision: 18, scale: 4, default: 0
      t.decimal :total_paid, precision: 18, scale: 4, default: 0
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :orders, :users, column: :user_id
    add_foreign_key :orders, :payments, column: :payment_id
    add_index :orders, :invoice_number
    add_index :orders, :subtotal
    add_index :orders, :total_item
    add_index :orders, :total_discount
    add_index :orders, :total_taxes
    add_index :orders, :total_shipment
    add_index :orders, :total_paid
    add_index :orders, :status
    add_index :orders, :created_at
    add_index :orders, :updated_at
  end
end
