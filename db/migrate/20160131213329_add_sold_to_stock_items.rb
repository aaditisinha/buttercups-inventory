class AddSoldToStockItems < ActiveRecord::Migration
  def change
    add_column :stock_items, :sold, :boolean,:default=>false
  end
end
