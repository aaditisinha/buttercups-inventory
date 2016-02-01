class AddQuantitySoldToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :quantity_sold, :integer
  end
end
