class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.references :bake_day, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.text :notes

      t.timestamps
    end
  end
end
