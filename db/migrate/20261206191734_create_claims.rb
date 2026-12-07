class CreateClaims < ActiveRecord::Migration[7.1]
  def change
    create_table :claims do |t|
      t.references :user, null: false, foreign_key: true
      t.references :lost_item, null: false, foreign_key: true
      t.text :evidence
      t.integer :status
      t.string :contact_number
      t.timestamps
    end
  end
end
