class CreateStocks < ActiveRecord::Migration
  def change
    create_table :stocks do |t|
      t.integer :product_id
      t.integer :size_id
      t.integer :color_id
      t.integer :quantity_received
      t.integer :quantity_total
      t.integer :quantity_inward
      t.integer :quantity_outward
      t.integer :quantity_return
      t.integer :quantity_exchange

      t.timestamps
    end
  end
end
