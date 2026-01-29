class CreateColours < ActiveRecord::Migration[8.0]
  def change
    create_table :colours, :options => 'ENGINE=InnoDB' do |t|
      t.string :code, limit: 255, null: false
      t.string :name, limit: 255, null: false
      t.text :description,  null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :colours, :code
    add_index :colours, :name
    add_index :colours, :status
    add_index :colours, :created_at
    add_index :colours, :updated_at
  end
end
