class CreateBrands < ActiveRecord::Migration[8.0]
  def change
    create_table :brands, :options => 'ENGINE=InnoDB' do |t|
      t.string :image, limit: 255, null: true
      t.string :name, limit: 255, null: false
      t.text :description,  null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :brands, :image
    add_index :brands, :name
    add_index :brands, :status
    add_index :brands, :created_at
    add_index :brands, :updated_at
  end
end
