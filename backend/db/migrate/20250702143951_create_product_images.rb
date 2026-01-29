class CreateProductImages < ActiveRecord::Migration[8.0]
  def change
    create_table :products_images, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :product_id, null: false
      t.string :path, limit: 255, null: true
      t.integer :sort, :default => 0
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :products_images, :products, column: :product_id
    add_index :products_images, :sort
    add_index :products_images, :status
    add_index :products_images, :created_at
    add_index :products_images, :updated_at
  end
end
