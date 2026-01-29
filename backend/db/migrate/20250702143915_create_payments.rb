class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments, :options => 'ENGINE=InnoDB' do |t|
      t.string :image, limit: 255, null: true
      t.string :name, limit: 255, null: false
      t.text :description,  null: true
      t.integer :displayed, :default => 0, :limit => 2
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :payments, :image
    add_index :payments, :name
    add_index :payments, :displayed
    add_index :payments, :status
    add_index :payments, :created_at
    add_index :payments, :updated_at
  end
end
