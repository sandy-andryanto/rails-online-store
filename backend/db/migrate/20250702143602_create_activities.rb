class CreateActivities < ActiveRecord::Migration[8.0]
  def change
    create_table :activities, :options => 'ENGINE=InnoDB' do |t|
      t.bigint :user_id, null: false
      t.string :event, limit: 255, null: false
      t.string :subject, limit: 255, null: false
      t.text :description,  null: true
      t.integer :status, :default => 0, :limit => 2
      t.timestamps
    end
    add_foreign_key :activities, :users, column: :user_id
    add_index :activities, :event
    add_index :activities, :subject
    add_index :activities, :status
    add_index :activities, :created_at
    add_index :activities, :updated_at
  end
end
