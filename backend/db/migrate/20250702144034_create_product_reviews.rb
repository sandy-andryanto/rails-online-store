class CreateProductReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :products_reviewers, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :product_id, null: false
      t.bigint :user_id, null: false
      t.integer :rating, :default => 0
      t.text :review, limit: 4294967295, null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :products_reviewers, :products, column: :product_id
    add_foreign_key :products_reviewers, :users, column: :user_id
    add_index :products_reviewers, :rating
    add_index :products_reviewers, :status
    add_index :products_reviewers, :created_at
    add_index :products_reviewers, :updated_at
  end
end
