class CreateOfferings < ActiveRecord::Migration[8.1]
  def change
    create_table :offerings do |t|
      t.references :bake_day, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :capacity, null: false, default: true

      t.timestamps
    end
    add_index :offerings, [ :bake_day_id, :product_id ], unique: true
  end
end
