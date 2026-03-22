class CreateProperties < ActiveRecord::Migration[8.0]
  def change
    create_table :properties do |t|
      t.string  :title,         null: false
      t.text    :description
      t.decimal :price,         null: false, precision: 12, scale: 2
      t.integer :beds,          null: false, default: 0
      t.integer :baths,         null: false, default: 0
      t.string  :location,      null: false
      t.string  :property_type, null: false
      t.string  :status,        null: false, default: 'active'
      t.text    :internal_notes
      t.references :agent,      null: false, foreign_key: true

      t.timestamps
    end

    add_index :properties, :price
    add_index :properties, :location
    add_index :properties, :property_type
    add_index :properties, :beds
    add_index :properties, :baths
    add_index :properties, :status
  end
end
