class CreateLostItems < ActiveRecord::Migration[7.1]
  def change
    create_table :lost_items do |t|
      t.string :name
      t.text :description
      t.integer :status
      t.date :found_date
      t.text :new_category
      t.binary :photo

      t.timestamps
    end
  end
end
