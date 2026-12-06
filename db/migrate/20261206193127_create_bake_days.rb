class CreateBakeDays < ActiveRecord::Migration[8.1]
  def change
    create_table :bake_days do |t|
      t.date :date, null: false
      t.datetime :cutoff_at
      t.boolean :open, null: false, default: true

      t.timestamps
    end
    add_index :bake_days, :date, unique: true
  end
end
