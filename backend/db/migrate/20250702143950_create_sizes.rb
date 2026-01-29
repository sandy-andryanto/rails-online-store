class CreateSizes < ActiveRecord::Migration[8.0]
  def change
    create_table :sizes, :options => 'ENGINE=InnoDB' do |t|
      t.string :name, limit: 255, null: false
      t.text :description,  null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :sizes, :name
    add_index :sizes, :status
    add_index :sizes, :created_at
    add_index :sizes, :updated_at
  end
end
