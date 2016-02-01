class AddBarcodeOldToStockItems < ActiveRecord::Migration
  def change
    add_column :stock_items, :barcode_old, :string
  end
end
