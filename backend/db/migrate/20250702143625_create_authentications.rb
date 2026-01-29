class CreateAuthentications < ActiveRecord::Migration[8.0]
  def change
    create_table :authentications, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :user_id, null: false
      t.string :type_auth, limit: 120, null: false
      t.string :credential, limit: 120, null: false
      t.string :token, limit: 120, null: false
      t.datetime :expired_at, limit: 120, null: false
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :authentications, :users, column: :user_id
    add_index :authentications, :type_auth
    add_index :authentications, :credential
    add_index :authentications, :token
    add_index :authentications, :status
    add_index :authentications, :created_at
    add_index :authentications, :updated_at
  end
end
