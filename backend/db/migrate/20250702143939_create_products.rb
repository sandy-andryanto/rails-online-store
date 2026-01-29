class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :brand_id, null: false
      t.string :image, limit: 255, null: true
      t.string :sku, limit: 64, null: false
      t.string :name, limit: 255, null: false
      t.decimal :price, precision: 18, scale: 4, default: 0
      t.integer :total_order, :default => 0
      t.integer :total_rating, :default => 0
      t.text :details, limit: 4294967295, null: true
      t.text :description, limit: 4294967295, null: true
      t.integer :status, :default => 0, :limit => 2
      t.datetime :published_at, limit: 120, null: true
      t.timestamps
    end
    add_foreign_key :products, :brands, column: :brand_id
    add_index :products, :image
    add_index :products, :sku
    add_index :products, :name
    add_index :products, :price
    add_index :products, :total_order
    add_index :products, :total_rating
    add_index :products, :published_at
    add_index :products, :status
    add_index :products, :created_at
    add_index :products, :updated_at
  end
end
