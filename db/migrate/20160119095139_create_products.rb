class CreateProducts < ActiveRecord::Migration
  def change
    create_table :products do |t|
      t.string :name
      t.decimal :cost_price
      t.string :product_type_id
      t.integer :style_id

      t.timestamps
    end
  end
end
