class CreateStockItems < ActiveRecord::Migration
  def change
    create_table :stock_items do |t|
      t.string :barcode
      t.integer :old_serial
      t.integer :stock_id
      t.boolean :inward
      t.boolean :outward
      t.integer :order_id
      t.integer :return_id
      t.integer :exchange_id

      t.timestamps
    end
  end
end
