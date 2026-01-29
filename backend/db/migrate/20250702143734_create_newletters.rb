class CreateNewletters < ActiveRecord::Migration[8.0]
  def change
    create_table :newsletters, :options => 'ENGINE=InnoDB' do |t|
      t.string :email, limit: 255, null: false
      t.string :ip_address, limit: 45, null: false
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_index :newsletters, :email
    add_index :newsletters, :ip_address
    add_index :newsletters, :status
    add_index :newsletters, :created_at
    add_index :newsletters, :updated_at
  end
end
