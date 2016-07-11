class AddStockItemIdToReturns < ActiveRecord::Migration
  def change
    add_column :returns, :stock_item_id, :integer
  end
end
