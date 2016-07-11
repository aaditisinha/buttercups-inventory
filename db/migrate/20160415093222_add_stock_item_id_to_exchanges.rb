class AddStockItemIdToExchanges < ActiveRecord::Migration
  def change
    add_column :exchanges, :stock_item_id, :integer
  end
end
