class AddDefaultCapacityToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :default_capacity, :integer, null: false, default: 10
  end
end
