class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email
      t.string :password_digest
      t.string :username
      t.string :contact_number
      t.integer :role
      t.references :facility, foreign_key: true 

      t.timestamps
    end
  end
end
