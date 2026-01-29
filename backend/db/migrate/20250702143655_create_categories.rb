class CreateCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :categories, :options => 'ENGINE=InnoDB' do |t|
      t.string :image, limit: 255, null: true
      t.string :name, limit: 255, null: false
      t.text :description,  null: true
      t.integer :displayed, :default => 0, :limit => 2
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :categories, :image
    add_index :categories, :name
    add_index :categories, :displayed
    add_index :categories, :status
    add_index :categories, :created_at
    add_index :categories, :updated_at
  end
end
