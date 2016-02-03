class AddGiveawayToStockItems < ActiveRecord::Migration
  def change
  	add_column :stock_items, :giveaway, :boolean,:default=>false
  	add_column :stock_items, :giveaway_id, :integer
    add_column :stock_items, :return, :boolean,:default=>false
    add_column :stock_items, :exchange, :boolean,:default=>false
    add_column :stock_items, :sample, :boolean,:default=>false
    add_column :stock_items, :sample_id, :integer
    add_column :stock_items, :damaged_id, :integer
    add_column :stock_items, :damaged, :boolean,:default=>false
  end
end
