class AddSoldCounterToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :sold_counter, :decimal,:default=>0
    add_column :stocks, :giveaway_counter, :decimal,:default=>0
    add_column :stocks, :exchange_counter, :decimal,:default=>0
    add_column :stocks, :sample_counter, :decimal,:default=>0
    add_column :stocks, :damaged_counter, :decimal,:default=>0
    add_column :stocks, :return_counter, :decimal,:default=>0
  end
end
