class CreateSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :settings, :options => 'ENGINE=InnoDB' do |t|
      t.string :key_name, limit: 255, null: false
      t.text :key_value, limit: 4294967295, null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :settings, :key_name
    add_index :settings, :status
    add_index :settings, :created_at
    add_index :settings, :updated_at
  end
end
