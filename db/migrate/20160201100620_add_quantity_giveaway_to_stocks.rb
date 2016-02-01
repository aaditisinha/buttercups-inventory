class AddQuantityGiveawayToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :quantity_giveaway, :integer
  end
end
